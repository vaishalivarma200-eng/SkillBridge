import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../core/google_sign_in_service.dart';
import '../repositories/auth_repository.dart';
import '../widgets/google_sign_in_button_helper.dart';

/// Entry view supported by the unified [AuthScreen] (without creating
/// duplicate auth screens).
enum AuthInitialView {
  landing,
  signIn,
  createAccount,
}

enum _AuthMode { landing, login, register, resetPassword }

/// Nature-inspired SkillBridge authentication landing, email + password, and
/// Google Sign-In screen wired directly to Serverpod Auth IDP 4.2.0 endpoints.
class AuthScreen extends StatefulWidget {
  final ApiError? initialError;
  final bool initialRegister;
  final AuthInitialView? initialView;
  final bool useNamedRoutes;

  const AuthScreen({
    super.key,
    this.initialError,
    this.initialRegister = false,
    this.initialView,
    this.useNamedRoutes = false,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static const _forest = Color(0xFF244B3A);
  static const _sage = Color(0xFF42694F);
  static const _linen = Color(0xFFF4F1E8);
  static const _sand = Color(0xFF9B855B);
  static const _border = Color(0xFFE5E0D4);
  static const _muted = Color(0xFF77766C);

  late final AuthRepository _authRepository;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _codeController = TextEditingController();

  _AuthMode _mode = _AuthMode.login;
  int _step = 0; // 0: email, 1: verify code, 2: set password
  bool _loading = false;
  bool _obscurePassword = true;
  bool _checkingGoogle = true;
  bool _googleServerConfigured = false;
  bool _googleClientReady = false;
  StreamSubscription<String>? _webTokenSub;
  StreamSubscription<Object>? _webErrSub;

  UuidValue? _requestId;
  String? _verificationToken;
  ApiError? _error;
  String? _infoMessage;

  @override
  void initState() {
    super.initState();
    _authRepository = AuthRepository(client: client);
    _error = widget.initialError;
    _mode = switch (widget.initialView) {
      AuthInitialView.landing => _AuthMode.landing,
      AuthInitialView.signIn => _AuthMode.login,
      AuthInitialView.createAccount => _AuthMode.register,
      null => widget.initialRegister ? _AuthMode.register : _AuthMode.landing,
    };
    if (_mode != _AuthMode.landing) {
      _initGoogleSignIn();
    } else {
      _checkingGoogle = false;
    }
  }

  Future<void> _initGoogleSignIn() async {
    _webTokenSub = GoogleSignInService.webIdTokenEvents.listen((idToken) async {
      if (!mounted || _loading) return;
      setState(() {
        _loading = true;
        _error = null;
        _infoMessage = 'Completing Google sign-in…';
      });
      try {
        await _authRepository.completeGoogleLoginWithIdToken(idToken);
      } on ApiError catch (e) {
        if (mounted) {
          setState(() {
            _infoMessage = null;
            _error = e;
          });
        }
      } finally {
        if (mounted) setState(() => _loading = false);
      }
    });

    _webErrSub = GoogleSignInService.webErrorEvents.listen((err) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _infoMessage = null;
        _error = err is ApiError
            ? err
            : const ApiError(
                kind: ApiErrorKind.unauthorized,
                code: 'google_web_sign_in_failed',
                message:
                    'Google Sign-In could not be completed in this browser. Check authorized origins or sign in with email and password.',
                retryable: true,
              );
      });
    });

