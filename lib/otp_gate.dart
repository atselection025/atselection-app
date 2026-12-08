import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'whatsapp_opener.dart';

/// Manages WhatsApp-assisted 4-digit OTP access (3h / 12h / 24h) backed by
/// Cloud Firestore & Firebase Auth for both Mobile and PC/Laptop sessions.
class OtpAccessProvider extends ChangeNotifier {
  static const String ownerEmail = 'atselection025@gmail.com';
  static const String ownerWhatsappE164 = '919701515477';
  static const String ownerWhatsappDisplay = '+91 9701515477';
  static const String portalUrl = 'https://atselection-app.web.app';
  static const String _sessionPrefsKey = 'at_selection_otp_session_v1';
  static const String _grantSalt = 'atselection_otp_v1';
  static const List<int> allowedDurations = [3, 12, 24];

  bool _initializing = true;
  bool _isUnlocked = false;
  bool _ownerOverrideUnlocked = false;
  bool _showOwnerDesk = false;

  String _verifiedPhone = '';
  String _verifiedRole = 'customer';
  int _verifiedDurationHours = 0;
  int _expiresAtMs = 0;

  String _deepLinkPhone = '';
  String _deepLinkName = '';
  String _deepLinkRole = 'customer';
  int _deepLinkHours = 12;
  String _deepLinkRequestId = '';

  int _failedAttempts = 0;
  int _cooldownUntilMs = 0;
  String? _statusError;
  Timer? _expiryTimer;
  StreamSubscription<User?>? _authSub;

  bool get isInitializing => _initializing;
  bool get isUnlocked => _isUnlocked || _ownerOverrideUnlocked;
  bool get isOwnerOverrideUnlocked => _ownerOverrideUnlocked;
  bool get showOwnerDesk => _showOwnerDesk;
  bool get isOwnerSignedIn {
    final user = FirebaseAuth.instance.currentUser;
    return user != null &&
        user.emailVerified &&
        (user.email?.toLowerCase() == ownerEmail);
  }

  User? get currentFirebaseUser => FirebaseAuth.instance.currentUser;
  String get verifiedPhone => _verifiedPhone;
  String get verifiedRole => _verifiedRole;
  int get verifiedDurationHours => _verifiedDurationHours;
  int get expiresAtMs => _expiresAtMs;
  String? get statusError => _statusError;

  String get deepLinkPhone => _deepLinkPhone;
  String get deepLinkName => _deepLinkName;
  String get deepLinkRole => _deepLinkRole;
  int get deepLinkHours => _deepLinkHours;
  String get deepLinkRequestId => _deepLinkRequestId;

  int get cooldownSecondsRemaining {
    final diff = _cooldownUntilMs - DateTime.now().millisecondsSinceEpoch;
    return diff > 0 ? (diff / 1000).ceil() : 0;
  }

  Duration get remainingAccessDuration {
    if (_ownerOverrideUnlocked) return const Duration(hours: 24);
    final diff = _expiresAtMs - DateTime.now().millisecondsSinceEpoch;
    return diff > 0 ? Duration(milliseconds: diff) : Duration.zero;
  }

  String get remainingTimeFormatted {
    if (_ownerOverrideUnlocked) return 'Owner Mode';
    final d = remainingAccessDuration;
    if (d <= Duration.zero) return 'Expired';
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    return '${h}h ${m}m';
  }

  static String normalizePhone(String raw) {
    var digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length == 11 && digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    if (digits.length == 10) {
      digits = '91$digits';
    }
    return digits;
  }

  static String formatDisplayPhone(String raw) {
    final norm = normalizePhone(raw);
    if (norm.length == 12 && norm.startsWith('91')) {
      return '+91 ${norm.substring(2)}';
    }
    return norm.isEmpty ? raw.trim() : '+$norm';
  }

  static String computeGrantId(String normalizedPhone, String otp4) {
    final input = '$_grantSalt:$normalizedPhone:${otp4.trim()}';
    return sha256.convert(utf8.encode(input)).toString();
  }

  static String generateRandom4DigitOtp() {
    final rng = Random.secure();
    return (1000 + rng.nextInt(9000)).toString();
  }

