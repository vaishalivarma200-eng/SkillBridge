import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import 'resource_resolver.dart';

/// Broad technology domains matching Serverpod's [TechnologyDomain] enum.
class BroadDomainOption {
  final TechnologyDomain domain;
  final String label;
  final String description;

  const BroadDomainOption({
    required this.domain,
    required this.label,
    required this.description,
  });
}

/// Specific technology grouped inside a searchable category.
class TechCatalogCategory {
  final String id;
  final String label;
  final List<String> technologies;

  const TechCatalogCategory({
    required this.id,
    required this.label,
    required this.technologies,
  });
}

/// Verified top-level learning resource link shown alongside paths and topics.
class LearningResourceLink {
  final String name;
  final String url;
  final String description;
  final String kindLabel;
  final ResourceType resourceType;

  const LearningResourceLink({
    required this.name,
    required this.url,
    required this.description,
    required this.kindLabel,
    required this.resourceType,
  });
}

/// Ordered topic inside a beginner-friendly [LearningPathTemplate].
class LearningPathTopic {
  final String title;
  final String objective;
  final String rationale;
  final String estimatedDuration;
  final String relatedSkillName;
  final String studyHint;
  final String checkpointTask;
  final String? nextTopicHint;

  const LearningPathTopic({
    required this.title,
    required this.objective,
    required this.rationale,
    required this.estimatedDuration,
    required this.relatedSkillName,
    required this.studyHint,
    this.checkpointTask = '',
    this.nextTopicHint,
  });
}

/// Curated beginner-friendly learning path that maps directly to real
/// [LearningGoal] + [LearningRoadmap] + [LearningRoadmapStep] records when a
/// learner chooses to start it.
class LearningPathTemplate {
  final String id;
  final String title;
  final String domainLabel;
  final TechnologyDomain domain;
  final String difficulty;
  final String levelRange;
  final String whoShouldLearn;
  final String officialDocsLabel;
  final String officialDocsUrl;
  final String summary;
  final String whyRelevant;
  final List<String> matchKeywords;
  final List<String> targetSkills;
  final List<String> prerequisites;
  final List<String> whatYouWillLearn;
  final String suggestedNextStep;
  final String projectIdeaAfter;
  final List<LearningPathTopic> topics;

  const LearningPathTemplate({
    required this.id,
    required this.title,
    required this.domainLabel,
    required this.domain,
    required this.difficulty,
    this.levelRange = 'Beginner → Intermediate',
    this.whoShouldLearn = '',
    this.officialDocsLabel = 'Official Documentation',
    this.officialDocsUrl = '',
    required this.summary,
    required this.whyRelevant,
    required this.matchKeywords,
    required this.targetSkills,
    required this.prerequisites,
    required this.whatYouWillLearn,
    required this.suggestedNextStep,
    required this.projectIdeaAfter,
    required this.topics,
  });
}

/// Result of scoring/ordering a [LearningPathTemplate] strictly against a
/// learner's actual profile, skills, goals, roadmaps, and fetched updates.
class RecommendedLearningPath {
  final LearningPathTemplate template;
  final String whySuggested;
  final int matchedInterestCount;
  final int matchedLiveUpdateCount;
  final bool alreadyStarted;
  final List<String> missingSkills;

  const RecommendedLearningPath({
    required this.template,
    required this.whySuggested,
    required this.matchedInterestCount,
    required this.matchedLiveUpdateCount,
    required this.alreadyStarted,
    required this.missingSkills,
  });
}

/// Practical, hands-on activity connected to [LearningPathTemplate] topics.
/// Does NOT claim code execution or automated grading.
class PracticeActivity {
  final String id;
  final String title;
  final String kind;
  final String relatedTechnology;
  final String difficulty;
  final String whatYouPractice;
  final List<String> prerequisites;
  final List<String> instructions;
  final String expectedOutcome;
  final String linkedPathId;
  final String linkedTopicTitle;

  const PracticeActivity({
    required this.id,
    required this.title,
    required this.kind,
    required this.relatedTechnology,
    required this.difficulty,
    required this.whatYouPractice,
    required this.prerequisites,
    required this.instructions,
    required this.expectedOutcome,
    required this.linkedPathId,
    required this.linkedTopicTitle,
  });
}

/// Honest, data-grounded answers to the 6 core beginner questions.
class SixQuestionGuidance {
  final String whatToLearnNext;
  final String whyLearnIt;
  final String missingSkill;
  final String relevantTrend;
  final String whatToPracticeNow;
  final String whatToBuildNext;

  const SixQuestionGuidance({
    required this.whatToLearnNext,
    required this.whyLearnIt,
    required this.missingSkill,
    required this.relevantTrend,
    required this.whatToPracticeNow,
    required this.whatToBuildNext,
  });
}

class SkillBridgeCatalog {
  const SkillBridgeCatalog._();

  /// Broad technology domains aligned with Serverpod [TechnologyDomain].
  static const List<BroadDomainOption> broadDomains = <BroadDomainOption>[
    BroadDomainOption(
      domain: TechnologyDomain.artificialIntelligence,
      label: 'Artificial Intelligence',
      description: 'ML, Generative AI, LLMs, NLP, and smart applications.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.softwareDevelopment,
      label: 'Software Development',
      description: 'Web, mobile, backend APIs, and programming fundamentals.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.cybersecurity,
      label: 'Cybersecurity',
      description: 'Protecting apps, networks, accounts, and data safely.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.cloudComputing,
      label: 'Cloud Computing',
      description: 'Deploying, scaling, and operating apps online.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.dataScience,
      label: 'Data Science',
      description: 'Analyzing data, SQL queries, visualization, and insights.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.robotics,
      label: 'Robotics',
      description: 'Sensors, automation, embedded hardware, and control.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.emergingTechnology,
      label: 'Emerging Technologies',
      description: 'New research shifts, edge AI, and future computing.',
    ),
    BroadDomainOption(
      domain: TechnologyDomain.other,
      label: 'Other',
      description: 'Interdisciplinary or specialized technical topics.',
    ),
  ];

