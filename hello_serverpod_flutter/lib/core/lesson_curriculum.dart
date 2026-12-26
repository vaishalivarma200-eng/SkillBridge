import 'dart:convert';

import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import 'resource_resolver.dart';

/// Ordered stage of progressive practice inside a roadmap step.
enum PracticeStage {
  understand,
  tryIt,
  apply,
  buildSmall,
}

extension PracticeStageMeta on PracticeStage {
  String get label => switch (this) {
    PracticeStage.understand => 'Understand',
    PracticeStage.tryIt => 'Try',
    PracticeStage.apply => 'Apply',
    PracticeStage.buildSmall => 'Build something small',
  };

  String get shortLabel => switch (this) {
    PracticeStage.understand => 'UNDERSTAND',
    PracticeStage.tryIt => 'TRY',
    PracticeStage.apply => 'APPLY',
    PracticeStage.buildSmall => 'BUILD',
  };
}

/// One ordered concept taught inside a roadmap step lesson.
class LessonConcept {
  final String id;
  final String title;
  final String explanation;
  final List<String> keyPoints;
  final String exampleCode;
  final String exampleLanguage;
  final String exampleExplanation;
  final String realWorldUseCase;
  final String checkpointQuestion;
  final String checkpointAnswer;

  const LessonConcept({
    required this.id,
    required this.title,
    required this.explanation,
    required this.keyPoints,
    required this.exampleCode,
    required this.exampleLanguage,
    required this.exampleExplanation,
    required this.realWorldUseCase,
    required this.checkpointQuestion,
    required this.checkpointAnswer,
  });
}

/// One progressive hands-on exercise embedded inside a roadmap step.
/// Zero fake code execution or fabricated grading — learners verify manually.
class StepPracticeExercise {
  final String id;
  final PracticeStage stage;
  final String title;
  final String objective;
  final List<String> instructions;
  final String exampleInputOutput;
  final List<String> hints;
  final String expectedResult;
  final String manualCheck;
  final String reflectionQuestion;

  const StepPracticeExercise({
    required this.id,
    required this.stage,
    required this.title,
    required this.objective,
    required this.instructions,
    required this.exampleInputOutput,
    required this.hints,
    required this.expectedResult,
    required this.manualCheck,
    required this.reflectionQuestion,
  });
}

/// Complete Learning Step Experience payload for one [LearningRoadmapStep].
class StepLessonPlan {
  final String id;
  final String technology;
  final String whatIsIt;
  final String whyNeeded;
  final String afterThisStep;
  final String skillConnection;
  final List<String> prerequisites;
  final String beginnerTip;
  final List<LessonConcept> concepts;
  final List<ResolvedResource> resources;
  final List<StepPracticeExercise> exercises;
  final bool isCustomFallback;

  const StepLessonPlan({
    required this.id,
    required this.technology,
    required this.whatIsIt,
    required this.whyNeeded,
    required this.afterThisStep,
    required this.skillConnection,
    required this.prerequisites,
    required this.beginnerTip,
    required this.concepts,
    required this.resources,
    required this.exercises,
    this.isCustomFallback = false,
  });
}

/// Lightweight per-step study progress persisted inside existing Serverpod
/// [RoadmapStepHistory] notes (no database migration needed).
class StepStudyProgress {
  static const String markerPrefix = '[SB_STEP_PROGRESS] ';

  final Set<String> completedConcepts;
  final Set<String> openedResources;
  final Set<String> completedExercises;
  final Map<String, String> reflections;
  final String notes;

  const StepStudyProgress({
    this.completedConcepts = const {},
    this.openedResources = const {},
    this.completedExercises = const {},
    this.reflections = const {},
    this.notes = '',
  });

  StepStudyProgress copyWith({
    Set<String>? completedConcepts,
    Set<String>? openedResources,
    Set<String>? completedExercises,
    Map<String, String>? reflections,
    String? notes,
  }) {
    return StepStudyProgress(
      completedConcepts: completedConcepts ?? this.completedConcepts,
      openedResources: openedResources ?? this.openedResources,
      completedExercises: completedExercises ?? this.completedExercises,
      reflections: reflections ?? this.reflections,
      notes: notes ?? this.notes,
    );
  }

  /// Serializes safely inside the backend's historyNote length budget.
  String encode() {
    final trimmedNotes = notes.trim();
    final safeNotes = trimmedNotes.length > 350
        ? trimmedNotes.substring(0, 350)
        : trimmedNotes;
    final compactReflections = <String, String>{};
    for (final entry in reflections.entries) {
      final v = entry.value.trim();
      if (v.isEmpty) continue;
      compactReflections[entry.key] = v.length > 120 ? v.substring(0, 120) : v;
    }
    final payload = <String, dynamic>{
      'c': completedConcepts.toList()..sort(),
      'r': openedResources.toList()..sort(),
      'e': completedExercises.toList()..sort(),
      if (safeNotes.isNotEmpty) 'n': safeNotes,
      if (compactReflections.isNotEmpty) 'f': compactReflections,
    };
    return '$markerPrefix${jsonEncode(payload)}';
  }

