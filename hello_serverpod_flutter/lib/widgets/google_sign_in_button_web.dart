import 'package:flutter/widgets.dart';
import 'package:google_sign_in_web/web_only.dart' as web_gis;

/// Renders Google Identity Services' official Web Sign-In button when running
/// on Flutter Web (`google_sign_in_web` does not support `authenticate()`).
Widget? buildWebGoogleSignInButton({double? minimumWidth}) {
  return web_gis.renderButton(
    configuration: web_gis.GSIButtonConfiguration(
      type: web_gis.GSIButtonType.standard,
      theme: web_gis.GSIButtonTheme.outline,
      size: web_gis.GSIButtonSize.large,
      text: web_gis.GSIButtonText.continueWith,
      shape: web_gis.GSIButtonShape.rectangular,
      minimumWidth: minimumWidth,
    ),
  );
}
