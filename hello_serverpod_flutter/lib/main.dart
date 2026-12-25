import 'package:flutter/material.dart';

import 'client.dart';
import 'core/api_error.dart';
import 'core/auth_state.dart';
import 'horizontal_stream.dart';
import 'repositories/profile_repository.dart';
import 'screens/auth_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillBridge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF244B3A),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F1E8),
      ),
      home: const _SkillBridgeAuthGate(),
    );
  }
}

class _SkillBridgeAuthGate extends StatelessWidget {
  const _SkillBridgeAuthGate();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: authState,
      builder: (context, _) {
        final snapshot = authState.snapshot;

        return switch (snapshot.status) {
          AuthStatus.initializing => const Scaffold(
            backgroundColor: Color(0xFFF4F1E8),
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF244B3A)),
            ),
          ),
          AuthStatus.signedOut => const AuthScreen(),
          AuthStatus.guest => const SkillBridgeStreamPage(isGuest: true),
          AuthStatus.error when snapshot.authUserId == null => AuthScreen(
            initialError: snapshot.error,
          ),
          AuthStatus.signedIn || AuthStatus.error => _ProfileGate(
            key: ValueKey(snapshot.authUserId ?? 'restored'),
          ),
        };
      },
    );
  }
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