    final availability = await _authRepository.checkGoogleAvailability();
    if (!mounted) return;
    setState(() {
      _googleServerConfigured = availability.serverConfigured;
      _googleClientReady = availability.clientReady;
      _checkingGoogle = false;
    });
  }

  @override
  void dispose() {
    _webTokenSub?.cancel();
    _webErrSub?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _switchMode(_AuthMode mode) {
    if (widget.useNamedRoutes && mode != _AuthMode.resetPassword) {
      if (mode == _AuthMode.landing) {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        } else {
          Navigator.of(context).pushReplacementNamed('/');
        }
        return;
      }
      final targetRoute = mode == _AuthMode.register
          ? '/create-account'
          : '/sign-in';
      if (_mode == _AuthMode.landing) {
        Navigator.of(context).pushNamed(targetRoute);
      } else {
        Navigator.of(context).pushReplacementNamed(targetRoute);
      }
      return;
    }
    if (mode != _AuthMode.landing && _webTokenSub == null) {
      setState(() => _checkingGoogle = true);
      _initGoogleSignIn();
    }
    setState(() {
      _mode = mode;
      _step = 0;
      _requestId = null;
      _verificationToken = null;
      _codeController.clear();
      _passwordController.clear();
      _error = null;
      _infoMessage = null;
    });
  }

  Future<void> _submit() async {
    if (_loading) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final code = _codeController.text.trim();

    if (email.isEmpty && _step == 0) {
      _showValidation('Please enter your email address.');
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _infoMessage = null;
    });

    try {
      switch (_mode) {
        case _AuthMode.landing:
          return;

        case _AuthMode.login:
          if (password.isEmpty) {
            _showValidation('Please enter your password.');
            return;
          }
          await _authRepository.login(email: email, password: password);

        case _AuthMode.register:
          await _handleRegisterStep(
            email: email,
            code: code,
            password: password,
          );

        case _AuthMode.resetPassword:
          await _handleResetStep(email: email, code: code, password: password);
      }
    } on ApiError catch (e) {
      if (mounted) {
        setState(() => _error = e);
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _handleRegisterStep({
    required String email,
    required String code,
    required String password,
  }) async {
    if (_step == 0) {
      final requestId = await _authRepository.startRegistration(email: email);
      if (!mounted) return;
      setState(() {
        _requestId = requestId;
        _step = 1;
        _infoMessage =
            'We sent a verification code to $email. Please check your inbox and spam folder.';
      });
      return;
    }

    if (_step == 1) {
      if (_requestId == null || code.isEmpty) {
        _showValidation('Please enter the verification code.');
        return;
      }
      final token = await _authRepository.verifyRegistrationCode(
        accountRequestId: _requestId!,
        verificationCode: code,
      );
      if (!mounted) return;
      setState(() {
        _verificationToken = token;
        _step = 2;
        _infoMessage = 'Code verified. Choose a password (8+ characters).';
      });
      return;
    }

    if (_verificationToken == null || password.length < 8) {
      _showValidation('Password must be at least 8 characters.');
      return;
    }
    await _authRepository.finishRegistration(
      registrationToken: _verificationToken!,
      password: password,
    );
  }

  Future<void> _handleResetStep({
    required String email,
    required String code,
    required String password,
  }) async {
    if (_step == 0) {
      final requestId = await _authRepository.startPasswordReset(email: email);
      if (!mounted) return;
      setState(() {
        _requestId = requestId;
        _step = 1;
        _infoMessage =
            'If an account exists for $email, we sent a password reset code. '
            'Please check your inbox and spam folder.';
      });
      return;
    }

    if (_step == 1) {
      if (_requestId == null || code.isEmpty) {
        _showValidation('Please enter the reset verification code.');
        return;
      }
      final token = await _authRepository.verifyPasswordResetCode(
        passwordResetRequestId: _requestId!,
        verificationCode: code,
      );
      if (!mounted) return;
      setState(() {
        _verificationToken = token;
        _step = 2;
        _infoMessage =
            'Code verified. Enter your new password (8+ characters).';
      });
      return;
    }

    if (_verificationToken == null || password.length < 8) {
      _showValidation('New password must be at least 8 characters.');
      return;
    }
    await _authRepository.finishPasswordReset(
      finishPasswordResetToken: _verificationToken!,
      newPassword: password,
    );
    if (!mounted) return;
    _switchMode(_AuthMode.login);
    setState(() {
      _infoMessage = 'Password updated. Please sign in with your new password.';
    });
  }

  Future<void> _resendCode() async {
    if (_loading) return;
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      _showValidation('Go back and enter your email address first.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _infoMessage = null;
    });
    try {
      if (_mode == _AuthMode.register) {
        final requestId = await _authRepository.startRegistration(email: email);
        if (!mounted) return;
        setState(() {
          _requestId = requestId;
          _infoMessage =
              'A new verification code was requested for $email. Check your inbox and spam folder.';
        });
      } else if (_mode == _AuthMode.resetPassword) {
        final requestId = await _authRepository.startPasswordReset(
          email: email,
        );
        if (!mounted) return;
        setState(() {
          _requestId = requestId;
          _infoMessage =
              'If an account exists for $email, a new reset code was requested. Check your inbox and spam folder.';
        });
      }
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
      _infoMessage = null;
    });
    try {
      final result = await _authRepository.loginWithGoogle();
      if (result == null && mounted) {
        setState(() {
          _infoMessage = 'Google sign-in was cancelled.';
        });
      }
    } on ApiError catch (e) {
      if (mounted) {
        setState(() => _error = e);
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  void _showValidation(String message) {
    setState(() {
      _loading = false;
      _error = ApiError(kind: ApiErrorKind.validation, message: message);
    });
  }

  String get _primaryButtonLabel => switch ((_mode, _step)) {
    (_AuthMode.landing, _) => 'Sign In',
    (_AuthMode.login, _) => 'Sign in',
    (_AuthMode.register, 0) => 'Send verification code',
    (_AuthMode.register, 1) => 'Verify code',
    (_AuthMode.register, _) => 'Create account',
    (_AuthMode.resetPassword, 0) => 'Send reset code',
    (_AuthMode.resetPassword, 1) => 'Verify reset code',
    (_AuthMode.resetPassword, _) => 'Update password',
  };

  @override
  Widget build(BuildContext context) {
    final canPopToLanding =
        _mode != _AuthMode.landing &&
        (widget.useNamedRoutes || Navigator.of(context).canPop());
    return Scaffold(
      backgroundColor: _linen,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (canPopToLanding) ...[
                    TextButton.icon(
                      onPressed: _loading
                          ? null
                          : () => _switchMode(_AuthMode.landing),
                      style: TextButton.styleFrom(
                        foregroundColor: _forest,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: const Text(
                        'All sign-in options',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  Row(
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: _forest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.eco,
                          color: Color(0xFFE8E8D8),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'SkillBridge',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                color: _forest,
                              ),
                            ),
                            Text(
                              'GROWTH IS NATURAL. LEARNING IS A JOURNEY.',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 8.5,
                                letterSpacing: 1.1,
                                color: _muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    switch (_mode) {
                      _AuthMode.landing => 'Welcome to SkillBridge',
                      _AuthMode.login => 'Welcome back',
                      _AuthMode.register => 'Begin your journey',
                      _AuthMode.resetPassword => 'Reset password',
                    },
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: _forest,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    switch (_mode) {
                      _AuthMode.landing =>
                        'Sign in to your account or create a new one to save goals, skills, and learning plans.',
                      _AuthMode.login =>
                        'Sign in with your email and password or Google to continue.',
                      _AuthMode.register =>
                        'Step ${_step + 1} of 3 — verify your email and set a password.',
                      _AuthMode.resetPassword =>
                        'Step ${_step + 1} of 3 — verify your code to set a new password.',
                    },
                    style: const TextStyle(fontSize: 13, color: _muted),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_error != null) ...[
                          _banner(
                            message: _error!.message,
                            background: const Color(0xFFFBEAE8),
                            foreground: const Color(0xFF7A2E25),
                            icon: Icons.error_outline,
                          ),
                          const SizedBox(height: 14),
                        ],
                        if (_infoMessage != null) ...[
                          _banner(
                            message: _infoMessage!,
                            background: const Color(0xFFEAF0E8),
                            foreground: _forest,
                            icon: Icons.info_outline,
                          ),
                          const SizedBox(height: 14),
                        ],
                        if (_mode == _AuthMode.landing) ...[
                          ElevatedButton.icon(
                            onPressed: _loading
                                ? null
                                : () => _switchMode(_AuthMode.login),
                            icon: const Icon(Icons.login_rounded, size: 18),
                            label: const Text(
                              'Sign In',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _forest,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            onPressed: _loading
                                ? null
                                : () => _switchMode(_AuthMode.register),
                            icon: const Icon(
                              Icons.person_add_outlined,
                              size: 18,
                            ),
                            label: const Text(
                              'Create Account',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _forest,
                              backgroundColor: const Color(0xFFFAF9F5),
                              side: const BorderSide(color: Color(0xFFC6D2BF)),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(color: _border, height: 1),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  'OR',
                                  style: TextStyle(
                                    fontSize: 11,
                                    letterSpacing: 0.8,
                                    color: _muted,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(color: _border, height: 1),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          OutlinedButton.icon(
                            onPressed: _loading
                                ? null
                                : () => authState.enterGuestMode(),
                            icon: const Icon(Icons.explore_outlined, size: 18),
                            label: const Text(
                              'Explore as Guest (No Account)',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _forest,
                              side: const BorderSide(color: _border),
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Read-only preview of Latest Tech Updates & public Opportunities. Guest browsing does not save goals, skills, or projects.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.3,
                              height: 1.35,
                              color: _muted,
                            ),
                          ),
                        ] else ...[
                          if (_mode == _AuthMode.login || _step == 0) ...[
                            TextField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                              enabled: !_loading,
                              decoration: _inputDecoration(
                                'Email address',
                                Icons.email_outlined,
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                          if (_mode != _AuthMode.login && _step == 1) ...[
                            TextField(
                              controller: _codeController,
                              enabled: !_loading,
                              decoration: _inputDecoration(
                                'Verification code',
                                Icons.verified_user_outlined,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: _loading ? null : _resendCode,
                                child: const Text(
                                  'Resend code',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _sage,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                          ],
                          if (_mode == _AuthMode.login || _step == 2) ...[
                            TextField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              enabled: !_loading,
                              onSubmitted: (_) => _submit(),
                              decoration:
                                  _inputDecoration(
                                    _mode == _AuthMode.resetPassword
                                        ? 'New password'
                                        : 'Password',
                                    Icons.lock_outline,
                                  ).copyWith(
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        size: 20,
                                      ),
                                    ),
                                  ),
                            ),
                            const SizedBox(height: 18),
                          ],
                          ElevatedButton(
                            onPressed: _loading ? null : _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _forest,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(13),
                              ),
                            ),
                            child: _loading
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    _primaryButtonLabel,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                          ),
                          if (_mode == _AuthMode.login ||
                              (_mode == _AuthMode.register && _step == 0)) ...[
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(color: _border, height: 1),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child: Text(
                                    'OR',
                                    style: TextStyle(
                                      fontSize: 11,
                                      letterSpacing: 0.8,
                                      color: _muted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(color: _border, height: 1),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            if (_checkingGoogle)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Center(
                                  child: SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: _sage,
                                    ),
                                  ),
                                ),
                              )
                            else if (kIsWeb &&
                                _googleServerConfigured &&
                                _googleClientReady)
                              LayoutBuilder(
                                builder: (context, constraints) {
                                  final btn = buildWebGoogleSignInButton(
                                    minimumWidth: constraints.maxWidth.clamp(
                                      200.0,
                                      380.0,
                                    ),
                                  );
                                  if (btn == null) {
                                    return const SizedBox.shrink();
                                  }
                                  return Center(
                                    child: SizedBox(height: 46, child: btn),
                                  );
                                },
                              )
                            else if (!kIsWeb &&
                                _googleServerConfigured &&
                                _googleClientReady)
                              OutlinedButton.icon(
                                onPressed: _loading ? null : _signInWithGoogle,
                                icon: const _GoogleBadge(),
                                label: const Text(
                                  'Continue with Google',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: _forest,
                                  backgroundColor: const Color(0xFFFAF9F5),
                                  side: const BorderSide(color: _border),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 13,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                              )
                            else
                              Container(
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFAF9F5),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: _border),
                                ),
                                child: Row(
                                  children: [
                                    const _GoogleBadge(),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        _googleServerConfigured
                                            ? 'Google Sign-In awaits Web/Android client setup — use email & password.'
                                            : 'Google Sign-In is not configured on this server yet — sign in with email & password.',
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          color: _muted,
                                          height: 1.35,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                          if (_mode == _AuthMode.login) ...[
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: _loading
                                  ? null
                                  : () => authState.enterGuestMode(),
                              icon: const Icon(
                                Icons.explore_outlined,
                                size: 18,
                              ),
                              label: const Text(
                                'Explore as Guest (No Account)',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _forest,
                                side: const BorderSide(
                                  color: Color(0xFFC6D2BF),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 13,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(13),
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Read-only preview of Latest Tech Updates & public Opportunities. Guest browsing does not save goals, skills, or projects.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11.3,
                                height: 1.35,
                                color: _muted,
                              ),
                            ),
                          ],
                        ],
                      ],
                    ),
                  ),
                  if (_mode == _AuthMode.login) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'New here? ',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: _muted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextButton(
                            onPressed: _loading
                                ? null
                                : () => _switchMode(_AuthMode.register),
                            style: TextButton.styleFrom(
                              foregroundColor: _forest,
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Sign up',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: _forest,
                                fontWeight: FontWeight.w800,
                                decoration: TextDecoration.underline,
                                decorationColor: _forest,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Center(
                      child: TextButton(
                        onPressed: _loading
                            ? null
                            : () => _switchMode(_AuthMode.resetPassword),
                        style: TextButton.styleFrom(
                          foregroundColor: _sand,
                          visualDensity: VisualDensity.compact,
                        ),
                        child: const Text(
                          'Forgot password?',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ] else if (_mode == _AuthMode.register) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            'Already have an account? ',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: _muted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextButton(
                            onPressed: _loading
                                ? null
                                : () => _switchMode(_AuthMode.login),
                            style: TextButton.styleFrom(
                              foregroundColor: _forest,
                              visualDensity: VisualDensity.compact,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Log in',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: _forest,
                                fontWeight: FontWeight.w800,
                                decoration: TextDecoration.underline,
                                decorationColor: _forest,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else if (_mode == _AuthMode.resetPassword) ...[
                    const SizedBox(height: 16),
                    Center(
                      child: TextButton(
                        onPressed: _loading
                            ? null
                            : () => _switchMode(_AuthMode.login),
                        child: const Text(
                          'Back to sign in',
                          style: TextStyle(
                            color: _sage,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _banner({
    required String message,
    required Color background,
    required Color foreground,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(fontSize: 12.5, color: foreground, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: _sage),
      filled: true,
      fillColor: const Color(0xFFFAF9F5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _forest, width: 1.5),
      ),
    );
  }
}

/// Restrained monochrome badge for the "Continue with Google" button that
/// stays consistent with SkillBridge's natural, non-neon aesthetic.
class _GoogleBadge extends StatelessWidget {
  const _GoogleBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFD6D1C4)),
      ),
      child: const Text(
        'G',
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          color: Color(0xFF244B3A),
          height: 1.0,
        ),
      ),
    );
  }
}
