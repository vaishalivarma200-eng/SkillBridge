import 'package:flutter/material.dart';

import 'client.dart';
import 'core/api_error.dart';
import 'core/auth_state.dart';
import 'horizontal_stream.dart';
import 'repositories/profile_repository.dart';
import 'screens/auth_screen.dart';
import 'screens/profile_screen.dart';
import 'widgets/skillbridge_ui.dart';

/// Named route paths for SkillBridge Web and native navigation.
abstract final class SkillBridgeRoutes {
  static const String authLanding = '/';
  static const String signIn = '/sign-in';
  static const String createAccount = '/create-account';
  static const String dashboard = '/dashboard';
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

enum _AuthRouteBucket {
  initializing,
  signedOut,
  guest,
  signedIn,
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  late _AuthRouteBucket _lastBucket;

  @override
  void initState() {
    super.initState();
    _lastBucket = _bucketFor(authState.snapshot);
    authState.addListener(_onAuthStateChanged);
  }

  @override
  void dispose() {
    authState.removeListener(_onAuthStateChanged);
    super.dispose();
  }

  _AuthRouteBucket _bucketFor(AuthSnapshot snapshot) {
    return switch (snapshot.status) {
      AuthStatus.initializing => _AuthRouteBucket.initializing,
      AuthStatus.guest => _AuthRouteBucket.guest,
      AuthStatus.signedIn => _AuthRouteBucket.signedIn,
      AuthStatus.error when snapshot.authUserId != null =>
        _AuthRouteBucket.signedIn,
      AuthStatus.signedOut || AuthStatus.error => _AuthRouteBucket.signedOut,
    };
  }

  void _onAuthStateChanged() {
    final snapshot = authState.snapshot;
    final nextBucket = _bucketFor(snapshot);
    if (nextBucket == _lastBucket) return;
    _lastBucket = nextBucket;

    final navigator = _navigatorKey.currentState;
    if (navigator == null) return;

    switch (nextBucket) {
      case _AuthRouteBucket.initializing:
        return;
      case _AuthRouteBucket.signedIn:
      case _AuthRouteBucket.guest:
        navigator.pushNamedAndRemoveUntil(
          SkillBridgeRoutes.dashboard,
          (route) => false,
        );
      case _AuthRouteBucket.signedOut:
        final exitRoute = authState.postExitRoute;
        navigator.pushNamedAndRemoveUntil(
          SkillBridgeRoutes.authLanding,
          (route) => false,
        );
        if (exitRoute != null && exitRoute != SkillBridgeRoutes.authLanding) {
          navigator.pushNamed(exitRoute);
        }
    }
  }