  /// Searchable, expandable categories of specific technologies.
  static const List<TechCatalogCategory> categories = <TechCatalogCategory>[
    TechCatalogCategory(
      id: 'programming',
      label: 'Programming',
      technologies: [
        'Python',
        'Dart',
        'Java',
        'JavaScript',
        'TypeScript',
        'C',
        'C++',
        'C#',
        'Rust',
        'Go',
        'Kotlin',
        'Swift',
      ],
    ),
    TechCatalogCategory(
      id: 'frontend',
      label: 'Frontend',
      technologies: [
        'HTML',
        'CSS',
        'React',
        'Angular',
        'Vue',
        'Flutter',
      ],
    ),
    TechCatalogCategory(
      id: 'backend',
      label: 'Backend',
      technologies: [
        'Node.js',
        'Express',
        'Django',
        'FastAPI',
        'Spring Boot',
        'ASP.NET',
      ],
    ),
    TechCatalogCategory(
      id: 'ai_ml',
      label: 'AI / ML',
      technologies: [
        'Machine Learning',
        'Deep Learning',
        'Generative AI',
        'LLMs',
        'NLP',
        'Computer Vision',
        'TensorFlow',
        'PyTorch',
      ],
    ),
    TechCatalogCategory(
      id: 'cloud_devops',
      label: 'Cloud / DevOps',
      technologies: [
        'AWS',
        'Azure',
        'Google Cloud',
        'Docker',
        'Kubernetes',
        'CI/CD',
        'Terraform',
      ],
    ),
    TechCatalogCategory(
      id: 'database',
      label: 'Database',
      technologies: [
        'PostgreSQL',
        'MySQL',
        'MongoDB',
        'Redis',
        'Firebase',
      ],
    ),
    TechCatalogCategory(
      id: 'security',
      label: 'Security',
      technologies: [
        'Network Security',
        'Ethical Hacking',
        'Application Security',
        'Cryptography',
      ],
    ),
    TechCatalogCategory(
      id: 'data',
      label: 'Data',
      technologies: [
        'SQL',
        'Python Data Analysis',
        'Power BI',
        'Tableau',
        'Apache Spark',
      ],
    ),
  ];

  /// Returns the category label containing [techName], or `'Custom'` if added
  /// by the learner.
  static String categoryForTechnology(String techName) {
    final needle = techName.trim().toLowerCase();
    for (final cat in categories) {
      for (final item in cat.technologies) {
        if (item.toLowerCase() == needle) return cat.label;
      }
    }
    return 'Custom';
  }

  /// Topic-specific provider metadata for reference (primary learning links
  /// are always resolved dynamically via [ResourceResolver]).
  static const List<LearningResourceLink>
  coreResourceProviders = <LearningResourceLink>[
    LearningResourceLink(
      name: 'GeeksforGeeks',
      url: 'https://www.geeksforgeeks.org/?s=programming+fundamentals',
      description:
          'Topic-specific tutorials, syntax guides, and beginner examples across core CS topics.',
      kindLabel: 'Tutorials · Search',
      resourceType: ResourceType.tutorial,
    ),
    LearningResourceLink(
      name: 'MDN Web Docs',
      url: 'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide',
      description:
          'Authoritative guides and references for HTML, CSS, JavaScript, HTTP APIs, and web security.',
      kindLabel: 'Web Reference',
      resourceType: ResourceType.officialDocumentation,
    ),
    LearningResourceLink(
      name: 'freeCodeCamp',
      url:
          'https://www.freecodecamp.org/learn/javascript-algorithms-and-data-structures-v8/',
      description:
          'Free structured courses and hands-on coding exercises for beginners through intermediate builders.',
      kindLabel: 'Free Courses',
      resourceType: ResourceType.course,
    ),
  ];

  /// Returns topic-specific learning resources for [path] using
  /// [ResourceResolver] — never bare provider homepages as primary links.
  static List<LearningResourceLink> resourcesForPath(
    LearningPathTemplate path,
  ) {
    final resolved = ResourceResolver.resolveForPath(
      pathTitle: path.title,
      domainLabel: path.domainLabel,
      officialDocsLabel: path.officialDocsLabel,
      officialDocsUrl: path.officialDocsUrl,
    );
    return resolved
        .map(
          (r) => LearningResourceLink(
            name: r.title,
            url: r.url,
            description: r.teaches,
            kindLabel: r.badgeLabel,
            resourceType: r.kind.toServerType,
          ),
        )
        .toList();
  }

