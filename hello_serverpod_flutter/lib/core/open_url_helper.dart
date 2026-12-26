import 'open_url_stub.dart'
    if (dart.library.js_interop) 'open_url_web.dart'
    as impl;

/// Attempts to open a validated `http://` or `https://` URL directly in a new
/// tab on Web. Returns `false` on native platforms where no launcher plugin is
/// installed, allowing callers to fall back to [showSafeUrlDialog].
bool openExternalWebUrl(String validatedUrl) =>
    impl.tryOpenExternalUrlInBrowser(validatedUrl);
