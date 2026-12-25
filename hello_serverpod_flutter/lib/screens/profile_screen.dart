import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/profile_repository.dart';

/// Onboarding and editable profile/preferences screen backed by
/// `client.profile` and `authState`.
class ProfileScreen extends StatefulWidget {
  final bool isOnboarding;
  final VoidCallback? onCompleted;

  const ProfileScreen({
    super.key,
    this.isOnboarding = false,
    this.onCompleted,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _forest = Color(0xFF244B3A);
  static const _sage = Color(0xFF42694F);
  static const _linen = Color(0xFFF4F1E8);
  static const _border = Color(0xFFE5E0D4);
  static const _muted = Color(0xFF77766C);

  late final ProfileRepository _profileRepository;

  final _nameController = TextEditingController();
  final _interestsController = TextEditingController();
  final _domainsController = TextEditingController();

  ExperienceLevel _experienceLevel = ExperienceLevel.beginner;
  UpdateCadencePreference _cadence = UpdateCadencePreference.balancedDigest;
  GuidanceStylePreference _guidanceStyle =
      GuidanceStylePreference.conciseActionable;
  bool _notificationsEnabled = true;
  bool _importantUpdatesEnabled = true;
  bool _ordinaryUpdatesEnabled = true;
  bool _proactiveSuggestionsEnabled = true;

  bool _loading = true;
  bool _saving = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _profileRepository = ProfileRepository(client: client);
    _loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _interestsController.dispose();
    _domainsController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    if (widget.isOnboarding) {
      setState(() => _loading = false);
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await _profileRepository.getProfileOrNull();
      if (profile != null) {
        _nameController.text = profile.displayName;
        _interestsController.text = profile.areasOfInterest.join(', ');
        _domainsController.text = profile.preferredTechDomains.join(', ');
        _experienceLevel = profile.experienceLevel;

        final prefs = await _profileRepository.getPreferences();
        _cadence = prefs.updateCadence;
        _guidanceStyle = prefs.guidanceStyle;
        _notificationsEnabled = prefs.notificationsEnabled;
        _importantUpdatesEnabled = prefs.importantUpdatesEnabled;
        _ordinaryUpdatesEnabled = prefs.ordinaryUpdatesEnabled;
        _proactiveSuggestionsEnabled = prefs.proactiveSuggestionsEnabled;
      }
    } on ApiError catch (e) {
      _error = e;
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  List<String> _parseList(String raw) {
    return raw
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          field: 'displayName',
          message: 'Please enter a display name.',
        );
      });
      return;
    }

    setState(() {
      _saving = true;
      _error = null;
      _statusMessage = null;
    });