  /// Restores the latest saved [StepStudyProgress] from step history rows.
  static StepStudyProgress decodeLatest(
    List<RoadmapStepHistory> history,
    int? stepId,
  ) {
    if (stepId == null) return const StepStudyProgress();
    final matching = history
        .where(
          (h) =>
              h.stepId == stepId && (h.note?.startsWith(markerPrefix) ?? false),
        )
        .toList();
    if (matching.isEmpty) return const StepStudyProgress();
    matching.sort((a, b) => b.changedAt.compareTo(a.changedAt));

    for (final entry in matching) {
      final raw = entry.note!.substring(markerPrefix.length);
      try {
        final map = jsonDecode(raw);
        if (map is! Map<String, dynamic>) continue;
        return StepStudyProgress(
          completedConcepts: (map['c'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toSet(),
          openedResources: (map['r'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toSet(),
          completedExercises: (map['e'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toSet(),
          notes: (map['n'] as String?) ?? '',
          reflections: (map['f'] as Map<String, dynamic>? ?? const {}).map(
            (k, v) => MapEntry(k, v.toString()),
          ),
        );
      } catch (_) {
        continue;
      }
    }
    return const StepStudyProgress();
  }
}

/// Curated curriculum resolver turning any [LearningRoadmapStep] into a deep,
/// honest, beginner-friendly [StepLessonPlan].
class LessonCurriculum {
  const LessonCurriculum._();

  static StepLessonPlan forStep({
    required LearningRoadmapStep step,
    required String roadmapTitle,
  }) {
    final titleLower = step.title.trim().toLowerCase();
    final skill = (step.relatedSkillName?.trim().isNotEmpty ?? false)
        ? step.relatedSkillName!.trim()
        : _inferTechnology(step.title, roadmapTitle);

    final matched = _matchCurated(titleLower, skill.toLowerCase());
    if (matched != null) {
      final resolved = ResourceResolver.resolve(
        technology: matched.technology,
        topic: step.title,
        roadmapTitle: roadmapTitle,
      );
      return StepLessonPlan(
        id: matched.id,
        technology: matched.technology,
        whatIsIt: matched.whatIsIt,
        whyNeeded: matched.whyNeeded,
        afterThisStep: matched.afterThisStep,
        skillConnection: matched.skillConnection,
        prerequisites: matched.prerequisites,
        beginnerTip: matched.beginnerTip,
        concepts: matched.concepts,
        resources: resolved,
        exercises: matched.exercises,
      );
    }

    // Honest structured blueprint for custom user-added or AI-drafted steps.
    final resolved = ResourceResolver.resolve(
      technology: skill,
      topic: step.title,
      roadmapTitle: roadmapTitle,
    );
    final objective = step.learningObjective.trim().isNotEmpty
        ? step.learningObjective.trim()
        : 'Understand the core ideas behind ${step.title} and apply them in one small example.';
    final rationale = (step.rationale?.trim().isNotEmpty ?? false)
        ? step.rationale!.trim()
        : 'This step builds practical familiarity with $skill inside "$roadmapTitle".';

    return StepLessonPlan(
      id: 'custom_${step.id ?? titleLower.hashCode}',
      technology: skill,
      whatIsIt: '${step.title} is a focused building block inside $skill.',
      whyNeeded: rationale,
      afterThisStep: objective,
      skillConnection:
          'Completing this step adds practical self-reported evidence to "$skill" in your Skills list.',
      prerequisites: [
        'Basic comfort reading code or technical notes related to $skill.',
        'A notebook, editor, or playground where you can test small examples yourself.',
      ],
      beginnerTip:
          'Start with the official documentation link in the Resources tab, then summarize each idea in one sentence of your own.',
      concepts: [
        LessonConcept(
          id: 'c_overview',
          title: 'Core idea behind ${step.title}',
          explanation:
              'Before memorizing syntax or settings, define what problem "${step.title}" solves. Read the description from your roadmap: ${step.description.trim()}',
          keyPoints: [
            'Write a one-sentence definition in plain language.',
            'Identify what input it takes and what result it produces.',
            'Note one term that still feels unclear so you can look it up.',
          ],
          exampleCode:
              'Topic: ${step.title}\nGoal:  $objective\n\nMy plain-English summary:\n- What problem it solves: ___\n- Where I would use it:   ___',
          exampleLanguage: 'notes',
          exampleExplanation:
              'Writing a 2-line mental model makes official docs far easier to read.',
          realWorldUseCase:
              'Developers use this habit whenever learning an unfamiliar library or concept inside "$roadmapTitle".',
          checkpointQuestion:
              'Could you explain what "${step.title}" is for to a friend without using jargon?',
          checkpointAnswer:
              'A strong answer names the problem it solves, when you reach for it, and one simple example.',
        ),
        LessonConcept(
          id: 'c_example',
          title: 'Study one real working example',
          explanation:
              'Open one official documentation page or tutorial from the Resources tab and trace a single small example line by line rather than skimming five articles.',
          keyPoints: [
            'Trace every input, change, and output in order.',
            'Change one small value to verify you predicted the output.',
            'Keep notes on errors you encounter — they teach faster than reading.',
          ],
          exampleCode:
              'Step 1: Copy one small official example for ${step.title}.\nStep 2: Run or trace it unchanged.\nStep 3: Modify one value and predict the result first.',
          exampleLanguage: 'checklist',
          exampleExplanation:
              'Small predict-then-verify loops expose misunderstandings right away.',
          realWorldUseCase:
              'Reading official examples carefully prevents outdated habits copied from random forums.',
          checkpointQuestion:
              'What changed when you modified one piece of the example?',
          checkpointAnswer:
              'If the result matched your prediction, you understand the rule. If not, check the official docs section for that behavior.',
        ),
      ],
      resources: resolved,
      exercises: [
        StepPracticeExercise(
          id: 'ex_understand',
          stage: PracticeStage.understand,
          title: 'Summarize the core rule in your own words',
          objective: 'Verify you can state what ${step.title} does clearly.',
          instructions: [
            'Read the first official documentation link in the Resources tab.',
            'Write 3 short bullets: what it is, when to use it, and one common mistake.',
          ],
          exampleInputOutput:
              'Output: 3 plain-English bullet points saved in your study notes.',
          hints: ['Avoid copying sentences verbatim from documentation.'],
          expectedResult: 'Clear notes you can review later in 30 seconds.',
          manualCheck:
              'Confirm each bullet makes sense without opening the docs again.',
          reflectionQuestion:
              'Which part of ${step.title} still feels fuzzy or needs another example?',
        ),
        StepPracticeExercise(
          id: 'ex_apply',
          stage: PracticeStage.apply,
          title: 'Create one small hands-on example',
          objective:
              'Apply ${step.title} directly in a minimal snippet or sketch.',
          instructions: [
            'Build or write the smallest possible example using ${step.title}.',
            'Test one normal case and one edge/empty case.',
            'Save a short description or link as your completion evidence.',
          ],
          exampleInputOutput:
              'Input: One normal case + one missing/invalid case.\nOutput: Expected, predictable behavior for both.',
          hints: ['Keep it under 20 lines or a single short diagram.'],
          expectedResult: 'A working mini-example you created yourself.',
          manualCheck:
              'Re-read your example and verify every line has a clear purpose.',
          reflectionQuestion:
              'How does this step prepare you for the next topic in "$roadmapTitle"?',
        ),
      ],
      isCustomFallback: true,
    );
  }

  static StepLessonPlan? _matchCurated(String titleLower, String skillLower) {
    if (titleLower.contains('dart fundamentals') ||
        (titleLower.contains('dart') && titleLower.contains('null'))) {
      return _dartFundamentals();
    }
    if (titleLower.contains('responsive flutter') ||
        (titleLower.contains('flutter') && titleLower.contains('layout'))) {
      return _flutterLayouts();
    }
    if (titleLower.contains('forms, state') ||
        (titleLower.contains('flutter') && titleLower.contains('state'))) {
      return _flutterFormsAndState();
    }
    if (titleLower.contains('python essentials')) {
      return _pythonEssentials();
    }
    if (titleLower.contains('json') && titleLower.contains('http')) {
      return _jsonAndHttp();
    }
    if (titleLower.contains('generative ai') ||
        titleLower.contains('llms behave')) {
      return _howLlmsBehave();
    }
    if (titleLower.contains('grounded prompt')) {
      return _groundedPrompts();
    }
    if (titleLower.contains('http apis') ||
        titleLower.contains('status codes')) {
      return _httpApis();
    }
    if (titleLower.contains('relational tables') ||
        titleLower.contains('core sql')) {
      return _relationalSql();
    }
    if (titleLower.contains('validation') && titleLower.contains('auth')) {
      return _validationAndAuth();
    }
    if (titleLower.contains('servers, ports') ||
        titleLower.contains('env vars')) {
      return _serversAndHttps();
    }
    if (titleLower.contains('docker basics')) {
      return _dockerBasics();
    }
    if (titleLower.contains('ci checks') || titleLower.contains('health')) {
      return _ciAndHealth();
    }
    if (titleLower.contains('secrets hygiene')) {
      return _secretsHygiene();
    }
    if (titleLower.contains('hashing') ||
        (titleLower.contains('authentication') && titleLower.contains('tls'))) {
      return _authAndTls();
    }
    if (titleLower.contains('security advisories')) {
      return _securityAdvisories();
    }
    if (titleLower.contains('missing data') ||
        titleLower.contains('thinking in tables')) {
      return _dataCleaning();
    }
    if (titleLower.contains('sql aggregations') ||
        titleLower.contains('grouping')) {
      return _sqlAggregations();
    }
    if (titleLower.contains('clear charts')) {
      return _chartsAndTakeaways();
    }
    if (titleLower.contains('sense-think-act')) {
      return _senseThinkAct();
    }
    if (titleLower.contains('robotics news')) {
      return _roboticsNews();
    }
    if (skillLower == 'dart') return _dartFundamentals();
    return null;
  }

  static String _inferTechnology(String stepTitle, String roadmapTitle) {
    final hay = '$stepTitle $roadmapTitle'.toLowerCase();
    for (final tech in [
      'Dart',
      'Flutter',
      'Python',
      'JavaScript',
      'TypeScript',
      'React',
      'PostgreSQL',
      'SQL',
      'Docker',
      'Cybersecurity',
      'Robotics',
      'Generative AI',
    ]) {
      if (hay.contains(tech.toLowerCase())) return tech;
    }
    return roadmapTitle.split(' ').take(2).join(' ');
  }

  // ───────────────────────────────────────────────────────────────────────────
  // 1. DART FUNDAMENTALS (Full 7-concept beginner sequence as requested)
  // ───────────────────────────────────────────────────────────────────────────
  static StepLessonPlan _dartFundamentals() => const StepLessonPlan(
    id: 'dart_fundamentals',
    technology: 'Dart',
    whatIsIt:
        'Dart is the strongly typed programming language that powers every Flutter screen, data model, button handler, and API call.',
    whyNeeded:
        'Understanding Dart first keeps Flutter code readable and stops confusing type and null errors before you ever build layouts.',
    afterThisStep:
        'You will be able to write small Dart programs using variables, conditions, loops, functions, collections, classes, and safe nullable types.',
    skillConnection:
        'Flutter widgets are simply Dart classes. Every list of items, user form, and server response you work with later relies directly on these 7 fundamentals.',
    prerequisites: [
      'No prior coding experience required.',
      'A place to try short snippets (dartpad.dev in a browser, or Dart installed locally).',
    ],
    beginnerTip:
        'Do not rush through all 7 concepts in one sitting. Read two concepts, type their examples yourself, and answer the quick checkpoint before moving on.',
    concepts: [
      LessonConcept(
        id: 'dart_1_intro',
        title: '1. Introduction to Dart',
        explanation:
            'Every Dart program begins inside a function named `main()`. Dart checks your data types before the app runs (sound type safety), so many typos are caught right away instead of crashing for users.',
        keyPoints: [
          'Execution always starts at `void main()`.',
          'Statements end with a semicolon (`;`).',
          'Use `print(...)` to inspect values while practicing.',
        ],
        exampleCode: "void main() {\n  print('Hello, SkillBridge!');\n}",
        exampleLanguage: 'dart',
        exampleExplanation:
            '`void` means `main` returns nothing. Running this prints one greeting line to the console.',
        realWorldUseCase:
            'Every Flutter app calls `void main() => runApp(const MyApp());` as its starting entry point.',
        checkpointQuestion:
            'What function does Dart look for first when running a program?',
        checkpointAnswer:
            '`main()` — typically written as `void main() { ... }`.',
      ),
      LessonConcept(
        id: 'dart_2_vars',
        title: '2. Variables and data types',
        explanation:
            'Variables store named pieces of information in memory. Dart gives each value a clear type (`String` for text, `int` for whole numbers, `double` for decimals, `bool` for true/false) and protects you from accidental empty values with null safety (`?`).',
        keyPoints: [
          'Use `final` when a value should be set once and never reassigned.',
          'Use `var` when Dart can clearly infer the type, or write the type explicitly.',
          'Add `?` (like `String?`) only when a value is genuinely allowed to be `null`.',
        ],
        exampleCode:
            "final String learner = 'Asha';\nint completedSteps = 2;\ndouble hoursStudied = 1.5;\nbool isBeginner = true;\nString? optionalNote; // null because it is allowed to be empty\n\nprint('\$learner finished \$completedSteps steps (note: \${optionalNote ?? 'none'})');",
        exampleLanguage: 'dart',
        exampleExplanation:
            'The `??` operator safely supplies `\'none\'` when `optionalNote` is `null`, preventing crashes.',
        realWorldUseCase:
            'User profiles have required fields like `displayName` (`String`) and optional fields like `bio` (`String?`).',
        checkpointQuestion:
            'What is the difference between `String` and `String?` in Dart?',
        checkpointAnswer:
            '`String` must always hold text and can never be `null`; `String?` may hold text OR `null`.',
      ),
      LessonConcept(
        id: 'dart_3_operators',
        title: '3. Operators and expressions',
        explanation:
            'Operators combine or compare values to produce a new result. You use arithmetic operators for math (`+`, `-`, `*`, `/`), comparisons for checks (`==`, `!=`, `<`, `>`), and logical operators (`&&`, `||`, `!`) to combine conditions.',
        keyPoints: [
          '`=` assigns a value; `==` checks equality.',
          '`&&` means AND (both must be true); `||` means OR (at least one true).',
          'Expressions evaluate to a value you can store or print.',
        ],
        exampleCode:
            "const int done = 3;\nconst int total = 4;\nfinal bool almostFinished = done >= 3 && done < total;\nfinal int remaining = total - done;\n\nprint('Remaining: \$remaining, almost done: \$almostFinished');",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Dart calculates `remaining` as `1` and `almostFinished` as `true` because both comparisons hold.',
        realWorldUseCase:
            'Checking whether a user completed required checklist items before enabling a "Complete Step" button.',
        checkpointQuestion:
            'What does `true && false` evaluate to? What about `true || false`?',
        checkpointAnswer:
            '`true && false` is `false`; `true || false` is `true`.',
      ),
      LessonConcept(
        id: 'dart_4_flow',
        title: '4. Conditions and loops',
        explanation:
            'Programs decide what to do next with `if / else if / else`, and repeat work cleanly across collections using `for` or `for-in` loops.',
        keyPoints: [
          'Keep `if` branches readable and cover the fallback `else` case.',
          'Prefer `for (final item in list)` when you do not need the index number.',
          'Watch loop boundaries so loops always terminate.',
        ],
        exampleCode:
            "final steps = ['Dart', 'Layouts', 'State'];\n\nfor (final step in steps) {\n  if (step == 'Dart') {\n    print('Start here: \$step');\n  } else {\n    print('Up next: \$step');\n  }\n}",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Loops through all 3 step titles and prints a special message only for the first matching item.',
        realWorldUseCase:
            'Rendering a syllabus list in Flutter while highlighting the active or completed roadmap step.',
        checkpointQuestion:
            'When should you use `for (final x in items)` instead of a numbered `for (int i = 0; ...)` loop?',
        checkpointAnswer:
            'Use `for-in` whenever you just need each item itself and do not need its index number `i`.',
      ),
      LessonConcept(
        id: 'dart_5_functions',
        title: '5. Functions',
        explanation:
            'A function packages a small, reusable job under a clear name. It accepts inputs (parameters) and optionally returns an output so you do not duplicate logic across files.',
        keyPoints: [
          'Name functions with clear verbs like `formatDuration` or `isValidUrl`.',
          'Named parameters inside `{}` make calls readable (widely used in Flutter).',
          'Keep each function focused on one job.',
        ],
        exampleCode:
            "String progressLabel({required int done, required int total}) {\n  if (total == 0) return 'No items yet';\n  return '\$done of \$total complete';\n}\n\nvoid main() {\n  print(progressLabel(done: 2, total: 7));\n}",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Using `{required int done, required int total}` makes the call self-documenting and guards against zero items.',
        realWorldUseCase:
            'Flutter constructors like `Text(...)` and `Padding(...)` rely heavily on named parameters.',
        checkpointQuestion:
            'Why are named parameters inside `{}` so common in Dart and Flutter?',
        checkpointAnswer:
            'They make call sites easy to read when a function or widget takes several arguments.',
      ),
      LessonConcept(
        id: 'dart_6_collections',
        title: '6. Lists and maps',
        explanation:
            "A `List` holds an ordered sequence of items (`['Dart', 'Flutter']`). A `Map` stores key-value pairs (`{'Dart': 'Beginner'}`) for fast lookups by name.",
        keyPoints: [
          'List indexes start at `0` (`items[0]` is the first item).',
          'Reading a missing key from a `Map` returns `null`, so its lookup type is nullable.',
          'Type collections explicitly: `List<String>`, `Map<String, int>`.',
        ],
        exampleCode:
            "final List<String> skills = ['Dart', 'Flutter'];\nskills.add('SQL');\n\nfinal Map<String, String> levels = {\n  'Dart': 'Beginner',\n  'Flutter': 'Exploring',\n};\n\nprint('First skill: \${skills[0]} (\${levels['Dart'] ?? 'Unset'})');",
        exampleLanguage: 'dart',
        exampleExplanation:
            '`skills[0]` reads `\'Dart\'`, and `levels[\'Dart\']` looks up its matching label safely.',
        realWorldUseCase:
            'JSON returned from backend APIs decodes directly into nested `Map<String, dynamic>` and `List<dynamic>` structures.',
        checkpointQuestion:
            'What does `levels[\'Python\']` return in the example above?',
        checkpointAnswer:
            '`null`, because `\'Python\'` is not a key in `levels`.',
      ),
      LessonConcept(
        id: 'dart_7_classes',
        title: '7. Classes and objects',
        explanation:
            'A `class` is a blueprint grouping related data (fields) and behavior (methods) into one clean type. An object is a real instance created from that blueprint.',
        keyPoints: [
          'Mark immutable fields `final` whenever possible.',
          'Use `required this.field` in constructors so objects start in a valid state.',
          'Add small helper methods like `markDone()` instead of mutating fields everywhere.',
        ],
        exampleCode:
            "class LearningTask {\n  final String title;\n  final bool done;\n  final DateTime? completedAt;\n\n  const LearningTask({\n    required this.title,\n    this.done = false,\n    this.completedAt,\n  });\n\n  LearningTask markDone() => LearningTask(\n        title: title,\n        done: true,\n        completedAt: DateTime.now().toUtc(),\n      );\n}\n\nvoid main() {\n  const t = LearningTask(title: 'Practice Dart classes');\n  final finished = t.markDone();\n  print('\${finished.title} — done: \${finished.done}');\n}",
        exampleLanguage: 'dart',
        exampleExplanation:
            '`markDone()` returns a fresh updated copy without mutating the original object, keeping UI state predictable.',
        realWorldUseCase:
            'SkillBridge models like `LearningRoadmap`, `UserSkill`, and `TechnologyUpdate` are all Dart classes.',
        checkpointQuestion:
            'What is the advantage of returning a new `LearningTask` from `markDone()` instead of modifying `this.done` directly?',
        checkpointAnswer:
            'Immutable copies prevent unexpected side effects and make Flutter UI updates easier to reason about.',
      ),
    ],
    resources: [], // Populated dynamically via ResourceResolver
    exercises: [
      StepPracticeExercise(
        id: 'dart_ex_1_understand',
        stage: PracticeStage.understand,
        title: 'Trace null safety in a short profile snippet',
        objective: 'Spot which variables can safely be empty and which cannot.',
        instructions: [
          'Copy the snippet below into DartPad or your notebook.',
          'Predict what prints when `bio` is `null` vs `\'Learning Flutter\'`.',
          'Check what error Dart gives if you remove the `?` from `String? bio`.',
        ],
        exampleInputOutput:
            'Input:  String? bio = null;\nOutput: Bio: Not added yet',
        hints: ['Use `bio ?? \'Not added yet\'` for a clean fallback.'],
        expectedResult:
            'You can explain why Dart refuses to assign `null` to a non-nullable `String`.',
        manualCheck:
            'Confirm your program prints the fallback cleanly without a runtime error.',
        reflectionQuestion:
            'How does catching `null` errors early help someone using a live mobile app?',
      ),
      StepPracticeExercise(
        id: 'dart_ex_2_try',
        stage: PracticeStage.tryIt,
        title: 'Write a reusable progressLabel function',
        objective: 'Practice named parameters, `if`, and string interpolation.',
        instructions: [
          'Write `String stepStatus(int done, int total)` handling `total == 0`, `done == 0`, `done == total`, and in-progress.',
          'Call it 4 times in `main()` to verify every branch.',
        ],
        exampleInputOutput:
            'stepStatus(0, 0) -> "No steps yet"\nstepStatus(2, 5) -> "2 of 5 completed"\nstepStatus(5, 5) -> "All steps done"',
        hints: ['Check `total == 0` first before checking `done == total`.'],
        expectedResult: 'Four accurate output lines printed in the console.',
        manualCheck:
            'Compare each printed line against the expected outputs above.',
        reflectionQuestion:
            'What would happen if you checked `done == total` before `total == 0`?',
      ),
      StepPracticeExercise(
        id: 'dart_ex_3_apply',
        stage: PracticeStage.apply,
        title: 'Filter a List of Maps with a loop',
        objective:
            'Combine `List`, `Map`, `for-in`, and `if` on realistic data.',
        instructions: [
          'Create a `List<Map<String, dynamic>>` with 4 study topics (`title`, `done`).',
          'Loop over the list and print ONLY the incomplete topics.',
          'Print the total count remaining at the end.',
        ],
        exampleInputOutput:
            'Remaining topics:\n- Layouts\n- State\nTotal remaining: 2',
        hints: [
          'Initialize `int remaining = 0;` before the loop and increment inside `if (topic[\'done\'] == false)`.',
        ],
        expectedResult:
            'Only unfinished topics print with an accurate total count.',
        manualCheck:
            'Flip one topic from `false` to `true` and confirm the count drops by 1.',
        reflectionQuestion:
            'Why does storing structured objects as classes often feel safer than raw Maps?',
      ),
      StepPracticeExercise(
        id: 'dart_ex_4_build',
        stage: PracticeStage.buildSmall,
        title: 'Build a LearningTask class with markDone()',
        objective:
            'Combine types, null safety, constructors, and methods into one clean mini-model.',
        instructions: [
          'Define a `LearningTask` class with `title`, `difficulty`, `done`, and nullable `completedAt`.',
          'Implement `markDone()` returning a new copy with `DateTime.now().toUtc()`.',
          'Create a `List<LearningTask>` of 3 tasks, mark 1 done, and print a summary of all 3.',
        ],
        exampleInputOutput:
            '[x] Learn variables (Beginner)\n[ ] Practice loops (Beginner)\n[ ] Build task model (Beginner)',
        hints: [
          'Use `final status = t.done ? \'[x]\' : \'[ ]\';` to format each line cleanly.',
        ],
        expectedResult:
            'Clean formatted checklist output showing 1 completed and 2 pending tasks.',
        manualCheck:
            'Verify the original task object stays `done == false` after `markDone()` returns the copy.',
        reflectionQuestion:
            'If you turned this into a Flutter screen next, which fields would appear on each row?',
      ),
    ],
  );

  static StepLessonPlan _flutterLayouts() => const StepLessonPlan(
    id: 'flutter_layouts',
    technology: 'Flutter',
    whatIsIt:
        'Flutter layouts arrange widgets like text, buttons, images, and lists cleanly across phones, tablets, and desktop browsers.',
    whyNeeded:
        'Unconstrained text or fixed widths cause yellow-and-black overflow stripes on narrow phones and awkward stretched lines on wide monitors.',
    afterThisStep:
        'You will comfortably combine Row, Column, Expanded, Flexible, Wrap, and ConstrainedBox without overflows.',
    skillConnection:
        'Every visible screen in Flutter is built by composing these exact layout widgets.',
    prerequisites: [
      'Dart fundamentals (classes, named parameters, lists).',
    ],
    beginnerTip:
        'Remember Flutter’s golden layout rule: "Constraints go down, sizes go up, parent sets position."',
    concepts: [
      LessonConcept(
        id: 'fl_1_tree',
        title: '1. Everything is a widget tree',
        explanation:
            'A Flutter screen is a nested tree of small Dart widgets. Layout widgets (like `Padding`, `Column`, `Row`) control space, while display widgets (`Text`, `Icon`) draw content.',
        keyPoints: [
          'Keep `build()` readable by extracting repeated sections into small widgets.',
          'Use `const` on widgets that never change.',
        ],
        exampleCode:
            "const Padding(\n  padding: EdgeInsets.all(16),\n  child: Column(\n    crossAxisAlignment: CrossAxisAlignment.start,\n    children: [\n      Text('Dart Fundamentals'),\n      SizedBox(height: 6),\n      Text('7 ordered concepts'),\n    ],\n  ),\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            '`Padding` adds outer breathing room; `Column` stacks the two text lines vertically aligned to the left.',
        realWorldUseCase:
            'Structuring article headers, lesson cards, and settings rows consistently.',
        checkpointQuestion:
            'Which property aligns children of a `Column` to the left edge?',
        checkpointAnswer: '`crossAxisAlignment: CrossAxisAlignment.start`.',
      ),
      LessonConcept(
        id: 'fl_2_expanded',
        title: '2. Row, Expanded, and Flexible',
        explanation:
            'Inside a `Row`, long `Text` widgets overflow unless wrapped in `Expanded` or `Flexible`, which tell the text to wrap within the remaining width.',
        keyPoints: [
          '`Expanded` takes all leftover space along the main axis.',
          '`Flexible` allows a child to shrink without forcing it to stretch.',
          'Add `maxLines` and `overflow: TextOverflow.ellipsis` where truncation fits.',
        ],
        exampleCode:
            "Row(\n  children: const [\n    Icon(Icons.menu_book_outlined),\n    SizedBox(width: 10),\n    Expanded(\n      child: Text(\n        'A very long lesson title wraps cleanly on 320px phones',\n      ),\n    ),\n  ],\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Because `Text` sits inside `Expanded`, it wraps onto multiple lines instead of overflowing off the right edge.',
        realWorldUseCase:
            'Every list row pairing an icon or avatar with a user-entered title.',
        checkpointQuestion:
            'Why does a `Text` inside a plain `Row` sometimes cause a RenderFlex overflow?',
        checkpointAnswer:
            'Because `Row` gives children unbounded width along the horizontal axis unless constrained with `Expanded` or `Flexible`.',
      ),
      LessonConcept(
        id: 'fl_3_wrap',
        title: '3. Wrap for tags & chips',
        explanation:
            'When showing variable-length tags or buttons side by side, `Wrap` automatically moves extra items onto the next line instead of overflowing.',
        keyPoints: [
          'Use `spacing` for horizontal gaps and `runSpacing` for vertical gaps between rows.',
          'Prefer `Wrap` over `Row` whenever item count or text length varies.',
        ],
        exampleCode:
            "Wrap(\n  spacing: 8,\n  runSpacing: 6,\n  children: const [\n    Chip(label: Text('Dart')),\n    Chip(label: Text('Flutter')),\n    Chip(label: Text('Null Safety')),\n  ],\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            'On narrow screens, the third chip flows gracefully onto a second row.',
        realWorldUseCase:
            'Filter chips, skill tags, and action buttons on responsive cards.',
        checkpointQuestion:
            'Which widget replaces `Row` when a list of chips might not fit on one line?',
        checkpointAnswer: '`Wrap`.',
      ),
      LessonConcept(
        id: 'fl_4_readable_width',
        title: '4. Comfortable reading width on desktop & web',
        explanation:
            'Full-width paragraphs on a 1440px laptop monitor are hard to read. Wrap main content in `Center` + `ConstrainedBox(maxWidth: 820)` so it feels balanced on every screen.',
        keyPoints: [
          'Reading columns usually feel best around 600–880px wide.',
          'Use `MediaQuery.sizeOf(context).width` when switching between 1- and 2-column layouts.',
        ],
        exampleCode:
            "Center(\n  child: ConstrainedBox(\n    constraints: const BoxConstraints(maxWidth: 760),\n    child: content,\n  ),\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Content shrinks to fit phones and centers gracefully at a comfortable measure on wide browsers.',
        realWorldUseCase:
            'Editorial feeds, documentation pages, and forms that work on both phone and desktop.',
        checkpointQuestion:
            'What happens when you put a 760px `maxWidth` `ConstrainedBox` on a 360px phone screen?',
        checkpointAnswer:
            'It respects the phone’s tighter constraint and renders cleanly at 360px.',
      ),
      LessonConcept(
        id: 'fl_5_scroll',
        title: '5. Scrollable lists & safe areas',
        explanation:
            'Always wrap long content in `ListView` or `SingleChildScrollView` and respect device notches/navigation bars with `SafeArea`.',
        keyPoints: [
          'Use `ListView.separated` for clean dividers between repeated rows.',
          'Never nest an unconstrained `ListView` inside a `Column` without `Expanded`.',
        ],
        exampleCode:
            "SafeArea(\n  child: ListView.separated(\n    itemCount: topics.length,\n    separatorBuilder: (_, __) => const Divider(height: 1),\n    itemBuilder: (_, i) => ListTile(title: Text(topics[i])),\n  ),\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Builds only visible rows efficiently while keeping clear hairline dividers.',
        realWorldUseCase:
            'Syllabus lists, article feeds, and notifications inboxes.',
        checkpointQuestion:
            'Why should you prefer `ListView.separated` or `ListView.builder` for long feeds?',
        checkpointAnswer:
            'They build rows lazily as the user scrolls, keeping scrolling smooth and memory usage low.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'fl_ex_1',
        stage: PracticeStage.understand,
        title: 'Identify why a Row overflows',
        objective: 'Predict overflow before running the app.',
        instructions: [
          'Look at a `Row` containing an `Icon`, a 60-character `Text`, and a `Chip`.',
          'Note which widget needs `Expanded` so the row fits 320px.',
        ],
        exampleInputOutput: 'Fix: Wrap the long `Text` in `Expanded`.',
        hints: [
          'Icons and short chips have small natural widths; prose text does not.',
        ],
        expectedResult:
            'Clear understanding of why unbounded `Text` triggers overflows.',
        manualCheck: 'Check that the chip stays visible on the right edge.',
        reflectionQuestion:
            'Where would `Wrap` be better than `Row` + `Expanded`?',
      ),
      StepPracticeExercise(
        id: 'fl_ex_2',
        stage: PracticeStage.buildSmall,
        title: 'Build a responsive topic header at 320px and 900px',
        objective: 'Combine `Expanded`, `Wrap`, and `ConstrainedBox` cleanly.',
        instructions: [
          'Create a header with a long title, 3 tags inside `Wrap`, and a trailing action button.',
          'Resize your browser window or emulator from 320px to 900px.',
        ],
        exampleInputOutput: 'Zero overflow warnings at both widths.',
        hints: [
          'Use `ConstrainedBox(maxWidth: 760)` so desktop stays readable.',
        ],
        expectedResult:
            'A clean header usable on both compact phones and wide screens.',
        manualCheck:
            'Confirm zero yellow/black overflow bars appear in debug mode.',
        reflectionQuestion:
            'Did any spacing feel cramped at 320px or overly sparse at 900px?',
      ),
    ],
  );

  static StepLessonPlan _flutterFormsAndState() => const StepLessonPlan(
    id: 'flutter_forms_state',
    technology: 'Flutter',
    whatIsIt:
        'Forms and state let Flutter screens respond to taps, validate user input, and honestly show loading, empty, or error states.',
    whyNeeded:
        'Static mock screens look finished, but real apps must remember choices, catch blank fields, and guide users when nothing is saved yet.',
    afterThisStep:
        'You will wire `TextEditingController`, `setState`, validation messages, and helpful empty states safely.',
    skillConnection:
        'Turns visual layouts into interactive tools ready to connect to a backend like Serverpod.',
    prerequisites: [
      'Dart fundamentals and responsive Flutter layouts.',
    ],
    beginnerTip:
        'Always dispose every `TextEditingController` inside `dispose()` to avoid leaking memory.',
    concepts: [
      LessonConcept(
        id: 'fs_1_stateful',
        title: '1. Stateless vs Stateful widgets',
        explanation:
            'Use `StatelessWidget` when content depends only on constructor inputs. Switch to `StatefulWidget` when user interaction changes what appears on screen.',
        keyPoints: [
          'Call `setState(() { ... })` whenever changing state fields so Flutter redraws.',
          'Keep heavy async calls out of `build()`.',
        ],
        exampleCode:
            "int count = 0;\nElevatedButton(\n  onPressed: () => setState(() => count++),\n  child: Text('Completed: \$count'),\n)",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Calling `setState` schedules a clean rebuild showing the updated `count`.',
        realWorldUseCase:
            'Toggling checkboxes, filter tabs, and expanding lesson hints.',
        checkpointQuestion:
            'What happens if you change `count++` without calling `setState()`?',
        checkpointAnswer:
            'The variable changes in memory, but Flutter does not know to repaint the widget on screen.',
      ),
      LessonConcept(
        id: 'fs_2_controllers',
        title: '2. Reading text safely with TextEditingController',
        explanation:
            'A `TextEditingController` reads and clears text input. Always trim whitespace before validating and dispose the controller when the screen closes.',
        keyPoints: [
          'Call `.text.trim()` before checking `.isEmpty`.',
          'Dispose controllers in `dispose()`.',
        ],
        exampleCode:
            "final _note = TextEditingController();\n\n@override\nvoid dispose() {\n  _note.dispose();\n  super.dispose();\n}\n\nString? validate() {\n  if (_note.text.trim().isEmpty) return 'Please add a short note.';\n  return null;\n}",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Rejects blank or whitespace-only submissions before making any API call.',
        realWorldUseCase:
            'Login forms, reflection notes, and roadmap step editors.',
        checkpointQuestion:
            'Why should you call `.trim()` before checking `.isEmpty`?',
        checkpointAnswer:
            'So inputs containing only spaces are caught as empty.',
      ),
      LessonConcept(
        id: 'fs_3_states',
        title: '3. Designing all 4 screen states',
        explanation:
            'Every real screen should handle four states clearly: loading, error (with Retry), empty (explaining what to do next), and populated data.',
        keyPoints: [
          'Never leave an empty screen blank with no explanation.',
          'Show a friendly retry action on network failures.',
        ],
        exampleCode:
            "if (loading) return const Center(child: CircularProgressIndicator());\nif (error != null) return ErrorView(message: error!, onRetry: load);\nif (items.isEmpty) return EmptyState(title: 'No notes yet', actionLabel: 'Add note', onAction: add);\nreturn ListView(...);",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Checking each state in order guarantees users always know what is happening.',
        realWorldUseCase:
            'Reliable screens across flaky mobile networks and brand-new user accounts.',
        checkpointQuestion:
            'What three things make a beginner-friendly empty state useful?',
        checkpointAnswer:
            'What the section is for, why it is empty right now, and one clear next action.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'fs_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Build a validated mini-checklist screen',
        objective:
            'Practice `setState`, input validation, and an honest empty state.',
        instructions: [
          'Add a text field, an Add button, and a list of items with delete buttons.',
          'Block empty submissions with a visible error message.',
          'Show a helpful prompt when the list has zero items.',
        ],
        exampleInputOutput:
            'Submitting "   " shows "Write a task first." Deleting all items shows the empty state prompt.',
        hints: [
          'Store `String? _validationError;` and clear it once valid input is entered.',
        ],
        expectedResult:
            'A working interactive list covering empty, error, and populated states.',
        manualCheck:
            'Confirm deleting the last item brings back the empty prompt cleanly.',
        reflectionQuestion:
            'How would you prevent double-taps when saving to a real server?',
      ),
    ],
  );

  static StepLessonPlan _pythonEssentials() => const StepLessonPlan(
    id: 'python_essentials',
    technology: 'Python',
    whatIsIt:
        'Python is a readable, beginner-friendly language widely used for automation, data analysis, backend APIs, and AI applications.',
    whyNeeded:
        'Almost every modern AI SDK, data notebook, and LLM workflow expects comfort reading and writing short Python scripts.',
    afterThisStep:
        'You will write clean Python scripts using variables, lists, dictionaries, loops, and functions.',
    skillConnection:
        'Forms the coding foundation for JSON APIs, data analysis, and AI prompt pipelines.',
    prerequisites: [
      'No prior coding required.',
      'Python 3 installed locally or a browser notebook.',
    ],
    beginnerTip:
        'Indentation matters in Python — stick consistently to 4 spaces inside blocks.',
    concepts: [
      LessonConcept(
        id: 'py_1_vars',
        title: '1. Variables and basic types',
        explanation:
            'Python assigns variables with `=` without needing explicit type keywords (`str`, `int`, `float`, `bool`). f-strings (`f"..."`) make readable formatted output.',
        keyPoints: [
          'Use clear snake_case names like `goal_count`.',
          'Use `f"Hello {name}"` to format strings cleanly.',
        ],
        exampleCode:
            "name = 'Asha'\nsteps_done = 2\nis_beginner = True\nprint(f'{name} finished {steps_done} steps.')",
        exampleLanguage: 'python',
        exampleExplanation:
            'Prints a clear formatted line combining text and numbers.',
        realWorldUseCase: 'Formatting reports, logs, and prompt templates.',
        checkpointQuestion:
            'How do you embed a variable directly inside a Python string?',
        checkpointAnswer:
            'Prefix the string with `f` and wrap the variable in `{}` (an f-string).',
      ),
      LessonConcept(
        id: 'py_2_collections',
        title: '2. Lists and dictionaries',
        explanation:
            'Lists (`[...]`) store ordered items. Dictionaries (`{...}`) store labeled key-value pairs — very similar to JSON objects.',
        keyPoints: [
          'Use `.get("key", default)` on dictionaries to avoid `KeyError` crashes.',
          'Loop over lists with `for item in items:`.',
        ],
        exampleCode:
            "goals = [\n    {'title': 'Learn Python', 'done': True},\n    {'title': 'Parse JSON', 'done': False},\n]\nfor g in goals:\n    status = g.get('done', False)\n    print(f\"{g['title']}: {status}\")",
        exampleLanguage: 'python',
        exampleExplanation: 'Safely reads each goal title and completion flag.',
        realWorldUseCase:
            'Processing structured records returned by APIs or CSV files.',
        checkpointQuestion:
            'Why is `d.get("date", "Unknown")` safer than `d["date"]`?',
        checkpointAnswer:
            '`d["date"]` crashes with `KeyError` if the key is missing; `.get()` returns the fallback safely.',
      ),
      LessonConcept(
        id: 'py_3_functions',
        title: '3. Functions and clean returns',
        explanation:
            'Define reusable logic with `def name(args):` and pass outputs back using `return`.',
        keyPoints: [
          'Prefer returning values over printing inside helper functions.',
          'Keep functions short and single-purpose.',
        ],
        exampleCode:
            "def count_remaining(goals):\n    return sum(1 for g in goals if not g.get('done', False))\n\nprint(count_remaining([{'done': True}, {'done': False}]))",
        exampleLanguage: 'python',
        exampleExplanation:
            'Returns `1` cleanly so callers can print, log, or test it.',
        realWorldUseCase:
            'Testable data-cleaning and prompt-building utilities.',
        checkpointQuestion:
            'Why is returning a value usually better than calling `print()` inside a helper?',
        checkpointAnswer:
            'Returned values can be reused by other functions, saved to files, or checked in tests.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'py_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Write a 15-line goal tracker script',
        objective:
            'Combine lists, dictionaries, loops, `.get()`, and one function.',
        instructions: [
          'Create a list of 3 goal dicts (omit the `due` key on one goal).',
          'Write a function returning a formatted line for each goal using `.get("due", "No date")`.',
          'Print only the incomplete goals.',
        ],
        exampleInputOutput: 'Pending: Parse JSON (No date)',
        hints: ['Test with an empty list `[]` too.'],
        expectedResult: 'Clean formatted output with zero KeyError crashes.',
        manualCheck:
            'Remove a key from another goal and verify the script still succeeds.',
        reflectionQuestion:
            'How does `.get()` mirror safe null handling in Dart?',
      ),
    ],
  );

  static StepLessonPlan _jsonAndHttp() => const StepLessonPlan(
    id: 'json_and_http',
    technology: 'Python',
    whatIsIt:
        'JSON is a lightweight text format for structured data, and HTTP is how clients and servers exchange that data over the web.',
    whyNeeded:
        'Every weather service, news feed, and AI API speaks JSON over HTTP.',
    afterThisStep:
        'You will parse JSON safely, handle missing optional fields, and interpret common HTTP status codes.',
    skillConnection:
        'Connects your Python scripts directly to live external APIs and AI models.',
    prerequisites: ['Python variables, dictionaries, lists, and functions.'],
    beginnerTip:
        'Always check HTTP status codes and catch JSON decode errors explicitly.',
    concepts: [
      LessonConcept(
        id: 'jh_1_json',
        title: '1. Reading JSON safely in Python',
        explanation:
            'Python’s built-in `json` module converts JSON text into dicts/lists (`json.loads`) and back (`json.dumps`).',
        keyPoints: [
          'Use `try / except json.JSONDecodeError` for untrusted input.',
          'Use `.get()` for optional fields.',
        ],
        exampleCode:
            "import json\n\nraw = '{\"title\": \"Dart 3\", \"source\": \"dart.dev\"}'\ndata = json.loads(raw)\nprint(data.get('title'), '-', data.get('publishedAt', 'Date not listed'))",
        exampleLanguage: 'python',
        exampleExplanation:
            'Prints `Dart 3 - Date not listed` instead of crashing.',
        realWorldUseCase:
            'Reading RSS-normalized API payloads or LLM structured JSON responses.',
        checkpointQuestion:
            'Which exception is raised when invalid JSON text is passed to `json.loads`?',
        checkpointAnswer:
            '`json.JSONDecodeError` (a subclass of `ValueError`).',
      ),
      LessonConcept(
        id: 'jh_2_http',
        title: '2. Common HTTP status codes',
        explanation:
            'Every HTTP response returns a 3-digit status code summarizing what happened: 2xx success, 4xx caller error, 5xx server error.',
        keyPoints: [
          '200 = OK, 201 = Created.',
          '400 = Bad Request, 401 = Sign-in required, 404 = Not found, 429 = Too many requests.',
          '500 / 503 = Server error or temporary outage.',
        ],
        exampleCode:
            "GET /api/updates -> 200 OK (list of JSON items)\nGET /api/private -> 401 Unauthorized (missing session)\nGET /api/missing -> 404 Not Found",
        exampleLanguage: 'http',
        exampleExplanation:
            'Status codes tell your code whether to parse the body, ask the user to sign in, or show a retry button.',
        realWorldUseCase:
            'Debugging failed frontend requests inside browser DevTools → Network.',
        checkpointQuestion: 'What does HTTP status 401 mean vs 404?',
        checkpointAnswer:
            '401 means authentication is required; 404 means the requested resource does not exist.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'jh_ex_1',
        stage: PracticeStage.apply,
        title: 'Parse a JSON file with missing optional fields',
        objective: 'Handle missing dates and bad JSON gracefully.',
        instructions: [
          'Save 3 sample articles in a local `.json` file with one missing `publishedAt`.',
          'Load it in Python and print title, source, and date fallback.',
        ],
        exampleInputOutput: 'Article 2 · Official Docs · Date not listed',
        hints: [
          'Wrap `json.load(f)` inside `try ... except json.JSONDecodeError`.',
        ],
        expectedResult: 'Clean summary printed even when fields are missing.',
        manualCheck:
            'Temporarily break a comma in the JSON and verify your friendly error message runs.',
        reflectionQuestion:
            'Why should missing publication dates never be replaced with "today"?',
      ),
    ],
  );

  static StepLessonPlan _howLlmsBehave() => const StepLessonPlan(
    id: 'how_llms_behave',
    technology: 'Generative AI',
    whatIsIt:
        'Large Language Models (LLMs) predict likely next tokens based on patterns learned during training plus the prompt context you provide.',
    whyNeeded:
        'Knowing how LLMs actually work prevents treating confident-sounding guesses as verified facts.',
    afterThisStep:
        'You will explain tokens, context windows, and why models hallucinate in plain language.',
    skillConnection:
        'Prepares you to build honest, grounded AI workflows in the next step.',
    prerequisites: ['Basic familiarity with using any chat or text tool.'],
    beginnerTip:
        'Fluency is not accuracy — always inspect claims against the original source.',
    concepts: [
      LessonConcept(
        id: 'llm_1_tokens',
        title: '1. Tokens and context windows',
        explanation:
            'Models do not read whole words or paragraphs directly; they split text into chunks called tokens. The context window is the maximum total tokens (prompt + reply) the model can consider at once.',
        keyPoints: [
          'Very long documents may get cut off or lose middle details.',
          'Shorter, structured input usually produces sharper answers.',
        ],
        exampleCode:
            "Text:   \"SkillBridge learns step by step\"\nTokens: [\"Skill\", \"Bridge\", \" learns\", \" step\", \" by\", \" step\"] (illustrative)",
        exampleLanguage: 'text',
        exampleExplanation:
            'Models operate on small sub-word pieces rather than human concepts.',
        realWorldUseCase:
            'Estimating API cost and deciding what excerpt to pass into a summarization call.',
        checkpointQuestion: 'What is a context window?',
        checkpointAnswer:
            'The maximum amount of text (in tokens) a model can read and generate in a single turn.',
      ),
      LessonConcept(
        id: 'llm_2_hallucinations',
        title: '2. Why models invent plausible-sounding details',
        explanation:
            'Because LLMs optimize for plausible continuation rather than looking up a database of truth, they can invent URLs, dates, or quotes when asked about things outside the supplied text.',
        keyPoints: [
          'Never trust AI-invented URLs, dates, or statistics without verifying.',
          'Explicitly instruct models to say "Unknown from provided source."',
        ],
        exampleCode:
            "Bad prompt:  \"When is the hackathon deadline?\"\nGood prompt: \"Using ONLY the text below, list the deadline. If missing, write Unknown.\"",
        exampleLanguage: 'text',
        exampleExplanation:
            'Constraining the model to provided evidence sharply reduces invented answers.',
        realWorldUseCase:
            'Separating verified facts from assumptions in SkillBridge Tech Updates.',
        checkpointQuestion:
            'Why can an LLM sound confident while being factually wrong?',
        checkpointAnswer:
            'It generates statistically plausible phrasing rather than verifying facts against a primary source.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'llm_ex_1',
        stage: PracticeStage.understand,
        title: 'Write a 4-line guide to LLM limits',
        objective:
            'Explain tokens, context windows, and hallucinations clearly.',
        instructions: [
          'In 4 plain sentences, explain tokens, context window, hallucinations, and one safeguard.',
        ],
        exampleInputOutput:
            '4 readable sentences without unexplained buzzwords.',
        hints: [
          'Imagine explaining this to a teammate who has never read an ML paper.',
        ],
        expectedResult:
            'Clear mental model you can apply when evaluating AI tools.',
        manualCheck:
            'Check that your safeguard mentions checking an original source.',
        reflectionQuestion:
            'Where in your daily work should you avoid trusting AI output unchecked?',
      ),
    ],
  );

  static StepLessonPlan _groundedPrompts() => const StepLessonPlan(
    id: 'grounded_prompts',
    technology: 'Generative AI',
    whatIsIt:
        'A grounded prompt supplies source text and instructs the model to distinguish verified source facts from unknowns and suggestions.',
    whyNeeded:
        'Reliable AI apps label provenance honestly instead of blending guesses with facts.',
    afterThisStep:
        'You will design prompts that output structured takeaways, source citations, and explicit unknowns.',
    skillConnection:
        'Completes the Python & Generative AI Foundations path with a practical engineering habit.',
    prerequisites: ['Basic understanding of LLM tokens and hallucinations.'],
    beginnerTip: 'Ask for explicit sections: Facts, Why it matters, Unknowns.',
    concepts: [
      LessonConcept(
        id: 'gp_1_structure',
        title: '1. Separate facts from unknowns',
        explanation:
            'A strong prompt defines the exact task, supplies the source excerpt, and tells the model what to output when information is missing.',
        keyPoints: [
          'Never invent missing dates, prices, or links.',
          'Keep source quotes short and checkable.',
        ],
        exampleCode:
            "Task: Summarize this article for a beginner.\nRules:\n- Use ONLY facts present in the excerpt.\n- Separate: (1) What happened, (2) Why it matters, (3) Unknowns.\n- If a detail is missing, write \"Not stated in source\".",
        exampleLanguage: 'text',
        exampleExplanation:
            'Clear boundaries keep outputs honest and easy to audit.',
        realWorldUseCase:
            'Summarizing official engineering blog posts and security advisories.',
        checkpointQuestion:
            'Why include an explicit "Unknowns" section in a prompt?',
        checkpointAnswer:
            'It gives the model a safe, honest place to put missing info instead of guessing.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'gp_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Fact-check one summary against a real Tech Update',
        objective:
            'Practice verifying every statement against its original source.',
        instructions: [
          'Open one real article from Discover.',
          'List 3 facts explicitly stated in the article and 1 question it does NOT answer.',
        ],
        exampleInputOutput: '3 grounded bullets + 1 explicit unknown.',
        hints: [
          'If you cannot point to the sentence backing a claim, move it to Unknowns.',
        ],
        expectedResult: 'A verifiable, honest mini-brief.',
        manualCheck:
            'Re-read the source article to confirm all 3 facts match word-for-sense.',
        reflectionQuestion:
            'How does this compare to typical unverified AI summaries?',
      ),
    ],
  );

  static StepLessonPlan _httpApis() => const StepLessonPlan(
    id: 'http_apis',
    technology: 'HTTP & APIs',
    whatIsIt:
        'An HTTP API lets a web or mobile frontend ask a backend server to read, create, update, or delete data safely.',
    whyNeeded:
        'Understanding requests, responses, and status codes helps you debug frontend-backend issues immediately.',
    afterThisStep:
        'You will distinguish GET/POST/PUT/DELETE and read network logs with confidence.',
    skillConnection:
        'Every SkillBridge action talks to Serverpod over HTTPS using these exact ideas.',
    prerequisites: ['Basic web browsing familiarity.'],
    beginnerTip:
        'Open browser DevTools → Network once and watch real requests flow by.',
    concepts: [
      LessonConcept(
        id: 'api_1_methods',
        title: '1. HTTP methods (verbs)',
        explanation:
            'Methods signal intent: `GET` reads data, `POST` creates or triggers an action, `PUT`/`PATCH` updates, and `DELETE` removes.',
        keyPoints: [
          'Do not put passwords or sensitive values in `GET` query URLs.',
          'Include `Content-Type: application/json` when sending JSON bodies.',
        ],
        exampleCode:
            "GET    /goals        -> list my goals\nPOST   /goals        -> create a new goal\nPATCH  /goals/42     -> update goal 42\nDELETE /goals/42     -> delete goal 42",
        exampleLanguage: 'http',
        exampleExplanation:
            'Predictable URLs paired with clear HTTP verbs keep APIs easy to understand.',
        realWorldUseCase:
            'Reading or updating user data across mobile and web apps.',
        checkpointQuestion:
            'Why should sensitive secrets never go in a GET URL query string?',
        checkpointAnswer:
            'URLs are frequently logged in browser history, proxies, and server access logs.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'api_ex_1',
        stage: PracticeStage.tryIt,
        title: 'Inspect one real network request in DevTools',
        objective: 'Connect HTTP theory to live browser traffic.',
        instructions: [
          'Open any website, press F12 → Network, and reload.',
          'Click one request and record its method, status code, and Content-Type.',
        ],
        exampleInputOutput: 'GET · 200 · application/json',
        hints: ['Filter by "Fetch/XHR" to focus on API calls.'],
        expectedResult:
            'Firsthand reading of a live HTTP request/response header pair.',
        manualCheck:
            'Identify whether the response came back 2xx, 3xx, or 4xx.',
        reflectionQuestion:
            'What status code would you expect if you requested a missing ID?',
      ),
    ],
  );

  static StepLessonPlan _relationalSql() => const StepLessonPlan(
    id: 'relational_sql',
    technology: 'PostgreSQL',
    whatIsIt:
        'Relational databases store structured data in linked tables and let you query it accurately with SQL.',
    whyNeeded:
        'Real apps persist user records safely across restarts, devices, and concurrent requests.',
    afterThisStep:
        'You will design two linked tables and write SELECT, WHERE, JOIN, and GROUP BY queries.',
    skillConnection:
        'Powers reliable user accounts, roadmaps, skills, and progress history in PostgreSQL.',
    prerequisites: ['Basic spreadsheet comfort (rows and columns).'],
    beginnerTip:
        'Give every table a clear primary key (`id`) and link child rows with a foreign key.',
    concepts: [
      LessonConcept(
        id: 'sql_1_tables',
        title: '1. Tables, primary keys, and foreign keys',
        explanation:
            'Instead of repeating the same goal title inside every task row, store goals in one table and reference `goal_id` from the tasks table.',
        keyPoints: [
          'Primary keys uniquely identify each row.',
          'Foreign keys keep relationships consistent.',
        ],
        exampleCode:
            "CREATE TABLE goals (\n  id SERIAL PRIMARY KEY,\n  title TEXT NOT NULL\n);\n\nCREATE TABLE tasks (\n  id SERIAL PRIMARY KEY,\n  goal_id INT NOT NULL REFERENCES goals(id),\n  title TEXT NOT NULL,\n  done BOOLEAN NOT NULL DEFAULT FALSE\n);",
        exampleLanguage: 'sql',
        exampleExplanation:
            'Each task belongs cleanly to one goal without duplicating goal text.',
        realWorldUseCase:
            'Linking `LearningRoadmap` to `LearningRoadmapStep` rows in PostgreSQL.',
        checkpointQuestion:
            'What problem does a foreign key (`REFERENCES goals(id)`) solve?',
        checkpointAnswer:
            'It links related rows cleanly and stops orphan tasks pointing to non-existent goals.',
      ),
      LessonConcept(
        id: 'sql_2_queries',
        title: '2. SELECT, WHERE, JOIN, and GROUP BY',
        explanation:
            'Use `SELECT` to pick columns, `WHERE` to filter rows, `JOIN` to combine linked tables, and `GROUP BY` to count or summarize.',
        keyPoints: [
          'Always filter with `WHERE` before updating or deleting.',
          'Use parameterized queries in code to prevent SQL injection.',
        ],
        exampleCode:
            "SELECT g.title, COUNT(t.id) AS total_tasks\nFROM goals g\nLEFT JOIN tasks t ON t.goal_id = g.id\nGROUP BY g.id, g.title\nORDER BY g.title;",
        exampleLanguage: 'sql',
        exampleExplanation:
            '`LEFT JOIN` keeps goals that have zero tasks yet, showing count `0`.',
        realWorldUseCase:
            'Computing real goal and step summaries for a dashboard.',
        checkpointQuestion:
            'What is the difference between `INNER JOIN` and `LEFT JOIN`?',
        checkpointAnswer:
            '`LEFT JOIN` keeps rows from the left table even when no matching child row exists.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'sql_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Write 4 SQL queries on goals & tasks',
        objective: 'Practice filtering, joining, and counting accurately.',
        instructions: [
          'Write queries for: (1) all incomplete tasks, (2) tasks for goal 1, (3) count of tasks per goal, (4) goals with zero tasks.',
        ],
        exampleInputOutput: '4 readable SQL queries saved in your notes.',
        hints: [
          'Use `LEFT JOIN` + `HAVING COUNT(t.id) = 0` for goals with zero tasks.',
        ],
        expectedResult:
            'Accurate queries covering filtering, joins, and aggregation.',
        manualCheck:
            'Check that every `GROUP BY` includes the non-aggregated selected columns.',
        reflectionQuestion:
            'Why must user-scoped queries always check `auth_user_id` on the server?',
      ),
    ],
  );

  static StepLessonPlan _validationAndAuth() => const StepLessonPlan(
    id: 'validation_and_auth',
    technology: 'Application Security',
    whatIsIt:
        'Validation and authorization verify that incoming data is well-formed and that the signed-in user actually owns the record they are changing.',
    whyNeeded:
        'Client checks improve UX, but only server-side checks protect real user data.',
    afterThisStep:
        'You will spot missing ownership checks, unsafe client IDs, and leaky error messages.',
    skillConnection:
        'Essential habit for building safe Serverpod, FastAPI, or Node.js backends.',
    prerequisites: ['Basic HTTP and API understanding.'],
    beginnerTip:
        'Never trust a `userId` sent inside a request body — read identity from the verified session.',
    concepts: [
      LessonConcept(
        id: 'va_1_authz',
        title: '1. Authentication vs Authorization',
        explanation:
            'Authentication proves who someone is (signed in). Authorization verifies what they are allowed to access (do they own goal #42?).',
        keyPoints: [
          'Check ownership on every read, update, and delete.',
          'Return safe, concise error messages without stack traces.',
        ],
        exampleCode:
            "// Server-side pattern:\nfinal userId = session.authenticated?.userIdentifier;\nif (userId == null) throw UnauthorizedException();\nfinal goal = await Goal.db.findById(session, goalId);\nif (goal == null || goal.authUserId != userId) throw NotFoundException();",
        exampleLanguage: 'dart',
        exampleExplanation:
            'Prevents User A from modifying User B’s goal even if they guess its ID.',
        realWorldUseCase:
            'Protecting private profiles, roadmaps, and evidence in SkillBridge.',
        checkpointQuestion:
            'If an endpoint checks only "is the user signed in?", what bug can still happen?',
        checkpointAnswer:
            'One signed-in user could read or edit another user’s records by changing an ID (broken access control).',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'va_ex_1',
        stage: PracticeStage.apply,
        title: 'Write a 3-case validation checklist',
        objective: 'Think defensively before coding any endpoint.',
        instructions: [
          'Pick one feature (e.g. bookmarking a URL).',
          'List 3 invalid inputs and the exact 400/401/404 status + friendly message to return.',
        ],
        exampleInputOutput:
            'Empty URL -> 400 "Enter a valid http:// or https:// URL."',
        hints: [
          'Test oversized text, `javascript:` URLs, and missing login session.',
        ],
        expectedResult: 'Clear defensive contract for one endpoint.',
        manualCheck:
            'Confirm no message leaks database errors or secret values.',
        reflectionQuestion:
            'Which invalid input is easiest for beginners to forget?',
      ),
    ],
  );

  static StepLessonPlan _serversAndHttps() => const StepLessonPlan(
    id: 'servers_https',
    technology: 'Cloud Computing',
    whatIsIt:
        'DNS translates a domain to a server address, HTTPS encrypts traffic with TLS, and environment variables keep secrets out of source code.',
    whyNeeded:
        'Removes the mystery from deployment failures, CORS errors, and accidental secret leaks.',
    afterThisStep:
        'You will trace how a browser reaches a live HTTPS API and keep config safely separated.',
    skillConnection: 'Underpins Docker, CI/CD, and cloud hosting.',
    prerequisites: ['Basic terminal and browser comfort.'],
    beginnerTip:
        'Commit `.env.example` (empty names only) — never `.env` with real keys.',
    concepts: [
      LessonConcept(
        id: 'sh_1_https',
        title: '1. HTTPS and environment variables',
        explanation:
            'HTTPS encrypts requests and responses so third parties cannot read passwords or tokens in transit. Environment variables inject per-environment config at runtime.',
        keyPoints: [
          'Never hardcode API keys or database passwords in source files.',
          'Use HTTPS everywhere in production.',
        ],
        exampleCode:
            "# Safe .env.example (committed)\nDATABASE_URL=\nGEMINI_API_KEY=\n\n# Real .env (gitignored, never pushed)",
        exampleLanguage: 'env',
        exampleExplanation:
            'Teammates know which variables are required without seeing secret values.',
        realWorldUseCase:
            'Managing dev vs production API URLs and credentials safely.',
        checkpointQuestion:
            'Why should secrets live in environment variables instead of source code?',
        checkpointAnswer:
            'Source code gets pushed to Git, cached, and shared; env vars stay local or in secure cloud secret stores.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'sh_ex_1',
        stage: PracticeStage.tryIt,
        title: 'Check one HTTPS site’s headers',
        objective: 'See real TLS/HTTP headers directly.',
        instructions: [
          'Run `curl -I https://dart.dev` (or inspect DevTools → Network).',
          'Record the HTTP status code and `content-type`.',
        ],
        exampleInputOutput: 'HTTP/2 200 · content-type: text/html',
        hints: ['Look for `location:` if a URL redirects (301/302).'],
        expectedResult: 'Hands-on comfort reading live response headers.',
        manualCheck:
            'Confirm the site redirected cleanly to HTTPS if you started with HTTP.',
        reflectionQuestion:
            'What happens if a production frontend calls an `http://` API?',
      ),
    ],
  );

  static StepLessonPlan _dockerBasics() => const StepLessonPlan(
    id: 'docker_basics',
    technology: 'Docker',
    whatIsIt:
        'Docker packages an app and its exact runtime dependencies into an isolated image so it behaves the same on every machine.',
    whyNeeded:
        'Stops "works on my laptop" surprises during deployments and team onboarding.',
    afterThisStep:
        'You will distinguish images from containers and write a clean `.dockerignore`.',
    skillConnection:
        'Used across modern cloud platforms including Serverpod Cloud.',
    prerequisites: ['Basic folder and terminal commands.'],
    beginnerTip:
        'An image is the blueprint; a container is one running instance of that blueprint.',
    concepts: [
      LessonConcept(
        id: 'dk_1_dockerfile',
        title: '1. Images, containers, and `.dockerignore`',
        explanation:
            'A `Dockerfile` describes step-by-step how to build an image. `.dockerignore` keeps local secrets, build caches, and `.git` out of the image.',
        keyPoints: [
          'Use small official base images where possible.',
          'Always ignore `.env`, keys, and local database folders.',
        ],
        exampleCode:
            "# .dockerignore example\n.git\n.env\n*.jks\npasswords.yaml\nbuild/",
        exampleLanguage: 'text',
        exampleExplanation:
            'Keeps container images smaller, faster to upload, and free of private secrets.',
        realWorldUseCase:
            'Deploying repeatable backend containers to staging and production.',
        checkpointQuestion:
            'What is the difference between a Docker image and a container?',
        checkpointAnswer:
            'An image is the read-only packaged blueprint; a container is a running instance started from it.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'dk_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Draft a safe `.dockerignore`',
        objective: 'Protect secrets and shrink build uploads.',
        instructions: [
          'Write a `.dockerignore` covering Git history, env files, keystores, and local DB folders.',
        ],
        exampleInputOutput: 'Clean 5-8 line `.dockerignore` file.',
        hints: ['Include any folder holding temporary build outputs too.'],
        expectedResult:
            'Reusable safety checklist for containerizing any project.',
        manualCheck: 'Double-check no credential filename could slip through.',
        reflectionQuestion:
            'Why is removing secrets AFTER copying them into a Dockerfile layer still unsafe?',
      ),
    ],
  );

  static StepLessonPlan _ciAndHealth() => const StepLessonPlan(
    id: 'ci_health',
    technology: 'CI/CD',
    whatIsIt:
        'CI (Continuous Integration) automatically formats, analyzes, and tests changes before deploy, while health endpoints verify a running server is alive.',
    whyNeeded:
        'Prevents broken code from shipping and alerts you quickly if a production service stalls.',
    afterThisStep:
        'You will design a reliable pre-deploy checklist and explain `/livez` vs `/readyz`.',
    skillConnection:
        'Ties code quality habits straight into production reliability.',
    prerequisites: ['Comfort running CLI commands.'],
    beginnerTip:
        'Run the exact same analyze + test commands locally that CI runs.',
    concepts: [
      LessonConcept(
        id: 'ci_1_gates',
        title: '1. Quality gates and health checks',
        explanation:
            'Automated checks (`format → analyze → test`) catch syntax and regression bugs early. `/livez` confirms the process responds; `/readyz` checks dependencies like the database.',
        keyPoints: [
          'Never skip failing tests right before a release.',
          'Keep health endpoints lightweight and free of secrets.',
        ],
        exampleCode:
            "Pre-deploy checklist:\n1. dart format --output=none --set-exit-if-changed .\n2. flutter analyze\n3. flutter test",
        exampleLanguage: 'text',
        exampleExplanation:
            'Simple repeatable gates dramatically reduce accidental regressions.',
        realWorldUseCase:
            'Automated verification on every GitHub pull request.',
        checkpointQuestion: 'How does `/readyz` differ from `/livez`?',
        checkpointAnswer:
            '`/livez` checks the server process is running; `/readyz` checks it can serve traffic (e.g., DB reachable).',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'ci_ex_1',
        stage: PracticeStage.apply,
        title: 'Create your project’s 3-step release checklist',
        objective: 'Build a repeatable pre-deploy habit.',
        instructions: [
          'Write the exact format, analyze, test, and smoke-check steps for one project you care about.',
        ],
        exampleInputOutput: '4 clear commands + expected pass criteria.',
        hints: ['Include one live URL check after deploy.'],
        expectedResult:
            'A practical checklist you can reuse before every release.',
        manualCheck: 'Ensure no step prints tokens or passwords.',
        reflectionQuestion: 'Which bug would your checklist catch fastest?',
      ),
    ],
  );

  static StepLessonPlan _secretsHygiene() => const StepLessonPlan(
    id: 'secrets_hygiene',
    technology: 'Application Security',
    whatIsIt:
        'Secrets hygiene means keeping passwords, API keys, and signing keys strictly outside source control and client apps.',
    whyNeeded:
        'Accidental key commits are one of the most common beginner security incidents.',
    afterThisStep:
        'You will audit `.gitignore` and spot keys that must never ship inside Flutter/web bundles.',
    skillConnection: 'Protects every real project you deploy.',
    prerequisites: ['Basic Git familiarity.'],
    beginnerTip:
        'Public client IDs are okay in frontends; client *secrets* and private API keys are never okay.',
    concepts: [
      LessonConcept(
        id: 'sec_1_keys',
        title: '1. Public identifiers vs private secrets',
        explanation:
            'Anything compiled into a Flutter APK or Web JS bundle can be inspected by users. Keep private API keys strictly on the backend server.',
        keyPoints: [
          'Add `.env`, `passwords.yaml`, `*.jks`, and `key.properties` to `.gitignore`.',
          'If a secret is ever pushed to Git, rotate (replace) it immediately.',
        ],
        exampleCode:
            "OK in client:      GOOGLE_SERVER_CLIENT_ID (public identifier)\nNEVER in client:   GOOGLE_CLIENT_SECRET, GEMINI_API_KEY, DB passwords",
        exampleLanguage: 'text',
        exampleExplanation:
            'Knowing this line keeps client apps safe without breaking legitimate OAuth flows.',
        realWorldUseCase:
            'Auditing every Git commit before pushing a public repository.',
        checkpointQuestion:
            'Why is deleting a secret in a new Git commit not enough after pushing it?',
        checkpointAnswer:
            'It remains visible in Git history and may already have been scraped — you must rotate the key.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'sec_ex_1',
        stage: PracticeStage.apply,
        title: 'Audit a `.gitignore` file',
        objective: 'Spot missing exclusions for credentials and build keys.',
        instructions: [
          'Inspect a project’s `.gitignore` and verify `.env`, keystores, and credential JSON files are ignored.',
        ],
        exampleInputOutput: 'Verified list of excluded secret patterns.',
        hints: ['Use `git ls-files` to verify none are already tracked.'],
        expectedResult: 'Confirmed clean secret hygiene habit.',
        manualCheck:
            'Ensure `.env.example` stays committed while `.env` is ignored.',
        reflectionQuestion:
            'Which secret files are easiest to forget on mobile projects?',
      ),
    ],
  );

  static StepLessonPlan _authAndTls() => const StepLessonPlan(
    id: 'auth_tls',
    technology: 'Cryptography',
    whatIsIt:
        'Password hashing protects stored credentials at rest, and TLS/HTTPS protects data moving across networks.',
    whyNeeded: 'Underpins trustworthy login flows in every modern product.',
    afterThisStep:
        'You will explain plain text vs encryption vs salted hashing accurately.',
    skillConnection: 'Connects directly to Serverpod auth and OAuth.',
    prerequisites: ['Basic familiarity with signing into apps.'],
    beginnerTip:
        'Passwords are *hashed* (one-way), not encrypted (reversible).',
    concepts: [
      LessonConcept(
        id: 'at_1_hash',
        title: '1. Plain text vs encryption vs salted hashing',
        explanation:
            'Encryption can be reversed with a key. Hashing is one-way: during login, the server hashes the input with a unique random salt and compares digests.',
        keyPoints: [
          'Never store passwords in plain text or reversible encryption.',
          'Always send login requests over HTTPS/TLS.',
        ],
        exampleCode:
            "Plain text:     'secret' -> readable if leaked (NEVER use)\nEncrypted:      reversible with key (for data you must read back)\nSalted hash:    one-way unique digest (for passwords)",
        exampleLanguage: 'text',
        exampleExplanation:
            'Even if a password table leaks, salted hashes protect users.',
        realWorldUseCase: 'Email/password authentication with Argon2/bcrypt.',
        checkpointQuestion:
            'Why should passwords be hashed rather than encrypted?',
        checkpointAnswer:
            'The server never needs to recover the original password — only verify a match.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'at_ex_1',
        stage: PracticeStage.understand,
        title: 'Compare plain text, encryption, and salted hashing',
        objective: 'Pick the right protection for each data type.',
        instructions: [
          'Make a 3-row table noting: Reversible?, Use case, Risk if key leaks.',
        ],
        exampleInputOutput: '3-row comparison table saved in study notes.',
        hints: ['Think: passwords vs private messages.'],
        expectedResult: 'Accurate distinction between encryption and hashing.',
        manualCheck: 'Confirm passwords map to salted hashing.',
        reflectionQuestion: 'Why does adding a unique salt per user matter?',
      ),
    ],
  );

  static StepLessonPlan _securityAdvisories() => const StepLessonPlan(
    id: 'security_advisories',
    technology: 'Network Security',
    whatIsIt:
        'Security advisories (like CVEs and NCSC notices) report discovered vulnerabilities, affected versions, and recommended upgrades.',
    whyNeeded:
        'Turns scary security headlines into calm, practical maintenance steps.',
    afterThisStep:
        'You will extract affected software, risk summary, and mitigation from a real advisory.',
    skillConnection:
        'Directly links Discover security updates to real engineering decisions.',
    prerequisites: ['None.'],
    beginnerTip:
        'Check whether you actually use the affected version before panicking.',
    concepts: [
      LessonConcept(
        id: 'sa_1_read',
        title: '1. Four questions for any advisory',
        explanation:
            'Whenever reading an advisory, ask: (1) What product/version is affected? (2) Does it affect our setup? (3) What is the impact? (4) What is the fix or workaround?',
        keyPoints: [
          'Verify fixes against the vendor’s official notice.',
          'Prefer upgrading to patched versions over ignoring warnings.',
        ],
        exampleCode:
            "Advisory brief:\n- Affected:   [library / OS / version]\n- Applies?:   Yes / No / Unknown\n- Action:     Upgrade to patched version x.y.z",
        exampleLanguage: 'text',
        exampleExplanation:
            'Structured reading keeps security triage calm and accurate.',
        realWorldUseCase:
            'Reviewing Discover updates from official security agencies.',
        checkpointQuestion:
            'What is the very first thing to verify when a vulnerability headline appears?',
        checkpointAnswer:
            'Whether your project actually uses the affected software and version range.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'sa_ex_1',
        stage: PracticeStage.apply,
        title: 'Triage one real advisory from Discover',
        objective: 'Practice extracting actionable remediation.',
        instructions: [
          'Open one Cybersecurity update in Discover and fill out the 3-line advisory brief above.',
        ],
        exampleInputOutput:
            'Affected software, risk, and official mitigation link.',
        hints: ['Mark anything omitted from the RSS excerpt as Unknown.'],
        expectedResult: 'A calm, factual security note.',
        manualCheck: 'Confirm the mitigation matches the official source.',
        reflectionQuestion:
            'How do official advisories differ from social-media rumors?',
      ),
    ],
  );

  static StepLessonPlan _dataCleaning() => const StepLessonPlan(
    id: 'data_cleaning',
    technology: 'Data Science',
    whatIsIt:
        'Data inspection checks raw rows for blank cells, duplicates, and inconsistent formats before making charts or conclusions.',
    whyNeeded:
        'Dirty inputs silently produce confident-looking but wrong charts.',
    afterThisStep:
        'You will audit a small table and note both facts and data limitations honestly.',
    skillConnection:
        'Prepares you for trustworthy SQL queries and visualizations.',
    prerequisites: ['Basic spreadsheet familiarity.'],
    beginnerTip:
        'Never quietly replace missing numbers with zero unless zero is genuinely the true value.',
    concepts: [
      LessonConcept(
        id: 'dc_1_audit',
        title: '1. Four checks before analyzing any table',
        explanation:
            'Inspect row count, blank/null cells, duplicate rows, and date/unit formatting before calculating averages or totals.',
        keyPoints: [
          'Averages are easily skewed by outliers or missing rows.',
          'Document every row you drop or clean.',
        ],
        exampleCode:
            "Row 1: 2026-10-01 | 2.0 hrs\nRow 2: 2026-10-01 | 2.0 hrs  <- duplicate?\nRow 3: 10/02/2026 | null     <- format mismatch + missing",
        exampleLanguage: 'text',
        exampleExplanation:
            'Spotting these 2 issues early prevents double-counting hours.',
        realWorldUseCase:
            'Cleaning CSV exports before SQL imports or dashboard charts.',
        checkpointQuestion: 'Why is replacing missing values with `0` risky?',
        checkpointAnswer:
            'It artificially pulls averages downward when the real value was simply unrecorded.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'dc_ex_1',
        stage: PracticeStage.apply,
        title: 'Audit a 10-row CSV',
        objective: 'Practice honest data-quality reporting.',
        instructions: [
          'Pick or write a 10-row table and count blank cells, duplicates, and format mismatches.',
          'Write 2 verified facts and 1 limitation.',
        ],
        exampleInputOutput: '2 facts + 1 missing-data limitation note.',
        hints: ['Check date formats like DD/MM vs MM/DD.'],
        expectedResult: 'A clean data-quality summary.',
        manualCheck: 'Ensure your conclusion mentions any missing values.',
        reflectionQuestion:
            'How would a duplicate row distort a COUNT or SUM chart?',
      ),
    ],
  );

  static StepLessonPlan _sqlAggregations() => const StepLessonPlan(
    id: 'sql_aggregations',
    technology: 'SQL',
    whatIsIt:
        'SQL aggregations (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) paired with `GROUP BY` turn detailed rows into accurate summaries.',
    whyNeeded:
        'Most real analytics questions ask for totals, trends, or counts per category.',
    afterThisStep:
        'You will write `GROUP BY`, `HAVING`, and `ORDER BY` queries accurately.',
    skillConnection:
        'Connects raw database tables straight to honest progress metrics.',
    prerequisites: ['Basic `SELECT` and `WHERE` SQL queries.'],
    beginnerTip:
        '`WHERE` filters rows *before* grouping; `HAVING` filters groups *after* counting.',
    concepts: [
      LessonConcept(
        id: 'agg_1_group',
        title: '1. Grouping and filtering totals',
        explanation:
            'Every non-aggregated column in `SELECT` should appear in `GROUP BY`. Use `HAVING` when filtering on `COUNT(...)` or `SUM(...)`.',
        keyPoints: [
          '`COUNT(*)` counts rows; `COUNT(column)` skips NULLs.',
          'Double-check `JOIN` fan-out so rows are not counted twice.',
        ],
        exampleCode:
            "SELECT category, COUNT(*) AS goal_count\nFROM goals\nGROUP BY category\nHAVING COUNT(*) >= 1\nORDER BY goal_count DESC;",
        exampleLanguage: 'sql',
        exampleExplanation:
            'Lists each category alongside its exact count, highest first.',
        realWorldUseCase:
            'Counting updates by technology domain or steps completed per roadmap.',
        checkpointQuestion:
            'What is the difference between `COUNT(*)` and `COUNT(deadline)`?',
        checkpointAnswer:
            '`COUNT(*)` counts every row; `COUNT(deadline)` skips rows where `deadline` is NULL.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'agg_ex_1',
        stage: PracticeStage.apply,
        title: 'Write 3 GROUP BY summary queries',
        objective: 'Answer real questions from a sample table.',
        instructions: [
          'Write queries counting items per category, summing values per month, and listing categories with > 2 rows.',
        ],
        exampleInputOutput: '3 syntactically clean SQL queries.',
        hints: ['Use `HAVING COUNT(*) > 2` for the third query.'],
        expectedResult: 'Solid command of grouping vs row filtering.',
        manualCheck:
            'Verify `WHERE` appears before `GROUP BY` and `HAVING` after.',
        reflectionQuestion: 'Why might an `AVG` hide an important outlier?',
      ),
    ],
  );

  static StepLessonPlan _chartsAndTakeaways() => const StepLessonPlan(
    id: 'charts_takeaways',
    technology: 'Data Science',
    whatIsIt:
        'Effective charts match the data type to the clearest visual and always label units, sample size, and limitations.',
    whyNeeded:
        'Even accurate numbers mislead readers if plotted on truncated axes or paired with the wrong chart type.',
    afterThisStep:
        'You will pick bar, line, or table views thoughtfully and write honest takeaways.',
    skillConnection: 'Completes the SQL & Python Data Analysis path.',
    prerequisites: ['Basic familiarity with grouped summary tables.'],
    beginnerTip:
        'Bar charts should start their value axis at 0 so lengths stay honest.',
    concepts: [
      LessonConcept(
        id: 'ct_1_choice',
        title: '1. Matching chart type to question',
        explanation:
            'Use bar charts to compare categories, line charts for change over time, and simple tables when exact numbers matter most.',
        keyPoints: [
          'Always state the time window and source.',
          'Avoid 3D pie charts — humans judge bar lengths far more accurately.',
        ],
        exampleCode:
            "Compare categories -> Bar chart (axis starts at 0)\nTrend over time    -> Line chart\nExact values       -> Clean aligned table",
        exampleLanguage: 'text',
        exampleExplanation:
            'Choosing the right layout clarifies the story instantly.',
        realWorldUseCase:
            'Presenting study findings, product metrics, and portfolio projects.',
        checkpointQuestion: 'Why should bar charts start at 0?',
        checkpointAnswer:
            'Starting higher exaggerates tiny differences visually.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'ct_ex_1',
        stage: PracticeStage.understand,
        title: 'Write 2 facts and 1 limitation from a chart',
        objective: 'Practice clear, honest data storytelling.',
        instructions: [
          'Pick any public chart or your own table and write 2 verifiable statements plus 1 thing the data does NOT show.',
        ],
        exampleInputOutput: '2 facts + 1 honest limitation.',
        hints: ['Check sample size and date range first.'],
        expectedResult: 'Clear analytical communication habit.',
        manualCheck:
            'Confirm neither fact implies causation from correlation alone.',
        reflectionQuestion: 'When is a simple table clearer than a chart?',
      ),
    ],
  );

  static StepLessonPlan _senseThinkAct() => const StepLessonPlan(
    id: 'sense_think_act',
    technology: 'Robotics',
    whatIsIt:
        'Every automated device repeats a loop: sense the environment, decide an action with logic, act with an actuator, and apply safety limits.',
    whyNeeded:
        'Breaks intimidating hardware projects into clear, testable subsystems.',
    afterThisStep:
        'You will diagram a real device’s sensor input, control rule, actuator output, and failure safeguard.',
    skillConnection:
        'Core mental model behind robotics, embedded software, and physical AI.',
    prerequisites: ['Curiosity about everyday automation.'],
    beginnerTip:
        'Always ask: "What should happen if the sensor stops sending readings?"',
    concepts: [
      LessonConcept(
        id: 'rob_1_loop',
        title: '1. Sensors, logic, actuators, safeguards',
        explanation:
            'Sensors measure (moisture, distance, light). Controllers compare measurements against rules. Actuators move or switch (pump, motor, LED). Safeguards handle faulty readings safely.',
        keyPoints: [
          'Design failure states before writing control code.',
          'Separate reading sensors from making decisions so logic is easy to test.',
        ],
        exampleCode:
            "if sensor_reading is None:\n    pump_off()  # safe fallback\nelif sensor_reading < 30:\n    pump_on(max_seconds=5)\nelse:\n    pump_off()",
        exampleLanguage: 'python',
        exampleExplanation:
            'Fails safely (pump off) if a sensor disconnects and caps run duration.',
        realWorldUseCase:
            'Automated irrigation, hallway lighting, and robot obstacle stops.',
        checkpointQuestion:
            'Why include a `max_seconds` cap when turning on a pump or motor?',
        checkpointAnswer:
            'If a sensor gets stuck reading low, the cap prevents flooding or overheating.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'rob_ex_1',
        stage: PracticeStage.buildSmall,
        title: 'Diagram one everyday sense-think-act loop',
        objective: 'Map hardware and safety logic clearly.',
        instructions: [
          'Pick one device (e.g., plant monitor or automatic lamp).',
          'List sensor, threshold rule, actuator, and 1 failure safeguard.',
        ],
        exampleInputOutput: '4-part system spec in your study notes.',
        hints: [
          'Decide the safe default when power returns or sensor reads invalid data.',
        ],
        expectedResult: 'Clear blueprint before writing code or buying parts.',
        manualCheck: 'Confirm your safeguard protects against a broken sensor.',
        reflectionQuestion:
            'How would you test the decision rule without real hardware?',
      ),
    ],
  );

  static StepLessonPlan _roboticsNews() => const StepLessonPlan(
    id: 'robotics_news',
    technology: 'Robotics',
    whatIsIt:
        'Evaluating robotics updates critically helps distinguish short edited lab demos from dependable real-world systems.',
    whyNeeded:
        'Hardware demos often omit battery limits, lighting constraints, reset times, and cost.',
    afterThisStep:
        'You will identify strengths, operating constraints, and unknowns in a real robotics article.',
    skillConnection:
        'Connects Discover updates directly to grounded engineering judgment.',
    prerequisites: ['Basic familiarity with the sense-think-act loop.'],
    beginnerTip:
        'Ask whether the demo ran once in a lab or repeatedly in an unstructured real setting.',
    concepts: [
      LessonConcept(
        id: 'rn_1_critique',
        title: '1. Questions for reading robotics demos',
        explanation:
            'Look for operating environment, reliability rate, battery/compute needs, and whether the task was teleoperated or autonomous.',
        keyPoints: [
          'Distinguish autonomous behavior from remote-controlled demos.',
          'Note missing metrics as unknowns.',
        ],
        exampleCode:
            "Article review:\n- Demonstrated task: ___\n- Autonomy level:    Autonomous / Teleoperated / Not stated\n- Real constraint:   ___",
        exampleLanguage: 'text',
        exampleExplanation:
            'Simple rubric separating genuine progress from hype.',
        realWorldUseCase:
            'Reading robotics and emerging-tech updates in Discover.',
        checkpointQuestion:
            'Why does "not stated" matter when evaluating a robot demo?',
        checkpointAnswer:
            'Missing details about reliability or autonomy often mask how far a demo is from everyday deployment.',
      ),
    ],
    resources: [],
    exercises: [
      StepPracticeExercise(
        id: 'rn_ex_1',
        stage: PracticeStage.understand,
        title: 'Review one robotics or emerging-tech update',
        objective: 'Practice balanced technical reading.',
        instructions: [
          'Open one update in Discover and record 1 clear strength and 1 real-world constraint or unknown.',
        ],
        exampleInputOutput: 'Strength + constraint/unknown note.',
        hints: ['Look at cost, environment, battery, and human supervision.'],
        expectedResult: 'Balanced engineering note.',
        manualCheck: 'Check every fact traces back to the source article.',
        reflectionQuestion:
            'Which software skill (Python, Vision, C++) underpins the demo?',
      ),
    ],
  );
}
