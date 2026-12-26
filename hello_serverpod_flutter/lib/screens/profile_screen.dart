import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/goals_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/skills_repository.dart';

/// Onboarding and editable profile/preferences screen backed by
/// `client.profile`, `client.skill`, `client.learningGoal`, and `authState`.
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

class _StarterSkillOption {
  final String name;
  final String category;

  const _StarterSkillOption(this.name, this.category);
}

class _StarterGoalOption {
  final String title;
  final String category;
  final String description;

  const _StarterGoalOption({
    required this.title,
    required this.category,
    required this.description,
  });
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _forest = Color(0xFF244B3A);
  static const _sage = Color(0xFF42694F);
  static const _linen = Color(0xFFF4F1E8);
  static const _softSage = Color(0xFFDCE6D5);
  static const _warmPaper = Color(0xFFFAF9F5);
  static const _border = Color(0xFFE5E0D4);
  static const _muted = Color(0xFF77766C);
  static const _ink = Color(0xFF1F2A22);

  static const _presetDomains = <String>[
    'AI',
    'Software Development',
    'Cloud Computing',
    'Cybersecurity',
    'Data Science',
    'Robotics',
    'Emerging Tech',
    'Web & Mobile Apps',
  ];

  static const _starterSkills = <_StarterSkillOption>[
    _StarterSkillOption('Python', 'Software Development'),
    _StarterSkillOption('Flutter & Dart', 'Web & Mobile Apps'),
    _StarterSkillOption('SQL & Databases', 'Data Science'),
    _StarterSkillOption('APIs & Backend', 'Software Development'),
    _StarterSkillOption('Git & GitHub', 'Software Development'),
    _StarterSkillOption('Cloud Fundamentals', 'Cloud Computing'),
    _StarterSkillOption('Machine Learning Basics', 'AI'),
    _StarterSkillOption('Security Fundamentals', 'Cybersecurity'),
  ];

  late final ProfileRepository _profileRepository;
  late final SkillsRepository _skillsRepository;
  late final GoalsRepository _goalsRepository;

  final _nameController = TextEditingController();
  final _customInterestController = TextEditingController();
  final _customSkillController = TextEditingController();
  final _customGoalController = TextEditingController();

  final Set<String> _selectedDomains = <String>{};
  final Set<String> _customTopics = <String>{};
  final Set<String> _selectedStarterSkills = <String>{};
  final List<_StarterSkillOption> _customStarterSkills =
      <_StarterSkillOption>[];

  int? _selectedStarterGoalIndex;
  bool _useCustomGoal = false;

  ExperienceLevel _experienceLevel = ExperienceLevel.beginner;
  UpdateCadencePreference _cadence = UpdateCadencePreference.balancedDigest;
  GuidanceStylePreference _guidanceStyle =
      GuidanceStylePreference.conciseActionable;
  bool _notificationsEnabled = true;
  bool _importantUpdatesEnabled = true;
  bool _ordinaryUpdatesEnabled = true;
  bool _proactiveSuggestionsEnabled = true;

  int _onboardingStep = 0;
  bool _loading = true;
  bool _saving = false;
  ApiError? _error;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _profileRepository = ProfileRepository(client: client);
    _skillsRepository = SkillsRepository(client: client);
    _goalsRepository = GoalsRepository(client: client);
    _loadData();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _customInterestController.dispose();
    _customSkillController.dispose();
    _customGoalController.dispose();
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
        _selectedDomains
          ..clear()
          ..addAll(profile.preferredTechDomains);
        _customTopics
          ..clear()
          ..addAll(profile.areasOfInterest);
        _experienceLevel = profile.experienceLevel;

        final prefs = await _profileRepository.getPreferences();
        for (final item in prefs.technologyInterests) {
          if (item.trim().isNotEmpty) {
            _selectedDomains.add(item.trim());
          }
        }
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

  String _experienceLabel(ExperienceLevel level) => switch (level) {
    ExperienceLevel.beginner => 'Beginner',
    ExperienceLevel.intermediate => 'Intermediate',
    ExperienceLevel.advanced => 'Advanced',
    ExperienceLevel.specialist => 'Specialist',
  };

  String _cadenceLabel(UpdateCadencePreference value) => switch (value) {
    UpdateCadencePreference.importantOnly => 'Important updates only',
    UpdateCadencePreference.balancedDigest => 'Balanced digest',
    UpdateCadencePreference.allRelevant => 'All relevant updates',
  };

  String _guidanceLabel(GuidanceStylePreference value) => switch (value) {
    GuidanceStylePreference.conciseActionable => 'Short & practical',
    GuidanceStylePreference.exploratoryReasoning => 'Explore options together',
    GuidanceStylePreference.deepTechnical => 'Detailed & technical',
  };

