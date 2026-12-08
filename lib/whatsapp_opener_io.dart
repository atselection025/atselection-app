import 'dart:io' show Platform;
import 'package:flutter/services.dart';

const MethodChannel _androidLauncherChannel = MethodChannel(
  'in.atselection.at_selection_app/launcher',
);

/// Opens the WhatsApp/external URL natively on Android via MainActivity Intent.
bool openExternalWhatsAppUrl(String url) {
  if (!Platform.isAndroid) {
    return false;
  }
  try {
    _androidLauncherChannel.invokeMethod<bool>('openUrl', {'url': url});
    return true;
  } catch (_) {
    return false;
  }
}
