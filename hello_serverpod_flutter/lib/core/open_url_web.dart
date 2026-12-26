import 'dart:js_interop';

@JS('window.open')
external JSAny? _jsWindowOpen(
  JSString url,
  JSString target,
  JSString features,
);

/// Opens an already-validated `http://` or `https://` URL directly in a new
/// browser tab with `noopener,noreferrer`.
bool tryOpenExternalUrlInBrowser(String url) {
  try {
    _jsWindowOpen(url.toJS, '_blank'.toJS, 'noopener,noreferrer'.toJS);
    return true;
  } catch (_) {
    return false;
  }
}