  List<_StarterGoalOption> _starterGoalsForSelection() {
    final domains = _selectedDomains.toList();
    final primaryDomain = domains.isNotEmpty
        ? domains.first
        : 'Software Development';
    return [
      _StarterGoalOption(
        title: 'Understand core concepts in $primaryDomain',
        category: primaryDomain,
        description:
            'Build a solid practical foundation in $primaryDomain with step-by-step exercises.',
      ),
      const _StarterGoalOption(
        title: 'Build one small hands-on project to prove my skills',
        category: 'Software Development',
        description:
            'Choose a small real problem, build a working prototype, and document what I learned.',
      ),
      const _StarterGoalOption(
        title: 'Keep up with weekly tech shifts without feeling overwhelmed',
        category: 'Emerging Tech',
        description:
            'Read key technology updates and connect one useful idea per week to my learning plan.',
      ),
    ];
  }

  void _addCustomDomain() {
    final raw = _customInterestController.text.trim();
    if (raw.isEmpty) return;
    setState(() {
      _selectedDomains.add(raw);
      _customTopics.add(raw);
      _customInterestController.clear();
    });
  }

  void _addCustomSkill() {
    final raw = _customSkillController.text.trim();
    if (raw.isEmpty) return;
    final category = _selectedDomains.isNotEmpty
        ? _selectedDomains.first
        : 'Software Development';
    setState(() {
      if (!_starterSkills.any(
            (s) => s.name.toLowerCase() == raw.toLowerCase(),
          ) &&
          !_customStarterSkills.any(
            (s) => s.name.toLowerCase() == raw.toLowerCase(),
          )) {
        _customStarterSkills.add(_StarterSkillOption(raw, category));
      }
      _selectedStarterSkills.add(raw);
      _customSkillController.clear();
    });
  }

  bool _validateStepOne() {
    if (_nameController.text.trim().isEmpty) {
      setState(() {
        _error = const ApiError(
          kind: ApiErrorKind.validation,
          field: 'displayName',
          message: 'Please enter a display name so we know what to call you.',
        );
      });
      return false;
    }
    return true;
  }

  void _nextOnboardingStep() {
    if (_onboardingStep == 0 && !_validateStepOne()) return;
    setState(() {
      _error = null;
      if (_onboardingStep < 2) {
        _onboardingStep++;
      }
    });
  }

  void _previousOnboardingStep() {
    setState(() {
      _error = null;
      if (_onboardingStep > 0) {
        _onboardingStep--;
      }
    });
  }