    try {
      final interests = _parseList(_interestsController.text);
      final domains = _parseList(_domainsController.text);

      if (widget.isOnboarding) {
        await _profileRepository.createOrGetProfile(
          displayName: name,
          areasOfInterest: interests,
          preferredTechDomains: domains,
          experienceLevel: _experienceLevel,
        );
        if (!mounted) return;
        widget.onCompleted?.call();
        return;
      }

      await _profileRepository.updateProfile(
        displayName: name,
        areasOfInterest: interests,
        preferredTechDomains: domains,
        experienceLevel: _experienceLevel,
      );
      await _profileRepository.updatePreferences(
        technologyInterests: domains,
        notificationsEnabled: _notificationsEnabled,
        importantUpdatesEnabled: _importantUpdatesEnabled,
        ordinaryUpdatesEnabled: _ordinaryUpdatesEnabled,
        updateCadence: _cadence,
        guidanceStyle: _guidanceStyle,
        proactiveSuggestionsEnabled: _proactiveSuggestionsEnabled,
      );

      if (!mounted) return;
      setState(() {
        _statusMessage = 'Profile and preferences saved.';
      });
    } on ApiError catch (e) {
      if (mounted) {
        setState(() => _error = e);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _signOut({bool allDevices = false}) async {
    setState(() => _saving = true);
    if (allDevices) {
      await authState.signOutAllDevices();
    } else {
      await authState.signOutDevice();
    }
    if (mounted && !widget.isOnboarding) {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _linen,
      appBar: widget.isOnboarding
          ? null
          : AppBar(
              backgroundColor: _linen,
              foregroundColor: _forest,
              elevation: 0,
              title: const Text(
                'Profile & Preferences',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
              ),
            ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator(color: _forest))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (widget.isOnboarding) ...[
                      const Text(
                        'Welcome to SkillBridge',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: _forest,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Tell us a little about what you enjoy so we can suggest helpful tech trends, skills, and learning steps.',
                        style: TextStyle(fontSize: 13, color: _muted),
                      ),
                      const SizedBox(height: 20),
                    ],
                    if (_error != null) ...[
                      _banner(_error!.message, isError: true),
                      const SizedBox(height: 14),
                    ],
                    if (_statusMessage != null) ...[
                      _banner(_statusMessage!, isError: false),
                      const SizedBox(height: 14),
                    ],
                    _card(
                      children: [
                        TextField(
                          controller: _nameController,
                          decoration: _decoration('Display name'),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _interestsController,
                          decoration: _decoration(
                            'Topics you enjoy (e.g. apps, AI)',
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _domainsController,
                          decoration: _decoration(
                            'Preferred tech areas (comma-separated)',
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Experience level',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _forest,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: ExperienceLevel.values
                              .map(
                                (level) => ChoiceChip(
                                  label: Text(level.name),
                                  selected: _experienceLevel == level,
                                  selectedColor: const Color(0xFFDCE6D5),
                                  onSelected: (_) =>
                                      setState(() => _experienceLevel = level),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                    if (!widget.isOnboarding) ...[
                      const SizedBox(height: 14),
                      _card(
                        children: [
                          const Text(
                            'Suggestions & alert preferences',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: _forest,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Notifications enabled'),
                            value: _notificationsEnabled,
                            activeThumbColor: _forest,
                            onChanged: (v) =>
                                setState(() => _notificationsEnabled = v),
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Important updates'),
                            value: _importantUpdatesEnabled,
                            activeThumbColor: _forest,
                            onChanged: (v) =>
                                setState(() => _importantUpdatesEnabled = v),
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Ordinary digest updates'),
                            value: _ordinaryUpdatesEnabled,
                            activeThumbColor: _forest,
                            onChanged: (v) =>
                                setState(() => _ordinaryUpdatesEnabled = v),
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Proactive suggestions'),
                            value: _proactiveSuggestionsEnabled,
                            activeThumbColor: _forest,
                            onChanged: (v) => setState(
                              () => _proactiveSuggestionsEnabled = v,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Update cadence',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: _forest,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            children: UpdateCadencePreference.values
                                .map(
                                  (item) => ChoiceChip(
                                    label: Text(item.name),
                                    selected: _cadence == item,
                                    selectedColor: const Color(0xFFDCE6D5),
                                    onSelected: (_) =>
                                        setState(() => _cadence = item),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Guidance style',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: _forest,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            children: GuidanceStylePreference.values
                                .map(
                                  (item) => ChoiceChip(
                                    label: Text(item.name),
                                    selected: _guidanceStyle == item,
                                    selectedColor: const Color(0xFFDCE6D5),
                                    onSelected: (_) =>
                                        setState(() => _guidanceStyle = item),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _saving ? null : _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _forest,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: _saving
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              widget.isOnboarding
                                  ? 'Continue to SkillBridge'
                                  : 'Save changes',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: _saving ? null : () => _signOut(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _sage,
                        side: const BorderSide(color: _border),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: const Text('Sign out'),
                    ),
                    if (!widget.isOnboarding) ...[
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _saving
                            ? null
                            : () => _signOut(allDevices: true),
                        child: const Text(
                          'Sign out from all devices',
                          style: TextStyle(color: Color(0xFF7A2E25)),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
      ),
    );
  }

  Widget _card({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _banner(String message, {required bool isError}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isError ? const Color(0xFFFBEAE8) : const Color(0xFFEAF0E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        message,
        style: TextStyle(
          fontSize: 12.5,
          color: isError ? const Color(0xFF7A2E25) : _forest,
        ),
      ),
    );
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      labelText: label,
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
    );
  }
}