  Route<dynamic> _redirectRoute(RouteSettings settings, String targetRoute) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => _RedirectRouteScreen(targetRoute: targetRoute),
    );
  }

  String _normalizedRoutePath(String? rawName) {
    final uri = Uri.tryParse(rawName ?? SkillBridgeRoutes.authLanding);
    var path = uri?.path ?? SkillBridgeRoutes.authLanding;
    if (path.isEmpty) return SkillBridgeRoutes.authLanding;
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }
    return path;
  }

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    final snapshot = authState.snapshot;
    final bucket = _bucketFor(snapshot);
    final path = _normalizedRoutePath(settings.name);

    switch (path) {
      case SkillBridgeRoutes.authLanding:
        if (bucket == _AuthRouteBucket.initializing) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const _InitializingRouteScreen(),
          );
        }
        if (bucket == _AuthRouteBucket.signedIn ||
            bucket == _AuthRouteBucket.guest) {
          return _redirectRoute(settings, SkillBridgeRoutes.dashboard);
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => AuthScreen(
            initialView: AuthInitialView.landing,
            initialError: snapshot.error,
            useNamedRoutes: true,
          ),
        );

      case SkillBridgeRoutes.signIn:
      case '/login':
        if (bucket == _AuthRouteBucket.initializing) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const _InitializingRouteScreen(),
          );
        }
        if (bucket == _AuthRouteBucket.signedIn ||
            bucket == _AuthRouteBucket.guest) {
          return _redirectRoute(settings, SkillBridgeRoutes.dashboard);
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => AuthScreen(
            initialView: AuthInitialView.signIn,
            initialError: snapshot.error,
            useNamedRoutes: true,
          ),
        );

      case SkillBridgeRoutes.createAccount:
      case '/register':
        if (bucket == _AuthRouteBucket.initializing) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const _InitializingRouteScreen(),
          );
        }
        if (bucket == _AuthRouteBucket.signedIn ||
            bucket == _AuthRouteBucket.guest) {
          return _redirectRoute(settings, SkillBridgeRoutes.dashboard);
        }
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AuthScreen(
            initialView: AuthInitialView.createAccount,
            useNamedRoutes: true,
          ),
        );

      case SkillBridgeRoutes.dashboard:
        if (bucket == _AuthRouteBucket.initializing) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const _InitializingRouteScreen(),
          );
        }
        if (bucket == _AuthRouteBucket.guest) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => const SkillBridgeStreamPage(isGuest: true),
          );
        }
        if (bucket == _AuthRouteBucket.signedIn) {
          return MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => _ProfileGate(
              key: ValueKey(snapshot.authUserId ?? 'restored'),
            ),
          );
        }
        return _redirectRoute(settings, SkillBridgeRoutes.authLanding);

      default:
        final fallback =
            (bucket == _AuthRouteBucket.signedIn ||
                bucket == _AuthRouteBucket.guest)
            ? SkillBridgeRoutes.dashboard
            : SkillBridgeRoutes.authLanding;
        return _redirectRoute(settings, fallback);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillBridge',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: SkillBridgePalette.forest,
          primary: SkillBridgePalette.forest,
          secondary: SkillBridgePalette.sage,
          surface: SkillBridgePalette.warmPaper,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: SkillBridgePalette.linen,
        textTheme: SkillBridgeType.buildTextTheme(),
        appBarTheme: AppBarTheme(
          backgroundColor: SkillBridgePalette.linen,
          foregroundColor: SkillBridgePalette.forest,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: SkillBridgeType.heading(size: 21),
        ),
        dividerTheme: const DividerThemeData(
          color: SkillBridgePalette.rule,
          thickness: 1,
          space: 1,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: SkillBridgePalette.warmPaper,
          indicatorColor: SkillBridgePalette.softSage,
          elevation: 0,
          height: 66,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return SkillBridgeType.label(
              size: 11.2,
              weight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected
                  ? SkillBridgePalette.forest
                  : SkillBridgePalette.muted,
            );
          }),
        ),
      ),
      initialRoute: SkillBridgeRoutes.authLanding,
      onGenerateRoute: _onGenerateRoute,
      onUnknownRoute: (settings) {
        final bucket = _bucketFor(authState.snapshot);
        final fallback =
            (bucket == _AuthRouteBucket.signedIn ||
                bucket == _AuthRouteBucket.guest)
            ? SkillBridgeRoutes.dashboard
            : SkillBridgeRoutes.authLanding;
        return _redirectRoute(settings, fallback);
      },
    );
  }
}

class _InitializingRouteScreen extends StatelessWidget {
  const _InitializingRouteScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF4F1E8),
      body: Center(
        child: CircularProgressIndicator(color: Color(0xFF244B3A)),
      ),
    );
  }
}

class _RedirectRouteScreen extends StatefulWidget {
  final String targetRoute;

  const _RedirectRouteScreen({required this.targetRoute});

  @override
  State<_RedirectRouteScreen> createState() => _RedirectRouteScreenState();
}

class _RedirectRouteScreenState extends State<_RedirectRouteScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(
        widget.targetRoute,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) => const _InitializingRouteScreen();
}

class _ProfileGate extends StatefulWidget {
  const _ProfileGate({super.key});

  @override
  State<_ProfileGate> createState() => _ProfileGateState();
}

class _ProfileGateState extends State<_ProfileGate> {
  late final ProfileRepository _profileRepository;
  bool _checking = true;
  bool _needsOnboarding = false;
  ApiError? _error;

  @override
  void initState() {
    super.initState();
    _profileRepository = ProfileRepository(client: client);
    _checkProfile();
  }

  Future<void> _checkProfile() async {
    setState(() {
      _checking = true;
      _error = null;
    });
    try {
      final profile = await _profileRepository.getProfileOrNull();
      if (!mounted) return;
      setState(() {
        _needsOnboarding = profile == null;
        _checking = false;
      });
    } on ApiError catch (e) {
      if (!mounted) return;
      if (e.isUnauthorized) {
        await authState.signOutDevice();
        return;
      }
      setState(() {
        _error = e;
        _checking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking) {
      return const Scaffold(
        backgroundColor: Color(0xFFF4F1E8),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF244B3A)),
        ),
      );
    }

    if (_error != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF4F1E8),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _error!.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF244B3A)),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _checkProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF244B3A),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (_needsOnboarding) {
      return ProfileScreen(
        isOnboarding: true,
        onCompleted: () => setState(() => _needsOnboarding = false),
      );
    }

    return const SkillBridgeStreamPage();
  }
}
