import 'dart:js_interop';

@JS('window.open')
external JSAny? _jsWindowOpen(JSString url, JSString target);

@JS('window.location')
external _JsLocation get _jsLocation;

extension type _JsLocation._(JSObject _) implements JSObject {
  external void assign(JSString url);
}

/// Opens the WhatsApp chat/order URL synchronously from a user tap on web.
/// Falls back to same-tab navigation if a mobile popup blocker blocks `_blank`.
bool openExternalWhatsAppUrl(String url) {
  try {
    final handle = _jsWindowOpen(url.toJS, '_blank'.toJS);
    if (handle != null) {
      return true;
    }
  } catch (_) {}
  try {
    _jsLocation.assign(url.toJS);
    return true;
  } catch (_) {
    return false;
  }
}