  static String deviceDescriptor(BuildContext context) {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'Android App';
    }
    final width = MediaQuery.sizeOf(context).width;
    return width >= 768 ? 'PC / Laptop' : 'Mobile Web';
  }

  Future<void> initialize() async {
    _parseLaunchQuery();
    if (kIsWeb) {
      try {
        await FirebaseAuth.instance.getRedirectResult();
      } catch (_) {}
    }
    _authSub?.cancel();
    _authSub = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null &&
          user.emailVerified &&
          user.email?.toLowerCase() == ownerEmail) {
        _ownerOverrideUnlocked = true;
      } else if (_ownerOverrideUnlocked) {
        _ownerOverrideUnlocked = false;
      }
      notifyListeners();
    });

    await _restoreAndValidateSession();
    _startExpiryTimer();
    _initializing = false;
    notifyListeners();
  }

  void _parseLaunchQuery() {
    if (!kIsWeb) return;
    final params = Uri.base.queryParameters;
    final isOwnerParam =
        params['owner'] == '1' || params['owner_approve'] == '1';
    if (isOwnerParam) {
      _showOwnerDesk = true;
      _deepLinkPhone = normalizePhone(params['phone'] ?? '');
      _deepLinkName = (params['name'] ?? '').trim();
      final role = (params['role'] ?? 'customer').trim().toLowerCase();
      _deepLinkRole =
          (role == 'developer' || role == 'customer') ? role : 'customer';
      final hrs = int.tryParse(params['hrs'] ?? '') ?? 12;
      _deepLinkHours = allowedDurations.contains(hrs) ? hrs : 12;
      _deepLinkRequestId = (params['req'] ?? '').trim();
    }
  }

  void _startExpiryTimer() {
    _expiryTimer?.cancel();
    _expiryTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_isUnlocked && !_ownerOverrideUnlocked) {
        final now = DateTime.now().millisecondsSinceEpoch;
        if (now >= _expiresAtMs) {
          lockSession();
        } else {
          notifyListeners();
        }
      }
    });
  }

  Future<void> _restoreAndValidateSession() async {
    if (isOwnerSignedIn) {
      _ownerOverrideUnlocked = true;
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionPrefsKey);
    if (raw == null || raw.trim().isEmpty) return;

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final phone = decoded['phone']?.toString() ?? '';
      final role = decoded['role']?.toString() ?? 'customer';
      final durationHours = (decoded['durationHours'] as num?)?.toInt() ?? 0;
      final exp = (decoded['expiresAtMs'] as num?)?.toInt() ?? 0;
      final grantId = decoded['grantId']?.toString() ?? '';

      final now = DateTime.now().millisecondsSinceEpoch;
      if (grantId.isEmpty || exp <= now) {
        await prefs.remove(_sessionPrefsKey);
        return;
      }

      // Confirm against Firestore so owner revocations take effect immediately.
      try {
        await _ensureSignedInVisitor();
        final snap = await FirebaseFirestore.instance
            .collection('otp_grants')
            .doc(grantId)
            .get(const GetOptions(source: Source.server));
        if (!snap.exists) {
          await prefs.remove(_sessionPrefsKey);
          return;
        }
        final data = snap.data() ?? {};
        final active = data['active'] == true;
        final serverExp = (data['expiresAtMs'] as num?)?.toInt() ?? 0;
        if (!active || serverExp <= now) {
          await prefs.remove(_sessionPrefsKey);
          return;
        }
        _expiresAtMs = serverExp;
      } on FirebaseException catch (e) {
        if (e.code != 'unavailable') {
          await prefs.remove(_sessionPrefsKey);
          return;
        }
        _expiresAtMs = exp;
      }

      _verifiedPhone = phone;
      _verifiedRole = role;
      _verifiedDurationHours = durationHours;
      _isUnlocked = true;
    } catch (_) {
      await prefs.remove(_sessionPrefsKey);
    }
  }

  Future<User> _ensureSignedInVisitor() async {
    final current = FirebaseAuth.instance.currentUser;
    if (current != null) return current;
    final cred = await FirebaseAuth.instance.signInAnonymously();
    return cred.user!;
  }

  void openOwnerDesk() {
    _showOwnerDesk = true;
    _statusError = null;
    notifyListeners();
  }

  void closeOwnerDesk() {
    _showOwnerDesk = false;
    _statusError = null;
    notifyListeners();
  }

  void enterCatalogAsOwner() {
    if (!isOwnerSignedIn) return;
    _ownerOverrideUnlocked = true;
    _showOwnerDesk = false;
    notifyListeners();
  }

  Future<void> lockSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionPrefsKey);
    _isUnlocked = false;
    _verifiedPhone = '';
    _verifiedRole = 'customer';
    _verifiedDurationHours = 0;
    _expiresAtMs = 0;
    notifyListeners();
  }

  Future<void> signOutOwner() async {
    _ownerOverrideUnlocked = false;
    _showOwnerDesk = false;
    await FirebaseAuth.instance.signOut();
    notifyListeners();
  }

  /// Sends a WhatsApp OTP access request to +91 9701515477 synchronously and logs
  /// the pending request in Firestore (`otp_requests`).
  Future<String?> requestOtpViaWhatsApp({
    required String phoneRaw,
    required String name,
    required String role,
    required int durationHours,
    required String deviceLabel,
  }) async {
    _statusError = null;
    final normPhone = normalizePhone(phoneRaw);
    if (normPhone.length < 10 || normPhone.length > 15) {
      return 'Enter a valid 10-digit mobile / WhatsApp number.';
    }
    if (!allowedDurations.contains(durationHours)) {
      return 'Choose 3 hrs, 12 hrs, or 24 hrs validity.';
    }

    final cleanName = name.trim();
    final safeRole = role == 'developer' ? 'developer' : 'customer';
    final safeDevice =
        deviceLabel.trim().isEmpty ? 'Web' : deviceLabel.trim();
    final now = DateTime.now().millisecondsSinceEpoch;
    final reqId = 'req_${now}_${1000 + Random.secure().nextInt(9000)}';

    final approveUrl =
        '$portalUrl/?owner_approve=1&phone=$normPhone&hrs=$durationHours'
        '&role=$safeRole&req=$reqId'
        '${cleanName.isNotEmpty ? '&name=${Uri.encodeComponent(cleanName)}' : ''}';

    final roleDisplay =
        safeRole == 'developer' ? 'Developer / Staff' : 'Customer / Retailer';
    final msg = StringBuffer()
      ..writeln('*AT SELECTION - APP OTP ACCESS REQUEST*')
      ..writeln('Role: $roleDisplay')
      ..writeln('Mobile No: ${formatDisplayPhone(normPhone)}')
      ..writeln(ifText('Name / Shop', cleanName))
      ..writeln('Valid For: $durationHours Hours')
      ..writeln('Device: $safeDevice')
      ..writeln('-----------------------------------')
      ..writeln('Owner Tap to Generate 4-Digit OTP:')
      ..writeln(approveUrl);

    // Open Owner WhatsApp synchronously from tap gesture before async Firestore call.
    openExternalWhatsAppUrl(
      'https://wa.me/$ownerWhatsappE164?text=${Uri.encodeComponent(msg.toString())}',
    );

    try {
      final user = await _ensureSignedInVisitor();
      await FirebaseFirestore.instance
          .collection('otp_requests')
          .doc(reqId)
          .set({
        'phone': normPhone,
        'name': cleanName.length > 80 ? cleanName.substring(0, 80) : cleanName,
        'role': safeRole,
        'requestedHours': durationHours,
        'device':
            safeDevice.length > 40 ? safeDevice.substring(0, 40) : safeDevice,
        'status': 'pending',
        'createdAtMs': now,
        'requesterUid': user.uid,
      });
    } catch (_) {
      // Request already opened WhatsApp with owner approval deep-link.
    }
    return null;
  }

  static String ifText(String label, String val) =>
      val.isEmpty ? '$label: -' : '$label: $val';

  /// Verifies `(phone + 4-digit OTP)` against Cloud Firestore `otp_grants/{sha256}`
  /// across any Mobile or PC/Laptop browser.
  Future<String?> verifyOtpAndUnlock({
    required String phoneRaw,
    required String otp4Raw,
  }) async {
    _statusError = null;
    final cooldown = cooldownSecondsRemaining;
    if (cooldown > 0) {
      return 'Too many attempts. Please wait ${cooldown}s before trying again.';
    }

    final normPhone = normalizePhone(phoneRaw);
    if (normPhone.length < 10 || normPhone.length > 15) {
      return 'Enter your registered 10-digit mobile number.';
    }
    final otp4 = otp4Raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (otp4.length != 4) {
      return 'Enter the 4-digit OTP received from Owner WhatsApp.';
    }

    try {
      await _ensureSignedInVisitor();
      final grantId = computeGrantId(normPhone, otp4);
      final snap = await FirebaseFirestore.instance
          .collection('otp_grants')
          .doc(grantId)
          .get(const GetOptions(source: Source.server));

      if (!snap.exists) {
        _recordFailedAttempt();
        return 'Invalid Mobile No or 4-digit OTP. Request OTP from Owner ($ownerWhatsappDisplay).';
      }

      final data = snap.data() ?? {};
      final active = data['active'] == true;
      final exp = (data['expiresAtMs'] as num?)?.toInt() ?? 0;
      final hours = (data['durationHours'] as num?)?.toInt() ?? 3;
      final role = data['role']?.toString() ?? 'customer';
      final now = DateTime.now().millisecondsSinceEpoch;

      if (!active) {
        return 'This OTP has been revoked by Owner. Please request a fresh OTP.';
      }
      if (exp <= now) {
        return 'This $hours-hour OTP has expired. Request a new OTP from Owner WhatsApp.';
      }

      _failedAttempts = 0;
      _cooldownUntilMs = 0;
      _verifiedPhone = normPhone;
      _verifiedRole = role;
      _verifiedDurationHours = hours;
      _expiresAtMs = exp;
      _isUnlocked = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _sessionPrefsKey,
        jsonEncode({
          'phone': normPhone,
          'role': role,
          'durationHours': hours,
          'expiresAtMs': exp,
          'grantId': grantId,
        }),
      );
      notifyListeners();
      return null;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'failed-precondition') {
        return 'Firebase Firestore setup needed for OTP check (${e.message ?? e.code}).';
      }
      return 'Verification failed: ${e.message ?? e.code}';
    } catch (e) {
      return 'Unable to verify OTP right now. Check internet & retry.';
    }
  }

  void _recordFailedAttempt() {
    _failedAttempts += 1;
    if (_failedAttempts >= 5) {
      _cooldownUntilMs = DateTime.now().millisecondsSinceEpoch + 30000;
      _failedAttempts = 0;
    }
    notifyListeners();
  }

  Future<String?> signInOwnerWithGoogle() async {
    _statusError = null;
    try {
      UserCredential cred;
      if (kIsWeb) {
        final provider = GoogleAuthProvider()
          ..setCustomParameters({'prompt': 'select_account'});
        cred = await FirebaseAuth.instance.signInWithPopup(provider);
      } else {
        return 'On native mobile app, please use Owner Email/Password or open $portalUrl/?owner=1 in Chrome.';
      }

      final user = cred.user;
      if (user == null ||
          !user.emailVerified ||
          user.email?.toLowerCase() != ownerEmail) {
        await FirebaseAuth.instance.signOut();
        return 'Only verified Showroom Owner ($ownerEmail) can open Owner OTP Desk.';
      }
      _ownerOverrideUnlocked = true;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'popup-blocked' && kIsWeb) {
        try {
          await FirebaseAuth.instance.signInWithRedirect(GoogleAuthProvider());
          return null;
        } catch (err) {
          return 'Google redirect sign-in failed: $err';
        }
      }
      return e.message ?? e.code;
    } catch (e) {
      return 'Owner Google sign-in error: $e';
    }
  }

  Future<String?> signInOwnerWithEmailPassword(
      String email, String password) async {
    _statusError = null;
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = cred.user;
      if (user == null || user.email?.toLowerCase() != ownerEmail) {
        await FirebaseAuth.instance.signOut();
        return 'Only $ownerEmail can access Owner OTP Desk.';
      }
      _ownerOverrideUnlocked = true;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? e.code;
    } catch (e) {
      return 'Email sign-in error: $e';
    }
  }

  /// Owner issues a 4-digit OTP grant valid for 3h, 12h, or 24h and writes
  /// both `otp_grants/{grantId}` (no PII) and `owner_otp_log/{grantId}` (PII).
  Future<IssuedOtpResult> ownerIssueOtp({
    required String phoneRaw,
    required String name,
    required String role,
    required int durationHours,
    required String otp4Raw,
    String? requestIdToApprove,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (!isOwnerSignedIn || user == null) {
      return const IssuedOtpResult(
          error: 'Sign in as Owner ($ownerEmail) first.');
    }

    final normPhone = normalizePhone(phoneRaw);
    if (normPhone.length < 10 || normPhone.length > 15) {
      return const IssuedOtpResult(
          error: 'Enter a valid 10-digit customer or developer number.');
    }
    if (!allowedDurations.contains(durationHours)) {
      return const IssuedOtpResult(
          error: 'Validity must be 3, 12, or 24 hours.');
    }
    final cleanOtp = otp4Raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanOtp.length != 4) {
      return const IssuedOtpResult(error: 'OTP must be exactly 4 digits.');
    }

    final safeRole = role == 'developer' ? 'developer' : 'customer';
    final cleanName = name.trim();
    final boundedName =
        cleanName.length > 80 ? cleanName.substring(0, 80) : cleanName;
    final now = DateTime.now().millisecondsSinceEpoch;
    final expiresAtMs = now + durationHours * 3600 * 1000;
    final grantId = computeGrantId(normPhone, cleanOtp);
    final phoneLast4 = normPhone.length >= 4
        ? normPhone.substring(normPhone.length - 4)
        : normPhone;

    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();

      batch.set(db.collection('otp_grants').doc(grantId), {
        'active': true,
        'role': safeRole,
        'durationHours': durationHours,
        'expiresAtMs': expiresAtMs,
        'phoneLast4': phoneLast4,
        'createdAtMs': now,
        'grantedByUid': user.uid,
      });

      batch.set(db.collection('owner_otp_log').doc(grantId), {
        'phone': normPhone,
        'name': boundedName,
        'role': safeRole,
        'otp': cleanOtp,
        'durationHours': durationHours,
        'expiresAtMs': expiresAtMs,
        'active': true,
        'createdAtMs': now,
        'grantedByUid': user.uid,
      });

      if (requestIdToApprove != null && requestIdToApprove.trim().isNotEmpty) {
        final reqRef =
            db.collection('otp_requests').doc(requestIdToApprove.trim());
        final existing = await reqRef.get();
        if (existing.exists) {
          batch.update(reqRef, {'status': 'approved'});
        }
      }

      await batch.commit();

      final waMsg = '*AT SELECTION - APP ACCESS 4-DIGIT OTP*\n'
          'Mobile: ${formatDisplayPhone(normPhone)}\n'
          '4-Digit OTP: *$cleanOtp*\n'
          'Valid For: $durationHours Hours\n'
          'Role: ${safeRole == 'developer' ? 'Developer / Staff' : 'Customer / Retailer'}\n'
          '-----------------------------------\n'
          'Open AT Selection App (Mobile / PC):\n'
          '$portalUrl/\n'
          'Enter Mobile No + OTP *$cleanOtp* to open the catalog.';

      final waUrl =
          'https://wa.me/$normPhone?text=${Uri.encodeComponent(waMsg)}';

      return IssuedOtpResult(
        grantId: grantId,
        normalizedPhone: normPhone,
        otp4: cleanOtp,
        durationHours: durationHours,
        expiresAtMs: expiresAtMs,
        whatsappReplyUrl: waUrl,
      );
    } on FirebaseException catch (e) {
      return IssuedOtpResult(error: e.message ?? e.code);
    } catch (e) {
      return IssuedOtpResult(error: 'Failed to create OTP: $e');
    }
  }

  Future<String?> ownerRevokeGrant(String grantId) async {
    final user = FirebaseAuth.instance.currentUser;
    if (!isOwnerSignedIn || user == null) {
      return 'Owner sign-in required.';
    }
    try {
      final db = FirebaseFirestore.instance;
      final batch = db.batch();
      batch.update(db.collection('otp_grants').doc(grantId), {'active': false});
      batch.update(
          db.collection('owner_otp_log').doc(grantId), {'active': false});
      await batch.commit();
      return null;
    } on FirebaseException catch (e) {
      return e.message ?? e.code;
    }
  }

  Future<String?> ownerRejectRequest(String requestId) async {
    if (!isOwnerSignedIn) return 'Owner sign-in required.';
    try {
      await FirebaseFirestore.instance
          .collection('otp_requests')
          .doc(requestId)
          .update({'status': 'rejected'});
      return null;
    } on FirebaseException catch (e) {
      return e.message ?? e.code;
    }
  }

  @override
  void dispose() {
    _expiryTimer?.cancel();
    _authSub?.cancel();
    super.dispose();
  }
}