  Future<void> _save({bool skipOptionalGoal = false}) async {
    if (!_validateStepOne()) {
      setState(() => _onboardingStep = 0);
      return;
    }

    final name = _nameController.text.trim();
    final domains = _selectedDomains.toList();
    final interests = <String>{
      ..._customTopics,
      ...domains,
    }.toList();

    setState(() {
      _saving = true;
      _error = null;
      _statusMessage = null;
    });

    try {
      if (widget.isOnboarding) {
        await _profileRepository.createOrGetProfile(
          displayName: name,
          areasOfInterest: interests,
          preferredTechDomains: domains,
          experienceLevel: _experienceLevel,
        );
        await _profileRepository.updatePreferences(
          technologyInterests: domains,
        );

        final allSkillOptions = [..._starterSkills, ..._customStarterSkills];
        for (final skillName in _selectedStarterSkills) {
          final option = allSkillOptions.firstWhere(
            (s) => s.name == skillName,
            orElse: () => _StarterSkillOption(
              skillName,
              domains.isNotEmpty ? domains.first : 'Software Development',
            ),
          );
          await _skillsRepository.addSkill(
            skillName: option.name,
            technologyCategory: option.category,
            proficiencyDescription:
                'Starter skill selected during onboarding (${_experienceLabel(_experienceLevel)} level).',
            verificationStatus: SkillVerificationStatus.selfReported,
          );
        }

        if (!skipOptionalGoal) {
          if (_useCustomGoal && _customGoalController.text.trim().isNotEmpty) {
            final goalTitle = _customGoalController.text.trim();
            final category = domains.isNotEmpty
                ? domains.first
                : 'Software Development';
            await _goalsRepository.createGoal(
              title: goalTitle,
              description:
                  'Personal starter learning goal added during onboarding.',
              category: category,
              status: GoalStatus.active,
            );
          } else if (_selectedStarterGoalIndex != null) {
            final suggestions = _starterGoalsForSelection();
            if (_selectedStarterGoalIndex! >= 0 &&
                _selectedStarterGoalIndex! < suggestions.length) {
              final chosen = suggestions[_selectedStarterGoalIndex!];
              await _goalsRepository.createGoal(
                title: chosen.title,
                description: chosen.description,
                category: chosen.category,
                status: GoalStatus.active,
              );
            }
          }
        }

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
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: widget.isOnboarding
                        ? _buildOnboardingBody()
                        : _buildEditProfileBody(),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildOnboardingBody() {
    final stepTitles = const [
      'Your profile & tech interests',
      'Skills you know or want to practice',
      'Pick a first learning goal',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: _forest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.eco, color: Color(0xFFE8E8D8)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step ${_onboardingStep + 1} of 3',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: _sage,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    stepTitles[_onboardingStep],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: _forest,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(3, (index) {
            final active = index <= _onboardingStep;
            return Expanded(
              child: Container(
                height: 6,
                margin: EdgeInsets.only(right: index < 2 ? 6 : 0),
                decoration: BoxDecoration(
                  color: active ? _forest : _border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 12),
        const Text(
          'Your answers shape your dashboard, learning plan, and tech explanations. Nothing is filled in automatically without you.',
          style: TextStyle(fontSize: 13, height: 1.4, color: _muted),
        ),
        const SizedBox(height: 16),
        if (_error != null) ...[
          _banner(_error!.message, isError: true),
          const SizedBox(height: 14),
        ],
        if (_onboardingStep == 0) _buildStepOneCard(),
        if (_onboardingStep == 1) _buildStepTwoSkillsCard(),
        if (_onboardingStep == 2) _buildStepThreeGoalCard(),
        const SizedBox(height: 18),
        if (_onboardingStep < 2)
          Row(
            children: [
              if (_onboardingStep > 0) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: _saving ? null : _previousOnboardingStep,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _forest,
                      side: const BorderSide(color: _border),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: _saving ? null : _nextOnboardingStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _forest,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  child: Text(
                    _onboardingStep == 1
                        ? (_selectedStarterSkills.isEmpty
                              ? 'Skip skills for now'
                              : 'Next (${_selectedStarterSkills.length} selected)')
                        : 'Next',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _saving ? null : _previousOnboardingStep,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _forest,
                        side: const BorderSide(color: _border),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _saving ? null : () => _save(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _forest,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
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
                          : const Text(
                              'Finish & open Dashboard',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: _saving ? null : () => _save(skipOptionalGoal: true),
                child: const Text(
                  'Skip starter goal and open Dashboard',
                  style: TextStyle(color: _sage, fontWeight: FontWeight.w600),
                ),
              ),
            ],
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
      ],
    );
  }

  Widget _buildStepOneCard() {
    final allDomainOptions = <String>{..._presetDomains, ..._selectedDomains};
    return _card(
      children: [
        TextField(
          controller: _nameController,
          textCapitalization: TextCapitalization.words,
          decoration: _decoration('What should we call you? *'),
        ),
        const SizedBox(height: 16),
        const Text(
          'Your current experience level',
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
                  label: Text(_experienceLabel(level)),
                  selected: _experienceLevel == level,
                  selectedColor: _softSage,
                  onSelected: (_) => setState(() => _experienceLevel = level),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 18),
        const Text(
          'Topics & technology areas you follow',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: _forest,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Tap the areas you want SkillBridge to highlight in updates and ideas.',
          style: TextStyle(fontSize: 12, color: _muted),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allDomainOptions
              .map(
                (domain) => FilterChip(
                  label: Text(domain),
                  selected: _selectedDomains.contains(domain),
                  selectedColor: _softSage,
                  checkmarkColor: _forest,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedDomains.add(domain);
                      } else {
                        _selectedDomains.remove(domain);
                      }
                    });
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _customInterestController,
                onSubmitted: (_) => _addCustomDomain(),
                decoration: _decoration('Add another topic (optional)'),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _addCustomDomain,
              style: ElevatedButton.styleFrom(
                backgroundColor: _softSage,
                foregroundColor: _forest,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Add',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepTwoSkillsCard() {
    final allSkills = [..._starterSkills, ..._customStarterSkills];
    return _card(
      children: [
        const Text(
          'Select skills you already know or want to build (optional)',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: _forest,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Only items you pick are saved to your Skills list. You can skip this or edit them anytime.',
          style: TextStyle(fontSize: 12, height: 1.4, color: _muted),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allSkills
              .map(
                (skill) => FilterChip(
                  label: Text(skill.name),
                  selected: _selectedStarterSkills.contains(skill.name),
                  selectedColor: _softSage,
                  checkmarkColor: _forest,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedStarterSkills.add(skill.name);
                      } else {
                        _selectedStarterSkills.remove(skill.name);
                      }
                    });
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _customSkillController,
                onSubmitted: (_) => _addCustomSkill(),
                decoration: _decoration('Add another skill (e.g. React)'),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _addCustomSkill,
              style: ElevatedButton.styleFrom(
                backgroundColor: _softSage,
                foregroundColor: _forest,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Add',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepThreeGoalCard() {
    final suggestions = _starterGoalsForSelection();
    return _card(
      children: [
        const Text(
          'Choose a starter goal to kick off your Dashboard (optional)',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: _forest,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'A clear goal unlocks step-by-step learning plans and personalized next steps.',
          style: TextStyle(fontSize: 12, height: 1.4, color: _muted),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < suggestions.length; i++) ...[
          InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              setState(() {
                _useCustomGoal = false;
                _selectedStarterGoalIndex = _selectedStarterGoalIndex == i
                    ? null
                    : i;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: !_useCustomGoal && _selectedStarterGoalIndex == i
                    ? _softSage
                    : _warmPaper,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: !_useCustomGoal && _selectedStarterGoalIndex == i
                      ? _forest
                      : _border,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    !_useCustomGoal && _selectedStarterGoalIndex == i
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    size: 18,
                    color: _forest,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          suggestions[i].title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: _ink,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          suggestions[i].description,
                          style: const TextStyle(
                            fontSize: 11.8,
                            color: _muted,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 4),
        TextField(
          controller: _customGoalController,
          onTap: () => setState(() {
            _useCustomGoal = true;
            _selectedStarterGoalIndex = null;
          }),
          onChanged: (_) => setState(() {
            _useCustomGoal = true;
            _selectedStarterGoalIndex = null;
          }),
          decoration: _decoration('Or write your own first learning goal'),
        ),
      ],
    );
  }

  Widget _buildEditProfileBody() {
    final allDomainOptions = <String>{..._presetDomains, ..._selectedDomains};
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
            const SizedBox(height: 16),
            const Text(
              'Tech areas you want to follow',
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
              children: allDomainOptions
                  .map(
                    (domain) => FilterChip(
                      label: Text(domain),
                      selected: _selectedDomains.contains(domain),
                      selectedColor: _softSage,
                      checkmarkColor: _forest,
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedDomains.add(domain);
                          } else {
                            _selectedDomains.remove(domain);
                          }
                        });
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _customInterestController,
                    onSubmitted: (_) => _addCustomDomain(),
                    decoration: _decoration('Add another topic'),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addCustomDomain,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _softSage,
                    foregroundColor: _forest,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Add',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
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
                      label: Text(_experienceLabel(level)),
                      selected: _experienceLevel == level,
                      selectedColor: _softSage,
                      onSelected: (_) =>
                          setState(() => _experienceLevel = level),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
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
              onChanged: (v) => setState(() => _notificationsEnabled = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Important updates'),
              value: _importantUpdatesEnabled,
              activeThumbColor: _forest,
              onChanged: (v) => setState(() => _importantUpdatesEnabled = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Ordinary digest updates'),
              value: _ordinaryUpdatesEnabled,
              activeThumbColor: _forest,
              onChanged: (v) => setState(() => _ordinaryUpdatesEnabled = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Proactive suggestions'),
              value: _proactiveSuggestionsEnabled,
              activeThumbColor: _forest,
              onChanged: (v) =>
                  setState(() => _proactiveSuggestionsEnabled = v),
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
              runSpacing: 8,
              children: UpdateCadencePreference.values
                  .map(
                    (item) => ChoiceChip(
                      label: Text(_cadenceLabel(item)),
                      selected: _cadence == item,
                      selectedColor: _softSage,
                      onSelected: (_) => setState(() => _cadence = item),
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
              runSpacing: 8,
              children: GuidanceStylePreference.values
                  .map(
                    (item) => ChoiceChip(
                      label: Text(_guidanceLabel(item)),
                      selected: _guidanceStyle == item,
                      selectedColor: _softSage,
                      onSelected: (_) => setState(() => _guidanceStyle = item),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _saving ? null : () => _save(),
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
              : const Text(
                  'Save changes',
                  style: TextStyle(fontWeight: FontWeight.w700),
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
        const SizedBox(height: 8),
        TextButton(
          onPressed: _saving ? null : () => _signOut(allDevices: true),
          child: const Text(
            'Sign out from all devices',
            style: TextStyle(color: Color(0xFF7A2E25)),
          ),
        ),
      ],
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
      fillColor: _warmPaper,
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
