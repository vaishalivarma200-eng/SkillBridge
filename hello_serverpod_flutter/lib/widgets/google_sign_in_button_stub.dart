import 'package:flutter/widgets.dart';

/// Returns `null` on non-web platforms so [AuthScreen] renders its native
/// SkillBridge Google Sign-In button backed by `authenticate()`.
Widget? buildWebGoogleSignInButton({double? minimumWidth}) => null;