class IssuedOtpResult {
  final String? grantId;
  final String? normalizedPhone;
  final String? otp4;
  final int? durationHours;
  final int? expiresAtMs;
  final String? whatsappReplyUrl;
  final String? error;

  const IssuedOtpResult({
    this.grantId,
    this.normalizedPhone,
    this.otp4,
    this.durationHours,
    this.expiresAtMs,
    this.whatsappReplyUrl,
    this.error,
  });
}

/// Gate screen shown to customers & developers on Mobile and PC/Laptop
/// requiring phone + 4-digit OTP (valid for 3h, 12h, or 24h) approved by Owner.
class OtpAccessGateScreen extends StatefulWidget {
  final OtpAccessProvider otpProvider;
  final bool isTelugu;
  final VoidCallback onToggleLanguage;

  const OtpAccessGateScreen({
    super.key,
    required this.otpProvider,
    required this.isTelugu,
    required this.onToggleLanguage,
  });

  @override
  State<OtpAccessGateScreen> createState() => _OtpAccessGateScreenState();
}

class _OtpAccessGateScreenState extends State<OtpAccessGateScreen> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();
  final _otpController = TextEditingController();

  String _role = 'customer';
  int _selectedHours = 12;
  bool _isEnterOtpMode = false;
  bool _submitting = false;
  String? _feedbackMsg;
  bool _isErrorFeedback = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  String _tr(String en, String te) => widget.isTelugu ? te : en;

  Future<void> _handleSendRequest() async {
    setState(() {
      _submitting = true;
      _feedbackMsg = null;
    });

    final device = OtpAccessProvider.deviceDescriptor(context);
    final err = await widget.otpProvider.requestOtpViaWhatsApp(
      phoneRaw: _phoneController.text,
      name: _nameController.text,
      role: _role,
      durationHours: _selectedHours,
      deviceLabel: device,
    );

    if (!mounted) return;
    setState(() {
      _submitting = false;
      if (err != null) {
        _feedbackMsg = err;
        _isErrorFeedback = true;
      } else {
        _isEnterOtpMode = true;
        _feedbackMsg = _tr(
          'WhatsApp request opened for Owner (+91 9701515477). Once you receive your 4-digit OTP, enter it below to open the catalog.',
          'ఓనర్ వాట్సాప్ (+91 9701515477) రిక్వెస్ట్ తెరుచుకుంది. 4-అంకెల OTP వచ్చిన తర్వాత ఇక్కడ ఎంటర్ చేయండి.',
        );
        _isErrorFeedback = false;
      }
    });
  }

  Future<void> _handleVerifyOtp() async {
    setState(() {
      _submitting = true;
      _feedbackMsg = null;
    });

    final err = await widget.otpProvider.verifyOtpAndUnlock(
      phoneRaw: _phoneController.text,
      otp4Raw: _otpController.text,
    );

    if (!mounted) return;
    setState(() {
      _submitting = false;
      if (err != null) {
        _feedbackMsg = err;
        _isErrorFeedback = true;
      }
    });
  }

  Widget _buildDurationChip(int hours) {
    final selected = _selectedHours == hours;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => setState(() => _selectedHours = hours),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF8B0000) : const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected ? const Color(0xFF8B0000) : const Color(0xFFD4AF37),
                width: selected ? 1.8 : 1.1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$hours Hrs',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                    color: selected ? Colors.white : const Color(0xFF8B0000),
                  ),
                ),
                Text(
                  _tr('Valid', 'చెల్లుబాటు'),
                  style: TextStyle(
                    fontSize: 10,
                    color: selected ? Colors.amber.shade200 : Colors.brown,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFD4AF37), width: 1.4),
                ),
                color: Colors.white,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Maroon Header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF8B0000), Color(0xFF5C0000)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(17)),
                      ),
                      child: Row(
                        children: [
                          ClipOval(
                            child: Image.asset(
                              'assets/images/ats/ats_logo.jpg',
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const CircleAvatar(
                                radius: 24,
                                backgroundColor: Color(0xFFFFD700),
                                child: Text(
                                  'ATS',
                                  style: TextStyle(
                                    color: Color(0xFF8B0000),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'AT SELECTION',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.7,
                                  ),
                                ),
                                Text(
                                  _tr(
                                    'Verified B2B Catalog Access • OTP Gate',
                                    'ధృవీకరించబడిన B2B కేటలాగ్ • OTP లాగిన్',
                                  ),
                                  style: const TextStyle(
                                    color: Colors.amberAccent,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton.icon(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.amber.shade100,
                              foregroundColor: const Color(0xFF8B0000),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                            ),
                            onPressed: widget.onToggleLanguage,
                            icon: const Icon(Icons.g_translate, size: 15),
                            label: Text(
                              widget.isTelugu ? 'EN' : 'తెలుగు',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 11.5),
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Step Mode Tabs: Request OTP vs Enter 4-Digit OTP
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(9),
                                    onTap: () => setState(() {
                                      _isEnterOtpMode = false;
                                      _feedbackMsg = null;
                                    }),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 9),
                                      decoration: BoxDecoration(
                                        color: !_isEnterOtpMode
                                            ? const Color(0xFF8B0000)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(9),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        _tr('1. Request OTP', '1. OTP అడగండి'),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5,
                                          color: !_isEnterOtpMode
                                              ? Colors.white
                                              : Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(9),
                                    onTap: () => setState(() {
                                      _isEnterOtpMode = true;
                                      _feedbackMsg = null;
                                    }),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 9),
                                      decoration: BoxDecoration(
                                        color: _isEnterOtpMode
                                            ? const Color(0xFF15803D)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(9),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        _tr('2. Enter 4-Digit OTP',
                                            '2. OTP ఎంటర్ చేయండి'),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5,
                                          color: _isEnterOtpMode
                                              ? Colors.white
                                              : Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Role selector in Request mode
                          if (!_isEnterOtpMode) ...[
                            Text(
                              _tr('Select Access Type:', 'వినియోగదారు రకం:'),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12.5),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: ChoiceChip(
                                    label: SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        _tr('Customer', 'కస్టమర్'),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    selected: _role == 'customer',
                                    selectedColor: const Color(0xFFFFE4E6),
                                    onSelected: (_) =>
                                        setState(() => _role = 'customer'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ChoiceChip(
                                    label: SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        _tr('Developer', 'డెవలపర్'),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    selected: _role == 'developer',
                                    selectedColor: const Color(0xFFFFE4E6),
                                    onSelected: (_) =>
                                        setState(() => _role = 'developer'),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                          ],

                          // Mobile / WhatsApp Number (Always visible)
                          TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9+\s-]')),
                              LengthLimitingTextInputFormatter(16),
                            ],
                            decoration: InputDecoration(
                              labelText: _tr(
                                'Your Mobile / WhatsApp Number',
                                'మీ మొబైల్ / వాట్సాప్ నంబర్',
                              ),
                              hintText: '9876543210',
                              prefixIcon: const Icon(Icons.phone_android),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10)),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 12),

                          if (!_isEnterOtpMode) ...[
                            TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                labelText: _tr(
                                  'Shop / Your Name (Optional)',
                                  'షాప్ / మీ పేరు (ఐచ్ఛికం)',
                                ),
                                prefixIcon: const Icon(Icons.storefront),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                isDense: true,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              _tr(
                                'Select OTP Validity Time:',
                                'OTP చెల్లుబాటు సమయం ఎంచుకోండి:',
                              ),
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12.5),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                _buildDurationChip(3),
                                _buildDurationChip(12),
                                _buildDurationChip(24),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 48,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF16A34A),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                onPressed:
                                    _submitting ? null : _handleSendRequest,
                                icon: const Icon(Icons.send, size: 18),
                                label: Text(
                                  _submitting
                                      ? _tr('Opening WhatsApp...', 'పంపుతోంది...')
                                      : _tr(
                                          'Send OTP Request to Owner WhatsApp',
                                          'ఓనర్ వాట్సాప్‌కు OTP అడగండి',
                                        ),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _tr(
                                'Opens WhatsApp (+91 9701515477). Works for Mobile, PC & Laptop!',
                                'ఓనర్ వాట్సాప్ (+91 9701515477) తెరుచుకుంటుంది. మొబైల్ & PC రెండింటిలో పనిచేస్తుంది.',
                              ),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.black54),
                            ),
                          ] else ...[
                            TextField(
                              controller: _otpController,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              maxLength: 4,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 12,
                              ),
                              decoration: InputDecoration(
                                labelText: _tr(
                                    '4-Digit OTP Code', '4-అంకెల OTP కోడ్'),
                                hintText: '••••',
                                counterText: '',
                                prefixIcon: const Icon(Icons.lock_open),
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 48,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF8B0000),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                onPressed:
                                    _submitting ? null : _handleVerifyOtp,
                                icon: const Icon(Icons.verified_user, size: 18),
                                label: Text(
                                  _submitting
                                      ? _tr('Verifying...', 'తనిఖీ చేస్తోంది...')
                                      : _tr('Verify & Open App',
                                          'OTP ధృవీకరించి యాప్ తెరవండి'),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],

                          if (_feedbackMsg != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: _isErrorFeedback
                                    ? Colors.red.shade50
                                    : Colors.green.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _isErrorFeedback
                                      ? Colors.red.shade300
                                      : Colors.green.shade300,
                                ),
                              ),
                              child: Text(
                                _feedbackMsg!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _isErrorFeedback
                                      ? Colors.red.shade900
                                      : Colors.green.shade900,
                                ),
                              ),
                            ),
                          ],

                          const Divider(height: 26),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Expanded(
                                child: Text(
                                  'AT Selection • +91 9701515477',
                                  style: TextStyle(
                                      fontSize: 11, color: Colors.black54),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: widget.otpProvider.openOwnerDesk,
                                icon: const Icon(Icons.admin_panel_settings,
                                    size: 16, color: Color(0xFF8B0000)),
                                label: Text(
                                  _tr('Owner Desk', 'ఓనర్ డెస్క్'),
                                  style: const TextStyle(
                                    color: Color(0xFF8B0000),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Showroom Owner Portal (`atselection025@gmail.com`) for generating 4-digit
/// OTPs (3 hrs / 12 hrs / 24 hrs), approving incoming requests, and revoking grants.
class OwnerOtpDeskScreen extends StatefulWidget {
  final OtpAccessProvider otpProvider;

  const OwnerOtpDeskScreen({super.key, required this.otpProvider});

  @override
  State<OwnerOtpDeskScreen> createState() => _OwnerOtpDeskScreenState();
}

class _OwnerOtpDeskScreenState extends State<OwnerOtpDeskScreen> {
  final _phoneCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _emailCtrl = TextEditingController(text: OtpAccessProvider.ownerEmail);
  final _passwordCtrl = TextEditingController();

  String _role = 'customer';
  int _hours = 12;
  String? _pendingReqId;
  bool _busy = false;
  bool _showEmailLogin = false;
  String? _errorMsg;
  IssuedOtpResult? _lastIssued;

  @override
  void initState() {
    super.initState();
    final p = widget.otpProvider;
    if (p.deepLinkPhone.isNotEmpty) {
      _phoneCtrl.text = p.deepLinkPhone;
      _nameCtrl.text = p.deepLinkName;
      _role = p.deepLinkRole;
      _hours = p.deepLinkHours;
      _pendingReqId =
          p.deepLinkRequestId.isNotEmpty ? p.deepLinkRequestId : null;
    }
    _otpCtrl.text = OtpAccessProvider.generateRandom4DigitOtp();
  }

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _nameCtrl.dispose();
    _otpCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _issueOtp({
    String? phoneOverride,
    String? nameOverride,
    String? roleOverride,
    int? hrsOverride,
    String? reqIdOverride,
  }) async {
    setState(() {
      _busy = true;
      _errorMsg = null;
    });
    final otpToUse = phoneOverride != null
        ? OtpAccessProvider.generateRandom4DigitOtp()
        : _otpCtrl.text;

    final result = await widget.otpProvider.ownerIssueOtp(
      phoneRaw: phoneOverride ?? _phoneCtrl.text,
      name: nameOverride ?? _nameCtrl.text,
      role: roleOverride ?? _role,
      durationHours: hrsOverride ?? _hours,
      otp4Raw: otpToUse,
      requestIdToApprove: reqIdOverride ?? _pendingReqId,
    );

    if (!mounted) return;
    setState(() {
      _busy = false;
      if (result.error != null) {
        _errorMsg = result.error;
      } else {
        _lastIssued = result;
        _pendingReqId = null;
        _otpCtrl.text = OtpAccessProvider.generateRandom4DigitOtp();
      }
    });

    if (result.whatsappReplyUrl != null) {
      openExternalWhatsAppUrl(result.whatsappReplyUrl!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.otpProvider;
    final ownerSignedIn = p.isOwnerSignedIn;

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Text('Owner OTP Desk'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: p.closeOwnerDesk,
        ),
        actions: [
          if (ownerSignedIn) ...[
            TextButton.icon(
              onPressed: p.enterCatalogAsOwner,
              icon: const Icon(Icons.storefront, color: Colors.amber),
              label: const Text(
                'Open Catalog',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              tooltip: 'Sign Out',
              icon: const Icon(Icons.logout),
              onPressed: p.signOutOwner,
            ),
          ],
        ],
      ),
      body: ownerSignedIn ? _buildDashboard() : _buildOwnerSignIn(),
    );
  }

  Widget _buildOwnerSignIn() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Card(
          margin: const EdgeInsets.all(18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.admin_panel_settings,
                    size: 48, color: Color(0xFF8B0000)),
                const SizedBox(height: 10),
                const Text(
                  'AT Selection Owner Verification',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Sign in with ${OtpAccessProvider.ownerEmail} to approve customer/developer requests and issue 4-digit OTPs (3h / 12h / 24h).',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B0000),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: _busy
                      ? null
                      : () async {
                          setState(() {
                            _busy = true;
                            _errorMsg = null;
                          });
                          final err =
                              await widget.otpProvider.signInOwnerWithGoogle();
                          if (mounted) {
                            setState(() {
                              _busy = false;
                              _errorMsg = err;
                            });
                          }
                        },
                  icon: const Icon(Icons.login),
                  label: Text(_busy
                      ? 'Signing in...'
                      : 'Sign in with Google (${OtpAccessProvider.ownerEmail})'),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () =>
                      setState(() => _showEmailLogin = !_showEmailLogin),
                  child: Text(_showEmailLogin
                      ? 'Hide Email/Password Login'
                      : 'Or Sign in with Email & Password'),
                ),
                if (_showEmailLogin) ...[
                  TextField(
                    controller: _emailCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Owner Email', isDense: true),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                        labelText: 'Password', isDense: true),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () async {
                            setState(() {
                              _busy = true;
                              _errorMsg = null;
                            });
                            final err = await widget.otpProvider
                                .signInOwnerWithEmailPassword(
                              _emailCtrl.text,
                              _passwordCtrl.text,
                            );
                            if (mounted) {
                              setState(() {
                                _busy = false;
                                _errorMsg = err;
                              });
                            }
                          },
                    child: const Text('Sign In with Password'),
                  ),
                ],
                if (_errorMsg != null) ...[
                  const SizedBox(height: 10),
                  Text(_errorMsg!,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboard() {
    final db = FirebaseFirestore.instance;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Last Generated OTP Banner
              if (_lastIssued != null)
                Card(
                  color: const Color(0xFFF0FDF4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFF16A34A)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '4-Digit OTP Generated: ${_lastIssued!.otp4} (${_lastIssued!.durationHours} Hrs)',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF166534),
                          ),
                        ),
                        Text(
                          'For: ${OtpAccessProvider.formatDisplayPhone(_lastIssued!.normalizedPhone ?? '')}',
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF16A34A),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () => openExternalWhatsAppUrl(
                              _lastIssued!.whatsappReplyUrl ?? ''),
                          icon: const Icon(Icons.send, size: 17),
                          label: Text(
                              'Send OTP ${_lastIssued!.otp4} on WhatsApp'),
                        ),
                      ],
                    ),
                  ),
                ),

              // Quick Generate OTP Form
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Issue 4-Digit OTP (Customer / Developer)',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: Color(0xFF8B0000)),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          ChoiceChip(
                            label: const Text('Customer'),
                            selected: _role == 'customer',
                            onSelected: (_) =>
                                setState(() => _role = 'customer'),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Developer'),
                            selected: _role == 'developer',
                            onSelected: (_) =>
                                setState(() => _role = 'developer'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _phoneCtrl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Customer / Developer Mobile No',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Name / Shop (Optional)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _otpCtrl,
                              maxLength: 4,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: '4-Digit OTP',
                                counterText: '',
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            tooltip: 'Generate New 4-Digit OTP',
                            onPressed: () => setState(() => _otpCtrl.text =
                                OtpAccessProvider.generateRandom4DigitOtp()),
                            icon: const Icon(Icons.refresh,
                                color: Color(0xFF8B0000)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: OtpAccessProvider.allowedDurations
                            .map((h) => ChoiceChip(
                                  label: Text('$h Hrs'),
                                  selected: _hours == h,
                                  selectedColor: Colors.amber.shade200,
                                  onSelected: (_) =>
                                      setState(() => _hours = h),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 12),
                      if (_errorMsg != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(_errorMsg!,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12)),
                        ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF16A34A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          onPressed: _busy ? null : () => _issueOtp(),
                          icon: const Icon(Icons.verified_user),
                          label: Text(_busy
                              ? 'Generating...'
                              : 'Generate OTP & Send on WhatsApp'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Pending Requests from Visitors
              const Text(
                'Pending OTP Requests',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 6),
              StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: db
                    .collection('otp_requests')
                    .where('status', isEqualTo: 'pending')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Text('Error loading requests: ${snapshot.error}');
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final docs = snapshot.data!.docs.toList()
                    ..sort((a, b) => ((b.data()['createdAtMs'] as num?) ?? 0)
                        .compareTo((a.data()['createdAtMs'] as num?) ?? 0));
                  if (docs.isEmpty) {
                    return const Card(
                      child: Padding(
                        padding: EdgeInsets.all(14),
                        child: Text('No pending OTP requests.',
                            style: TextStyle(color: Colors.black54)),
                      ),
                    );
                  }
                  return Column(
                    children: docs.map((doc) {
                      final d = doc.data();
                      final phone = d['phone']?.toString() ?? '';
                      final name = d['name']?.toString() ?? '';
                      final role = d['role']?.toString() ?? 'customer';
                      final reqHrs =
                          (d['requestedHours'] as num?)?.toInt() ?? 12;
                      final device = d['device']?.toString() ?? '';
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${OtpAccessProvider.formatDisplayPhone(phone)} • ${role.toUpperCase()}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${name.isNotEmpty ? "$name • " : ""}Requested $reqHrs Hrs • $device',
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.black87),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF16A34A),
                                      foregroundColor: Colors.white,
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: _busy
                                        ? null
                                        : () => _issueOtp(
                                              phoneOverride: phone,
                                              nameOverride: name,
                                              roleOverride: role,
                                              hrsOverride: reqHrs,
                                              reqIdOverride: doc.id,
                                            ),
                                    icon: const Icon(Icons.check, size: 16),
                                    label: Text('Approve ${reqHrs}h'),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.red,
                                      visualDensity: VisualDensity.compact,
                                    ),
                                    onPressed: _busy
                                        ? null
                                        : () => widget.otpProvider
                                            .ownerRejectRequest(doc.id),
                                    icon: const Icon(Icons.close, size: 16),
                                    label: const Text('Reject'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Active & Recent Issued OTPs (Owner Log)
              const Text(
                'Active & Recent Issued OTPs',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 6),
              StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: db.collection('owner_otp_log').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Text('Error loading log: ${snapshot.error}');
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final docs = snapshot.data!.docs.toList()
                    ..sort((a, b) => ((b.data()['createdAtMs'] as num?) ?? 0)
                        .compareTo((a.data()['createdAtMs'] as num?) ?? 0));
                  if (docs.isEmpty) {
                    return const Card(
                      child: Padding(
                        padding: EdgeInsets.all(14),
                        child: Text('No OTPs issued yet.',
                            style: TextStyle(color: Colors.black54)),
                      ),
                    );
                  }
                  final now = DateTime.now().millisecondsSinceEpoch;
                  return Column(
                    children: docs.take(20).map((doc) {
                      final d = doc.data();
                      final phone = d['phone']?.toString() ?? '';
                      final otp = d['otp']?.toString() ?? '';
                      final hrs = (d['durationHours'] as num?)?.toInt() ?? 0;
                      final active = d['active'] == true;
                      final exp = (d['expiresAtMs'] as num?)?.toInt() ?? 0;
                      final expired = exp <= now;
                      final statusText = !active
                          ? 'Revoked'
                          : (expired ? 'Expired' : 'Active (${hrs}h)');
                      return Card(
                        child: ListTile(
                          title: Text(
                            '${OtpAccessProvider.formatDisplayPhone(phone)} • OTP: $otp',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                              '${(d['role'] ?? 'customer').toString().toUpperCase()} • $statusText'),
                          trailing: active && !expired
                              ? OutlinedButton(
                                  onPressed: () =>
                                      widget.otpProvider.ownerRevokeGrant(doc.id),
                                  child: const Text('Revoke',
                                      style: TextStyle(color: Colors.red)),
                                )
                              : null,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