  /// Beginner-friendly curated learning paths wired into real Goals & Roadmaps.
  static const List<LearningPathTemplate>
  learningPaths = <LearningPathTemplate>[
    LearningPathTemplate(
      id: 'ai_python_foundations',
      title: 'Python & Generative AI Foundations',
      domainLabel: 'Artificial Intelligence',
      domain: TechnologyDomain.artificialIntelligence,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Complete beginners, students, and developers curious about building reliable Python and AI-powered tools.',
      officialDocsLabel: 'Python Official Docs',
      officialDocsUrl: 'https://docs.python.org/3/',
      summary:
          'Build comfort with Python basics and understand how modern AI and LLMs work in practical apps.',
      whyRelevant:
          'Python underpins most AI/ML tutorials, data tools, and LLM APIs used in modern software.',
      matchKeywords: [
        'python',
        'ai',
        'artificial intelligence',
        'generative ai',
        'llm',
        'llms',
        'machine learning',
        'deep learning',
        'nlp',
        'pytorch',
        'tensorflow',
        'agent',
      ],
      targetSkills: ['Python', 'Generative AI', 'LLMs', 'Machine Learning'],
      prerequisites: [
        'Basic computer literacy (no prior coding required).',
        'Curiosity to test small scripts step by step.',
      ],
      whatYouWillLearn: [
        'Python variables, loops, functions, and JSON handling.',
        'How prompts, tokens, and model APIs work conceptually.',
        'Evaluating AI outputs honestly and spotting hallucinations.',
        'Connecting a simple script to real input data.',
      ],
      suggestedNextStep:
          'Start with Python basics and call one simple structured text workflow on your own notes.',
      projectIdeaAfter:
          'A CLI or mini-web study-notes summarizer that cites the original paragraph for every takeaway.',
      topics: [
        LearningPathTopic(
          title: 'Python essentials: variables, lists, and functions',
          objective:
              'Write small clean scripts that read text input and return formatted output.',
          rationale:
              'Every AI library and API workflow assumes basic Python fluency.',
          estimatedDuration: 'Suggested: 3-4 short study sessions',
          relatedSkillName: 'Python',
          studyHint:
              'Study variables, lists, dictionaries, loops, and functions using Python Official Docs or GeeksforGeeks.',
          checkpointTask:
              'Write a 15-line script that stores 3 learning goals in a list and prints them cleanly.',
        ),
        LearningPathTopic(
          title: 'Working with JSON and simple HTTP APIs',
          objective:
              'Parse JSON responses and handle errors cleanly without crashing.',
          rationale: 'Modern AI tools exchange structured JSON over HTTP.',
          estimatedDuration: 'Suggested: 2-3 short study sessions',
          relatedSkillName: 'Python',
          studyHint:
              'Learn Python `json` parsing and basic HTTP status codes on MDN Web Docs.',
          checkpointTask:
              'Load a local `.json` file with one missing optional field and print a safe fallback message.',
        ),
        LearningPathTopic(
          title: 'How Generative AI and LLMs behave',
          objective:
              'Explain tokens, context windows, temperature, and why models make mistakes.',
          rationale:
              'Understanding limits prevents blindly trusting wrong AI answers.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Generative AI',
          studyHint:
              'Explore beginner AI concepts on freeCodeCamp and test how wording changes model outputs.',
          checkpointTask:
              'Write a 4-line explanation of tokens vs context windows in your own words.',
        ),
        LearningPathTopic(
          title: 'Build a grounded prompt workflow',
          objective:
              'Design a prompt that strictly answers from supplied text and flags unknowns.',
          rationale:
              'Grounding is the core habit behind reliable AI applications.',
          estimatedDuration: 'Suggested: 2-3 short study sessions',
          relatedSkillName: 'LLMs',
          studyHint:
              'Practice instructing a model to cite exact source sentences and list unknowns separately.',
          checkpointTask:
              'Summarize one real Tech Update from Discover and verify every claim exists in the source text.',
          nextTopicHint:
              'Move on to Backend APIs & PostgreSQL Basics or SQL & Python Data Analysis.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'flutter_app_builder',
      title: 'Flutter & Dart App Builder',
      domainLabel: 'Software Development',
      domain: TechnologyDomain.softwareDevelopment,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Aspiring mobile and web builders who want one clean codebase for Android, iOS, and browsers.',
      officialDocsLabel: 'Flutter Official Docs',
      officialDocsUrl: 'https://docs.flutter.dev/',
      summary:
          'Learn Dart fundamentals and build clean, responsive mobile and web screens with Flutter.',
      whyRelevant:
          'One Flutter codebase targets Android, iOS, and Web with crisp native-feeling UI.',
      matchKeywords: [
        'flutter',
        'dart',
        'mobile',
        'frontend',
        'html',
        'css',
        'react',
        'angular',
        'vue',
        'ui',
        'software development',
      ],
      targetSkills: ['Dart', 'Flutter', 'HTML', 'CSS'],
      prerequisites: [
        'Basic comfort navigating files and a code editor.',
      ],
      whatYouWillLearn: [
        'Dart syntax, null safety, classes, and async/await.',
        'Flutter layout widgets: Row, Column, Wrap, ListView, and responsive sizing.',
        'Managing simple local state and user forms safely.',
        'Handling loading, empty, and error states cleanly.',
      ],
      suggestedNextStep:
          'Build one single-screen checklist app with clean empty and loading states.',
      projectIdeaAfter:
          'A personal reading-list tracker that filters topics by tag and works cleanly on phone and browser.',
      topics: [
        LearningPathTopic(
          title: 'Dart fundamentals & null safety',
          objective:
              'Write typed functions, classes, and null-safe data models.',
          rationale:
              'Null safety prevents the most common beginner runtime crashes.',
          estimatedDuration: 'Suggested: 2-3 short study sessions',
          relatedSkillName: 'Dart',
          studyHint:
              'Read Dart language basics on Flutter Official Docs and practice nullable types (`String?`).',
          checkpointTask:
              'Create a small `LearningTask` class with one optional due date and a `markDone()` method.',
        ),
        LearningPathTopic(
          title: 'Responsive Flutter layouts',
          objective:
              'Arrange cards, lists, and forms that never overflow on 320px screens.',
          rationale:
              'Users open apps on both compact phones and wide laptop browsers.',
          estimatedDuration: 'Suggested: 3 short study sessions',
          relatedSkillName: 'Flutter',
          studyHint:
              'Study Row, Column, Expanded, Flexible, and Wrap on Flutter Official Docs.',
          checkpointTask:
              'Test a card containing a long title and 4 tag pills at both 320px and 720px widths.',
        ),
        LearningPathTopic(
          title: 'Forms, state, and empty states',
          objective:
              'Capture validated input and show clear feedback for empty/error states.',
          rationale:
              'Good UX tells beginners what to do next instead of showing blank boxes.',
          estimatedDuration: 'Suggested: 3 short study sessions',
          relatedSkillName: 'Flutter',
          studyHint:
              'Practice `TextEditingController`, `setState`, and empty-state guidance messages.',
          checkpointTask:
              'Build a simple add/filter/delete list that shows a friendly prompt when empty.',
          nextTopicHint:
              'Connect your UI to a real server with Backend APIs & PostgreSQL Basics.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'backend_apis_postgres',
      title: 'Backend APIs & PostgreSQL Basics',
      domainLabel: 'Software Development',
      domain: TechnologyDomain.softwareDevelopment,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Learners ready to understand how servers, authentication, APIs, and databases work together.',
      officialDocsLabel: 'PostgreSQL Official Docs',
      officialDocsUrl: 'https://www.postgresql.org/docs/',
      summary:
          'Understand how servers, REST endpoints, authentication, and relational databases work together.',
      whyRelevant:
          'Nearly every real app stores user data safely in a database behind an authenticated API.',
      matchKeywords: [
        'backend',
        'api',
        'node.js',
        'express',
        'django',
        'fastapi',
        'spring boot',
        'asp.net',
        'postgresql',
        'mysql',
        'mongodb',
        'redis',
        'firebase',
        'sql',
        'go',
        'java',
        'c#',
        'javascript',
        'typescript',
        'rust',
      ],
      targetSkills: ['SQL', 'PostgreSQL', 'Node.js', 'FastAPI'],
      prerequisites: [
        'Basic programming knowledge in any language (Python, JS, Dart, or Java).',
      ],
      whatYouWillLearn: [
        'HTTP methods, status codes, and JSON payloads.',
        'Designing simple normalized tables and writing safe SQL queries.',
        'Input validation, ownership checks, and never exposing secrets.',
        'Debugging failed API requests cleanly with logs.',
      ],
      suggestedNextStep:
          'Design a 2-table schema for notes and tags, then sketch the CRUD API routes.',
      projectIdeaAfter:
          'A personal bookmark API with search, tag filtering, and basic user ownership rules.',
      topics: [
        LearningPathTopic(
          title: 'How HTTP APIs and status codes work',
          objective:
              'Distinguish GET/POST/PUT/DELETE and 200/400/401/404/500 responses.',
          rationale:
              'Knowing status codes lets you diagnose frontend-backend bugs immediately.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'FastAPI',
          studyHint:
              'Read the HTTP overview and status code reference on MDN Web Docs.',
          checkpointTask:
              'Inspect one request in browser DevTools → Network and note its method, status, and Content-Type.',
        ),
        LearningPathTopic(
          title: 'Relational tables and core SQL queries',
          objective:
              'Write SELECT, WHERE, INSERT, UPDATE, and JOIN queries safely.',
          rationale:
              'PostgreSQL and SQL power reliable production apps across industries.',
          estimatedDuration: 'Suggested: 3-4 short study sessions',
          relatedSkillName: 'PostgreSQL',
          studyHint:
              'Study table design and SELECT/JOIN basics in PostgreSQL Official Docs or freeCodeCamp.',
          checkpointTask:
              'Sketch `goals` and `tasks` tables linked by `goal_id`, then write 4 SQL queries on them.',
        ),
        LearningPathTopic(
          title: 'Validation, auth checks, and safe errors',
          objective:
              'Never trust client-sent user IDs or leak internal stack traces.',
          rationale:
              'Security defaults are easier to build from day one than patch later.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Application Security',
          studyHint:
              'Review basic backend validation patterns on GeeksforGeeks and MDN Web Docs.',
          checkpointTask:
              'Write down 3 invalid inputs for one endpoint and the exact safe 400/401 message to return.',
          nextTopicHint:
              'Learn how to deploy your API safely in Cloud & Container Fundamentals.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'cloud_devops_starter',
      title: 'Cloud & Container Fundamentals',
      domainLabel: 'Cloud Computing',
      domain: TechnologyDomain.cloudComputing,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Developers who want to ship apps reliably over HTTPS using containers, env vars, and CI checks.',
      officialDocsLabel: 'Docker Official Docs',
      officialDocsUrl: 'https://docs.docker.com/',
      summary:
          'Learn how code moves from your laptop to a live HTTPS server using Docker, Git, and cloud basics.',
      whyRelevant:
          'Shipping an app reliably requires basic deployment, environment variables, and container concepts.',
      matchKeywords: [
        'cloud',
        'cloud computing',
        'aws',
        'azure',
        'google cloud',
        'docker',
        'kubernetes',
        'ci/cd',
        'terraform',
        'devops',
        'deploy',
      ],
      targetSkills: ['Docker', 'CI/CD', 'AWS', 'Google Cloud'],
      prerequisites: [
        'Comfort running simple terminal commands.',
      ],
      whatYouWillLearn: [
        'How DNS, HTTPS, ports, and environment variables work.',
        'Packaging a simple app inside a clean Dockerfile.',
        'Separating secrets from source code with .gitignore and .env.',
        'Reading server logs and health checks (`/livez`, `/readyz`).',
      ],
      suggestedNextStep:
          'Containerize a small web app locally and test its health endpoint.',
      projectIdeaAfter:
          'A small static + API portfolio app deployed with HTTPS and automated lint checks.',
      topics: [
        LearningPathTopic(
          title: 'Servers, ports, HTTPS, and env vars',
          objective:
              'Explain how a browser reaches a cloud service and why secrets stay in env vars.',
          rationale:
              'Removes mystery around deployment errors and CORS/HTTPS issues.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Google Cloud',
          studyHint:
              'Explore how DNS, TLS/HTTPS, and CORS headers work on MDN Web Docs.',
          checkpointTask:
              'Check one live URL with curl/DevTools and identify its status code and Content-Type.',
        ),
        LearningPathTopic(
          title: 'Docker basics: images and containers',
          objective:
              'Read and write a simple Dockerfile with a clean `.dockerignore`.',
          rationale:
              'Containers keep dev and production environments consistent.',
          estimatedDuration: 'Suggested: 3 short study sessions',
          relatedSkillName: 'Docker',
          studyHint: 'Follow the Get Started guide in Docker Official Docs.',
          checkpointTask:
              'Draft a `.dockerignore` that keeps `.env`, secrets, and local build folders out of images.',
        ),
        LearningPathTopic(
          title: 'Basic CI checks and health monitoring',
          objective:
              'Run automated formatting, static analysis, and unit tests on every push.',
          rationale:
              'Catching broken builds before deploy saves hours of downtime.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'CI/CD',
          studyHint:
              'Review basic CI/CD pipeline stages on freeCodeCamp or GeeksforGeeks.',
          checkpointTask:
              'Create a 3-step pre-deploy checklist: format → analyze → test.',
          nextTopicHint:
              'Strengthen production safety with Cybersecurity & Safe Apps Basics.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'cybersecurity_basics',
      title: 'Cybersecurity & Safe Apps Basics',
      domainLabel: 'Cybersecurity',
      domain: TechnologyDomain.cybersecurity,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Security-curious beginners and app developers who want safer logins, secrets, and APIs.',
      officialDocsLabel: 'OWASP Official Guides',
      officialDocsUrl: 'https://owasp.org/',
      summary:
          'Understand everyday security risks, strong authentication, safe coding habits, and advisories.',
      whyRelevant:
          'Security vulnerabilities appear constantly in public advisories; every builder needs defensive basics.',
      matchKeywords: [
        'cybersecurity',
        'security',
        'network security',
        'ethical hacking',
        'application security',
        'cryptography',
        'cve',
        'vulnerability',
        'auth',
        'passkey',
      ],
      targetSkills: [
        'Application Security',
        'Network Security',
        'Cryptography',
      ],
      prerequisites: [
        'Basic web browsing and app usage familiarity.',
      ],
      whatYouWillLearn: [
        'Common web mistakes (exposed keys, injection, broken access control).',
        'Password hashing, MFA/passkeys, and HTTPS fundamentals.',
        'Reading security advisories (CVEs) to spot what needs updating.',
        'Applying least-privilege checks to API endpoints.',
      ],
      suggestedNextStep:
          'Audit one sample project folder for leaked keys, weak permissions, or missing validation.',
      projectIdeaAfter:
          'A beginner-friendly app security checklist covering auth, secrets, URLs, and input validation.',
      topics: [
        LearningPathTopic(
          title: 'Secrets hygiene and threat basics',
          objective:
              'Spot hardcoded keys, overly permissive access, and unsafe redirects.',
          rationale:
              'Exposed credentials cause a huge share of beginner deployment incidents.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Application Security',
          studyHint:
              'Read the OWASP Top 10 overview and web security basics on MDN Web Docs.',
          checkpointTask:
              'Verify a project’s `.gitignore` excludes `.env`, keystores, and credential files.',
        ),
        LearningPathTopic(
          title: 'Authentication, hashing, and TLS',
          objective:
              'Explain why passwords are never stored in plain text and what HTTPS protects.',
          rationale: 'Forms the backbone of trustworthy login systems.',
          estimatedDuration: 'Suggested: 2-3 short study sessions',
          relatedSkillName: 'Cryptography',
          studyHint:
              'Study hashing vs encryption and JWT/session basics on GeeksforGeeks and MDN.',
          checkpointTask:
              'Write a 3-row table comparing plain text, encryption, and salted hashing.',
        ),
        LearningPathTopic(
          title: 'Reading public security advisories',
          objective:
              'Interpret affected versions, severity, and remediation steps from a real advisory.',
          rationale:
              'Turns real security news into practical upgrade decisions.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Network Security',
          studyHint:
              'Inspect one real advisory in Discover (e.g., UK NCSC) and open its official page.',
          checkpointTask:
              'List affected product, risk summary, and recommended mitigation for one advisory.',
          nextTopicHint:
              'Apply these habits while building Backend APIs & PostgreSQL Basics.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'data_sql_analysis',
      title: 'SQL & Python Data Analysis',
      domainLabel: 'Data Science',
      domain: TechnologyDomain.dataScience,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Students, analysts, and AI beginners who want to turn raw tables into trustworthy answers.',
      officialDocsLabel: 'PostgreSQL Official Docs',
      officialDocsUrl: 'https://www.postgresql.org/docs/',
      summary:
          'Turn raw tables and CSV files into clear answers using SQL queries and Python analysis basics.',
      whyRelevant:
          'Clear data thinking helps product builders, analysts, and ML beginners make grounded decisions.',
      matchKeywords: [
        'data',
        'data science',
        'sql',
        'python data analysis',
        'power bi',
        'tableau',
        'apache spark',
        'analytics',
        'dataset',
      ],
      targetSkills: ['SQL', 'Python Data Analysis', 'Power BI'],
      prerequisites: [
        'Basic spreadsheet comfort (rows, columns, filters).',
      ],
      whatYouWillLearn: [
        'Cleaning missing values and spotting misleading duplicates.',
        'Grouping, filtering, and summarizing data with SQL.',
        'Presenting honest charts without distorting axes or inventing trends.',
      ],
      suggestedNextStep:
          'Take one small CSV dataset and answer 3 concrete questions using SQL or Python.',
      projectIdeaAfter:
          'A clean summary report analyzing a public dataset with documented limitations and missing values.',
      topics: [
        LearningPathTopic(
          title: 'Thinking in tables, filters, and missing data',
          objective:
              'Inspect a dataset for nulls, duplicates, and data types before analyzing.',
          rationale:
              'Dirty inputs silently produce confident but wrong charts.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Python Data Analysis',
          studyHint:
              'Practice data-cleaning concepts with freeCodeCamp data analysis guides and GeeksforGeeks.',
          checkpointTask:
              'Inspect a 10-row CSV and note blank cells, duplicates, and inconsistent formats.',
        ),
        LearningPathTopic(
          title: 'SQL aggregations and grouping',
          objective:
              'Use COUNT, SUM, GROUP BY, and ORDER BY to answer real questions.',
          rationale:
              'SQL remains one of the highest-utility skills across tech roles.',
          estimatedDuration: 'Suggested: 3 short study sessions',
          relatedSkillName: 'SQL',
          studyHint:
              'Follow the SQL tutorial sections in PostgreSQL Official Docs.',
          checkpointTask:
              'Write 3 GROUP BY queries answering concrete counts and totals from a sample table.',
        ),
        LearningPathTopic(
          title: 'Clear charts and honest takeaways',
          objective:
              'Choose readable bar/line charts and explicitly note sample limitations.',
          rationale:
              'Explaining data clearly is what makes analysis useful to teams.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Power BI',
          studyHint:
              'Compare bar, line, and scatter charts and check when averages mislead.',
          checkpointTask:
              'Write 2 verified facts from your dataset and 1 explicit limitation.',
          nextTopicHint:
              'Pair data literacy with Python & Generative AI Foundations.',
        ),
      ],
    ),
    LearningPathTemplate(
      id: 'robotics_emerging_basics',
      title: 'Robotics & Emerging Tech Foundations',
      domainLabel: 'Robotics',
      domain: TechnologyDomain.robotics,
      difficulty: 'Beginner',
      levelRange: 'Beginner → Intermediate',
      whoShouldLearn:
          'Builders curious about sensors, embedded software, automation, and physical AI systems.',
      officialDocsLabel: 'ROS Official Documentation',
      officialDocsUrl: 'https://www.ros.org/',
      summary:
          'Explore how sensors, actuators, microcontrollers, and embedded software connect to the physical world.',
      whyRelevant:
          'Hardware-plus-AI systems are growing fast in manufacturing, automation, and smart devices.',
      matchKeywords: [
        'robotics',
        'robot',
        'emerging',
        'sensor',
        'actuator',
        'c',
        'c++',
        'hardware',
        'embedded',
        'automation',
      ],
      targetSkills: ['C++', 'Python', 'Computer Vision'],
      prerequisites: [
        'Curiosity about physical systems and basic logic.',
      ],
      whatYouWillLearn: [
        'The sense → think → act loop used by robots.',
        'Basic differences between microcontrollers and single-board computers.',
        'Reading technical robotics updates critically without hype.',
      ],
      suggestedNextStep:
          'Map the sensors, controller, and safety checks of one everyday automated device.',
      projectIdeaAfter:
          'A diagram and control-loop spec for a simple line-following or plant-moisture monitor.',
      topics: [
        LearningPathTopic(
          title: 'The sense-think-act loop',
          objective:
              'Break down an automated device into inputs, logic, and outputs.',
          rationale:
              'Every robot, drone, and smart sensor follows this core cycle.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Python',
          studyHint:
              'Review embedded & robotics fundamentals via GeeksforGeeks and ROS Official Documentation.',
          checkpointTask:
              'Draw one feedback loop (sensor → rule → action → safeguard) for an everyday device.',
        ),
        LearningPathTopic(
          title: 'Reading real robotics news critically',
          objective: 'Separate lab demos from reliable real-world deployments.',
          rationale:
              'Robotics demos often hide constraints like lighting, battery, and cost.',
          estimatedDuration: 'Suggested: 2 short study sessions',
          relatedSkillName: 'Computer Vision',
          studyHint:
              'Open one robotics article from Discover and evaluate its operating environment.',
          checkpointTask:
              'List 1 strength and 1 real-world constraint mentioned in the article.',
          nextTopicHint:
              'Explore Python & Generative AI Foundations to build control scripts and perception tools.',
        ),
      ],
    ),
  ];

  /// Hands-on practice tasks linked directly to [learningPaths] topics.
  /// All progress is saved honestly as user-submitted evidence — never faked
  /// as auto-executed or auto-graded code.
  static const List<PracticeActivity> practiceActivities = <PracticeActivity>[
    PracticeActivity(
      id: 'prac_python_json',
      title: 'Clean & summarize a JSON list in Python',
      kind: 'Small coding task',
      relatedTechnology: 'Python',
      difficulty: 'Beginner',
      whatYouPractice:
          'Reading JSON data safely, handling missing keys, and printing readable output.',
      prerequisites: ['Basic Python variables, lists, and functions.'],
      instructions: [
        'Create a list of 4 sample articles in a `.json` file (leave one optional date missing).',
        'Write a short Python script that loads the file and prints each title and source.',
        'If a date is missing, print "Date not listed" instead of crashing.',
        'Save your script link or short summary note as completion evidence.',
      ],
      expectedOutcome:
          'A clean script that parses structured data without KeyError crashes.',
      linkedPathId: 'ai_python_foundations',
      linkedTopicTitle: 'Working with JSON and simple HTTP APIs',
    ),
    PracticeActivity(
      id: 'prac_ai_grounding',
      title: 'Spot hallucinations in an AI summary',
      kind: 'Concept exercise',
      relatedTechnology: 'Generative AI',
      difficulty: 'Beginner',
      whatYouPractice:
          'Grounding AI prompts strictly to source text and verifying factual claims.',
      prerequisites: ['None — works with any article excerpt.'],
      instructions: [
        'Pick one real Technology Update from the Discover tab.',
        'Summarize it in 3 bullet points yourself using ONLY facts stated in the article.',
        'Write one question the article does NOT answer (to mark it clearly as unknown).',
        'Record your 3-bullet summary and unknown question as completion evidence.',
      ],
      expectedOutcome:
          'Clear habit of separating source facts from assumptions or guesses.',
      linkedPathId: 'ai_python_foundations',
      linkedTopicTitle: 'Build a grounded prompt workflow',
    ),
    PracticeActivity(
      id: 'prac_flutter_card',
      title: 'Build a responsive 320px info card in Flutter',
      kind: 'Guided implementation',
      relatedTechnology: 'Flutter',
      difficulty: 'Beginner',
      whatYouPractice:
          'Preventing horizontal overflow using Row, Expanded, Flexible, and Wrap.',
      prerequisites: ['Dart basics and a Flutter project setup.'],
      instructions: [
        'Create a card containing a long title, a status pill badge, and a 2-line description.',
        'Test it at width 320px and 720px so nothing clips or shows yellow/black stripes.',
        'Use Wrap for multiple tag pills instead of a fixed Row.',
        'Paste your widget snippet notes or repository link when done.',
      ],
      expectedOutcome:
          'A reusable card layout that adapts cleanly across phone and desktop widths.',
      linkedPathId: 'flutter_app_builder',
      linkedTopicTitle: 'Responsive Flutter layouts',
    ),
    PracticeActivity(
      id: 'prac_dart_model',
      title: 'Model a null-safe LearningTask class in Dart',
      kind: 'Small coding task',
      relatedTechnology: 'Dart',
      difficulty: 'Beginner',
      whatYouPractice:
          'Typed fields, nullable optional dates, constructors, and helper methods.',
      prerequisites: ['None.'],
      instructions: [
        'Define a Dart class with `title`, `difficulty`, `isDone`, and optional `completedAt`.',
        'Add a `markDone()` method returning an updated copy with a UTC timestamp.',
        'Create 2 instances (one with no date) and print a friendly summary string.',
      ],
      expectedOutcome:
          'A clean immutable Dart model ready to plug into a Flutter screen.',
      linkedPathId: 'flutter_app_builder',
      linkedTopicTitle: 'Dart fundamentals & null safety',
    ),
    PracticeActivity(
      id: 'prac_sql_queries',
      title: 'Design 2 relational tables & write 4 SQL queries',
      kind: 'Technology challenge',
      relatedTechnology: 'PostgreSQL',
      difficulty: 'Beginner',
      whatYouPractice:
          'Primary keys, foreign keys, WHERE filtering, and GROUP BY summaries.',
      prerequisites: ['Basic spreadsheet/table thinking.'],
      instructions: [
        'Sketch two tables: `goals(id, title, status)` and `tasks(id, goal_id, title, done)`.',
        'Write SQL to list all active goals.',
        'Write SQL to count completed vs pending tasks per goal using GROUP BY.',
        'Save your SQL statements or schema notes as completion evidence.',
      ],
      expectedOutcome:
          'Working understanding of linked tables and aggregation queries.',
      linkedPathId: 'backend_apis_postgres',
      linkedTopicTitle: 'Relational tables and core SQL queries',
    ),
    PracticeActivity(
      id: 'prac_api_validation',
      title: 'Write an endpoint error-handling checklist',
      kind: 'Project preparation',
      relatedTechnology: 'FastAPI',
      difficulty: 'Beginner',
      whatYouPractice:
          'Defensive validation, auth ownership checks, and safe error messages.',
      prerequisites: ['Basic HTTP GET/POST understanding.'],
      instructions: [
        'Pick one simple feature (e.g., saving a bookmark URL).',
        'List 3 invalid inputs a user could submit (empty title, bad URL, huge text).',
        'Note the exact HTTP status code (400/401/404) and friendly message for each.',
        'Check that user ID comes from the authenticated session, not the request body.',
      ],
      expectedOutcome:
          'A concrete safety spec you can apply before building any backend endpoint.',
      linkedPathId: 'backend_apis_postgres',
      linkedTopicTitle: 'Validation, auth checks, and safe errors',
    ),
    PracticeActivity(
      id: 'prac_docker_ignore',
      title: 'Audit a project for secrets & write .dockerignore',
      kind: 'Mini practical assignment',
      relatedTechnology: 'Docker',
      difficulty: 'Beginner',
      whatYouPractice:
          'Keeping secrets, build caches, and local databases out of container images.',
      prerequisites: ['Basic folder/terminal familiarity.'],
      instructions: [
        'List files that must NEVER be copied into a Docker image (`.env`, passwords, keystores).',
        'Draft a clean `.dockerignore` covering build outputs, Git history, and secret files.',
        'Explain in 2 lines why passing secrets at runtime beats baking them into images.',
      ],
      expectedOutcome:
          'A safe `.dockerignore` checklist ready for your next deployment.',
      linkedPathId: 'cloud_devops_starter',
      linkedTopicTitle: 'Docker basics: images and containers',
    ),
    PracticeActivity(
      id: 'prac_security_advisory',
      title: 'Break down one real security advisory',
      kind: 'Concept exercise',
      relatedTechnology: 'Application Security',
      difficulty: 'Beginner',
      whatYouPractice:
          'Reading real CVE/advisory notes and extracting practical action steps.',
      prerequisites: ['None.'],
      instructions: [
        'Open a Cybersecurity item in Discover (e.g., UK NCSC Advisories).',
        'Write down: (1) what software is affected, (2) why it matters, (3) recommended fix.',
        'Note anything missing from the excerpt and open the official link to verify.',
      ],
      expectedOutcome:
          'Ability to turn security headlines into concrete remediation steps.',
      linkedPathId: 'cybersecurity_basics',
      linkedTopicTitle: 'Reading public security advisories',
    ),
    PracticeActivity(
      id: 'prac_data_missing',
      title: 'Inspect a CSV for missing values before charting',
      kind: 'Mini practical assignment',
      relatedTechnology: 'SQL',
      difficulty: 'Beginner',
      whatYouPractice:
          'Spotting nulls, duplicates, and writing honest limitations notes.',
      prerequisites: ['Basic table/spreadsheet familiarity.'],
      instructions: [
        'Take any 10-row CSV (e.g., personal study hours or a public sample dataset).',
        'Count blank cells, duplicate rows, and inconsistent date formats.',
        'Write 2 verified facts from the rows and 1 limitation explaining what is missing.',
      ],
      expectedOutcome:
          'A grounded data-quality habit that avoids misleading conclusions.',
      linkedPathId: 'data_sql_analysis',
      linkedTopicTitle: 'Thinking in tables, filters, and missing data',
    ),
    PracticeActivity(
      id: 'prac_robotics_loop',
      title: 'Diagram a sense-think-act loop',
      kind: 'Project preparation',
      relatedTechnology: 'Robotics',
      difficulty: 'Beginner',
      whatYouPractice:
          'Mapping sensors, decision logic, actuators, and failure safety.',
      prerequisites: ['None.'],
      instructions: [
        'Choose one simple system (e.g., smart plant watering or automatic hallway light).',
        'List its sensor input, decision threshold, output actuator, and 1 failure safeguard.',
        'Save your short spec as completion evidence.',
      ],
      expectedOutcome:
          'A clear hardware-software system blueprint before buying parts.',
      linkedPathId: 'robotics_emerging_basics',
      linkedTopicTitle: 'The sense-think-act loop',
    ),
  ];

  /// Deterministically recommends learning paths strictly from actual saved
  /// profile data, skills, goals, roadmaps, and real fetched tech updates.
  /// Never invents trend counts or claims AI generation.
  static List<RecommendedLearningPath> recommendLearningPaths({
    LearnerProfile? profile,
    List<UserSkill> skills = const [],
    List<LearningGoal> goals = const [],
    List<LearningRoadmap> roadmaps = const [],
    List<TechnologyUpdate> updates = const [],
  }) {
    final userTerms = <String>{
      if (profile != null) ...profile.preferredTechDomains.map(_norm),
      if (profile != null) ...profile.areasOfInterest.map(_norm),
      ...skills.map((s) => _norm(s.skillName)),
      ...skills.map((s) => _norm(s.technologyCategory)),
      ...goals.map((g) => _norm(g.category)),
    }..removeWhere((t) => t.isEmpty);

    final skillNamesLower = skills.map((s) => _norm(s.skillName)).toSet();
    final existingTitlesLower = <String>{
      ...roadmaps.map((r) => _norm(r.title)),
      ...goals.map((g) => _norm(g.title)),
    };

    final scored = <RecommendedLearningPath>[];
    for (final path in learningPaths) {
      final matchedInterests = <String>[];
      for (final term in userTerms) {
        final hit =
            _norm(path.domainLabel) == term ||
            path.matchKeywords.any(
              (kw) => kw == term || term.contains(kw) || kw.contains(term),
            );
        if (hit && !matchedInterests.contains(term)) {
          matchedInterests.add(term);
        }
      }

      var liveMatches = 0;
      for (final u in updates) {
        final text = '${u.title} ${u.summary} ${u.tags.join(' ')}'
            .toLowerCase();
        if (u.technologyDomain == path.domain ||
            path.matchKeywords.any(
              (kw) => kw.length >= 3 && text.contains(kw),
            )) {
          liveMatches++;
        }
      }

      final missingSkills = path.targetSkills
          .where((s) => !skillNamesLower.contains(_norm(s)))
          .toList();

      final alreadyStarted = existingTitlesLower.any(
        (t) =>
            t.contains(_norm(path.title)) ||
            _norm(path.title).contains(t) && t.length >= 12,
      );

      final reasons = <String>[];
      if (liveMatches > 0) {
        reasons.add(
          'Appears in $liveMatches of your fetched technology update${liveMatches == 1 ? '' : 's'}.',
        );
      }
      if (matchedInterests.isNotEmpty) {
        final display = matchedInterests.take(2).join(' and ');
        reasons.add('Matches your saved interest in $display.');
      }
      if (missingSkills.isNotEmpty && skills.isNotEmpty) {
        reasons.add(
          'Helps build missing skill${missingSkills.length == 1 ? '' : 's'}: ${missingSkills.take(2).join(', ')}.',
        );
      }
      if (reasons.isEmpty) {
        reasons.add(
          'Beginner-friendly starter path for ${path.domainLabel}. ${path.whyRelevant}',
        );
      }
      if (profile != null) {
        final exp = switch (profile.experienceLevel) {
          ExperienceLevel.beginner => 'beginner',
          ExperienceLevel.intermediate => 'intermediate',
          ExperienceLevel.advanced => 'advanced',
          ExperienceLevel.specialist => 'specialist',
        };
        if (profile.experienceLevel == ExperienceLevel.beginner) {
          reasons.add('Paced for your $exp experience level.');
        } else {
          reasons.add(
            'As an $exp learner, skim familiar basics and focus on checkpoints.',
          );
        }
      }

      scored.add(
        RecommendedLearningPath(
          template: path,
          whySuggested: reasons.join(' '),
          matchedInterestCount: matchedInterests.length,
          matchedLiveUpdateCount: liveMatches,
          alreadyStarted: alreadyStarted,
          missingSkills: missingSkills,
        ),
      );
    }

    scored.sort((a, b) {
      if (a.alreadyStarted != b.alreadyStarted) {
        return a.alreadyStarted ? 1 : -1;
      }
      final intA = a.matchedInterestCount * 3 + a.matchedLiveUpdateCount;
      final intB = b.matchedInterestCount * 3 + b.matchedLiveUpdateCount;
      return intB.compareTo(intA);
    });
    return scored;
  }

  /// Generates grounded answers to the 6 core beginner questions using only
  /// actual saved data (never numeric scores or fake AI phrasing).
  static SixQuestionGuidance buildSixQuestionGuidance({
    LearnerProfile? profile,
    List<UserSkill> skills = const [],
    List<LearningGoal> goals = const [],
    List<LearningRoadmap> roadmaps = const [],
    List<TechnologyUpdate> updates = const [],
    List<GrowthEvidence> completedExercises = const [],
  }) {
    final recs = recommendLearningPaths(
      profile: profile,
      skills: skills,
      goals: goals,
      roadmaps: roadmaps,
      updates: updates,
    );
    final topRec = recs.first;
    final doneTitles = completedExercises.map((e) => _norm(e.title)).toSet();

    final nextPractice = practiceActivities.firstWhere(
      (p) =>
          p.linkedPathId == topRec.template.id &&
          !doneTitles.contains(_norm(p.title)),
      orElse: () => practiceActivities.firstWhere(
        (p) => !doneTitles.contains(_norm(p.title)),
        orElse: () => practiceActivities.first,
      ),
    );

    final relevantUpdate = updates.firstWhere(
      (u) => u.technologyDomain == topRec.template.domain,
      orElse: () => updates.isNotEmpty
          ? updates.first
          : TechnologyUpdate(
              authUserId: 'none',
              title: '',
              summary: '',
              content: '',
              sourceName: '',
              sourceUrl: '',
              normalizedSourceUrl: '',
              discoveredAt: DateTime.now().toUtc(),
              technologyDomain: TechnologyDomain.other,
              tags: const [],
              evidenceStatus: EvidenceStatus.unverified,
              createdAt: DateTime.now().toUtc(),
              updatedAt: DateTime.now().toUtc(),
            ),
    );

    final whatNext = goals.isEmpty
        ? 'Start "${topRec.template.title}" — ${topRec.template.suggestedNextStep}'
        : roadmaps.isEmpty
        ? 'Turn your goal "${goals.first.title}" into a step-by-step roadmap inside Learn.'
        : 'Continue your roadmap "${roadmaps.first.title}" one topic at a time.';

    final missing = topRec.missingSkills.isNotEmpty
        ? '${topRec.missingSkills.first} (not yet listed in your Skills for "${topRec.template.title}").'
        : skills.isEmpty
        ? 'No skills recorded yet — pick 1-3 technologies in Profile or Skills so guidance stays tailored.'
        : 'You have starter skills recorded for this path — focus on saving real practice proof next.';

    final trendText = relevantUpdate.title.isNotEmpty
        ? '"${relevantUpdate.title}" (${relevantUpdate.sourceName}) connects directly to ${topRec.template.domainLabel}.'
        : 'No tech updates fetched yet. Open Discover and tap Check for New Trends to connect live industry updates.';

    return SixQuestionGuidance(
      whatToLearnNext: whatNext,
      whyLearnIt: topRec.whySuggested,
      missingSkill: missing,
      relevantTrend: trendText,
      whatToPracticeNow:
          '${nextPractice.title} (${nextPractice.relatedTechnology} · ${nextPractice.difficulty}).',
      whatToBuildNext: topRec.template.projectIdeaAfter,
    );
  }

  static String _norm(String raw) => raw.trim().toLowerCase();
}
