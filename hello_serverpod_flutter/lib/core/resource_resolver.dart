import 'package:hello_serverpod_client/hello_serverpod_client.dart';

/// Honest classification of a learning resource.
enum ResourceKind {
  officialDocs,
  tutorial,
  reference,
  practice,
}

extension ResourceKindLabel on ResourceKind {
  String get label => switch (this) {
    ResourceKind.officialDocs => 'Official Documentation',
    ResourceKind.tutorial => 'Tutorial',
    ResourceKind.reference => 'Reference Material',
    ResourceKind.practice => 'Practice & Exercises',
  };

  String get shortLabel => switch (this) {
    ResourceKind.officialDocs => 'Official Docs',
    ResourceKind.tutorial => 'Tutorial',
    ResourceKind.reference => 'Reference',
    ResourceKind.practice => 'Practice',
  };

  ResourceType get toServerType => switch (this) {
    ResourceKind.officialDocs => ResourceType.officialDocumentation,
    ResourceKind.tutorial => ResourceType.tutorial,
    ResourceKind.reference => ResourceType.officialDocumentation,
    ResourceKind.practice => ResourceType.tutorial,
  };
}

/// Topic-specific learning resource returned by [ResourceResolver].
///
/// Honesty rule:
/// - If [isSearchLink] is `false`, [url] is a curated, verified topic URL.
/// - If [isSearchLink] is `true`, [url] is a provider-specific search URL with
///   the exact topic encoded in the query. UI must label it clearly as search
///   results rather than as a verified article.
class ResolvedResource {
  final String title;
  final String provider;
  final String url;
  final String teaches;
  final ResourceKind kind;
  final bool isSearchLink;

  const ResolvedResource({
    required this.title,
    required this.provider,
    required this.url,
    required this.teaches,
    required this.kind,
    this.isSearchLink = false,
  });

  String get badgeLabel => isSearchLink ? 'Search results' : kind.shortLabel;
}

/// Reusable, zero-backend-cost resolver mapping
/// `(technology, topic, provider)` → direct topic-specific resources.
///
/// Never returns bare provider homepages (`geeksforgeeks.org/`,
/// `developer.mozilla.org/`, `freecodecamp.org/`) as primary study links.
class ResourceResolver {
  const ResourceResolver._();

  /// Encodes a topic search query for GeeksforGeeks.
  static String geeksForGeeksSearchUrl(String query) =>
      'https://www.geeksforgeeks.org/?s=${Uri.encodeQueryComponent(query.trim())}';

  /// Encodes a topic search query for MDN Web Docs.
  static String mdnSearchUrl(String query) =>
      'https://developer.mozilla.org/en-US/search?q=${Uri.encodeQueryComponent(query.trim())}';

  /// Encodes a topic search query for freeCodeCamp news/guides.
  static String freeCodeCampSearchUrl(String query) =>
      'https://www.freecodecamp.org/news/search/?query=${Uri.encodeQueryComponent(query.trim())}';

  /// Resolves an ordered, deduplicated list of direct resources for a given
  /// [technology] and [topic] (with optional [roadmapTitle] context).
  static List<ResolvedResource> resolve({
    required String technology,
    required String topic,
    String? roadmapTitle,
  }) {
    final hay = '${technology.trim()} ${topic.trim()} ${roadmapTitle ?? ''}'
        .toLowerCase();
    final queryTopic = _buildCleanQuery(technology, topic);
    final results = <ResolvedResource>[];

    void add(ResolvedResource item) {
      if (results.any((r) => r.url == item.url)) return;
      results.add(item);
    }

    // --- Curated verified official documentation & guides ---
    if (_matchesAny(hay, ['dart', 'null safety'])) {
      add(
        const ResolvedResource(
          title: 'Dart Language Tour',
          provider: 'Dart Official Docs',
          url: 'https://dart.dev/language',
          teaches:
              'Variables, built-in types, operators, control flow, functions, collections, and classes.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Dart Documentation & Guides',
          provider: 'Dart Official Docs',
          url: 'https://dart.dev/guides',
          teaches:
              'Structured guides covering style, libraries, packages, and practical Dart usage.',
          kind: ResourceKind.reference,
        ),
      );
      if (_matchesAny(hay, ['null safety', 'nullable', 'dart'])) {
        add(
          const ResolvedResource(
            title: 'Understanding Sound Null Safety',
            provider: 'Dart Official Docs',
            url: 'https://dart.dev/null-safety',
            teaches:
                'How nullable types (`?`), non-nullable defaults, and safe checks prevent runtime crashes.',
            kind: ResourceKind.reference,
          ),
        );
      }
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on GeeksforGeeks',
          provider: 'GeeksforGeeks',
          url: geeksForGeeksSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for beginner syntax explanations and small Dart examples.',
          kind: ResourceKind.tutorial,
          isSearchLink: true,
        ),
      );
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on freeCodeCamp',
          provider: 'freeCodeCamp',
          url: freeCodeCampSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for beginner Dart walkthroughs and practice exercises.',
          kind: ResourceKind.practice,
          isSearchLink: true,
        ),
      );
    }

    if (_matchesAny(hay, ['flutter', 'widget', 'layout', 'empty state'])) {
      add(
        const ResolvedResource(
          title: 'Flutter Learning Pathway',
          provider: 'Flutter Official Docs',
          url: 'https://docs.flutter.dev/learn',
          teaches:
              'Step-by-step official introduction to building apps with Flutter from the ground up.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Introduction to Flutter UI & Widgets',
          provider: 'Flutter Official Docs',
          url: 'https://docs.flutter.dev/ui',
          teaches:
              'How widgets compose screens, styling, text, rows, columns, and UI hierarchy.',
          kind: ResourceKind.reference,
        ),
      );
      if (_matchesAny(hay, ['layout', 'responsive', 'overflow'])) {
        add(
          const ResolvedResource(
            title: 'Layouts in Flutter',
            provider: 'Flutter Official Docs',
            url: 'https://docs.flutter.dev/ui/layout',
            teaches:
                'Constraints, Row/Column sizing, Expanded/Flexible, scrolling, and responsive design.',
            kind: ResourceKind.tutorial,
          ),
        );
      }
      if (_matchesAny(hay, ['state', 'form', 'interactiv', 'empty state'])) {
        add(
          const ResolvedResource(
            title: 'Adding Interactivity & State',
            provider: 'Flutter Official Docs',
            url: 'https://docs.flutter.dev/ui/interactivity',
            teaches:
                'Stateful widgets, user input, taps, validation feedback, and dynamic updates.',
            kind: ResourceKind.tutorial,
          ),
        );
      }
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on GeeksforGeeks',
          provider: 'GeeksforGeeks',
          url: geeksForGeeksSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for Flutter widget guides and layout examples.',
          kind: ResourceKind.tutorial,
          isSearchLink: true,
        ),
      );
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on freeCodeCamp',
          provider: 'freeCodeCamp',
          url: freeCodeCampSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for hands-on Flutter beginner projects and exercises.',
          kind: ResourceKind.practice,
          isSearchLink: true,
        ),
      );
    }

    if (_matchesAny(hay, [
      'python',
      'llm',
      'generative ai',
      'prompt',
      'machine learning',
    ])) {
      add(
        const ResolvedResource(
          title: 'The Python Tutorial (Official)',
          provider: 'Python Official Docs',
          url: 'https://docs.python.org/3/tutorial/',
          teaches:
              'Official beginner-to-intermediate walkthrough of Python syntax, flow control, and functions.',
          kind: ResourceKind.officialDocs,
        ),
      );
      if (_matchesAny(hay, ['list', 'dict', 'variable', 'data structure'])) {
        add(
          const ResolvedResource(
            title: 'Python Data Structures',
            provider: 'Python Official Docs',
            url: 'https://docs.python.org/3/tutorial/datastructures.html',
            teaches:
                'Lists, tuples, sets, dictionaries, and looping techniques with clear examples.',
            kind: ResourceKind.reference,
          ),
        );
      }
      if (_matchesAny(hay, ['json', 'api', 'http', 'error'])) {
        add(
          const ResolvedResource(
            title: 'Python json Module Reference',
            provider: 'Python Official Docs',
            url: 'https://docs.python.org/3/library/json.html',
            teaches:
                'Encoding and decoding JSON safely using `json.loads`, `json.dumps`, and file loaders.',
            kind: ResourceKind.reference,
          ),
        );
        add(
          const ResolvedResource(
            title: 'Python Errors and Exceptions',
            provider: 'Python Official Docs',
            url: 'https://docs.python.org/3/tutorial/errors.html',
            teaches:
                'Handling missing keys, invalid data, and network/file errors gracefully.',
            kind: ResourceKind.tutorial,
          ),
        );
      }
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on GeeksforGeeks',
          provider: 'GeeksforGeeks',
          url: geeksForGeeksSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for step-by-step Python examples and common pitfalls.',
          kind: ResourceKind.tutorial,
          isSearchLink: true,
        ),
      );
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on freeCodeCamp',
          provider: 'freeCodeCamp',
          url: freeCodeCampSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for beginner Python or AI walkthroughs and practice tasks.',
          kind: ResourceKind.practice,
          isSearchLink: true,
        ),
      );
    }

    if (_matchesAny(hay, ['javascript', 'js', 'node'])) {
      add(
        const ResolvedResource(
          title: 'MDN JavaScript Guide',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide',
          teaches:
              'Core JavaScript syntax, types, functions, loops, objects, and asynchronous programming.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'JavaScript Algorithms & Data Structures',
          provider: 'freeCodeCamp',
          url:
              'https://www.freecodecamp.org/learn/javascript-algorithms-and-data-structures-v8/',
          teaches:
              'Guided interactive JavaScript curriculum with progressive coding challenges.',
          kind: ResourceKind.practice,
        ),
      );
    }

    if (_matchesAny(hay, ['react'])) {
      add(
        const ResolvedResource(
          title: 'React Official Learn Guide',
          provider: 'React Official Docs',
          url: 'https://react.dev/learn',
          teaches:
              'Components, props, state, rendering lists, and modern interactive React fundamentals.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Thinking in React',
          provider: 'React Official Docs',
          url: 'https://react.dev/learn/thinking-in-react',
          teaches:
              'Breaking a screen into reusable components and deciding where state belongs.',
          kind: ResourceKind.tutorial,
        ),
      );
      add(
        const ResolvedResource(
          title: 'MDN JavaScript Guide (Prerequisite)',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide',
          teaches:
              'Essential JS array methods, destructuring, and modules needed to read React code.',
          kind: ResourceKind.reference,
        ),
      );
    }

    if (_matchesAny(hay, ['http', 'api', 'rest', 'status code', 'json'])) {
      add(
        const ResolvedResource(
          title: 'An Overview of HTTP',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/HTTP/Overview',
          teaches:
              'How clients and servers communicate with requests, headers, methods, and responses.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'HTTP Response Status Codes',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/HTTP/Status',
          teaches:
              'Clear reference for 2xx success, 4xx client errors, and 5xx server errors.',
          kind: ResourceKind.reference,
        ),
      );
      if (_matchesAny(hay, ['json'])) {
        add(
          const ResolvedResource(
            title: 'Working with JSON',
            provider: 'MDN Web Docs',
            url:
                'https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Scripting/JSON',
            teaches:
                'Structured JSON syntax, nested objects/arrays, and parsing safely.',
            kind: ResourceKind.tutorial,
          ),
        );
      }
    }

    if (_matchesAny(hay, [
      'sql',
      'postgresql',
      'postgres',
      'relational',
      'database',
      'csv',
      'table',
      'aggregat',
    ])) {
      add(
        const ResolvedResource(
          title: 'PostgreSQL Official Tutorial',
          provider: 'PostgreSQL Official Docs',
          url: 'https://www.postgresql.org/docs/current/tutorial.html',
          teaches:
              'Official introduction to creating tables, inserting rows, querying, and relational modeling.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Querying a Table (SELECT & WHERE)',
          provider: 'PostgreSQL Official Docs',
          url: 'https://www.postgresql.org/docs/current/tutorial-select.html',
          teaches:
              'Filtering rows, ordering results, and projecting columns cleanly.',
          kind: ResourceKind.reference,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Joins Between Tables',
          provider: 'PostgreSQL Official Docs',
          url: 'https://www.postgresql.org/docs/current/tutorial-join.html',
          teaches:
              'Connecting related tables using foreign keys without duplicating data.',
          kind: ResourceKind.tutorial,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Aggregate Functions (GROUP BY)',
          provider: 'PostgreSQL Official Docs',
          url: 'https://www.postgresql.org/docs/current/tutorial-agg.html',
          teaches:
              'Summarizing rows with COUNT, SUM, AVG, and GROUP BY accurately.',
          kind: ResourceKind.tutorial,
        ),
      );
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on GeeksforGeeks',
          provider: 'GeeksforGeeks',
          url: geeksForGeeksSearchUrl(queryTopic),
          teaches:
              'Topic-specific search results for SQL query walkthroughs and practice questions.',
          kind: ResourceKind.practice,
          isSearchLink: true,
        ),
      );
    }

    if (_matchesAny(hay, ['docker', 'container', 'dockerfile'])) {
      add(
        const ResolvedResource(
          title: 'Docker Get Started Guide',
          provider: 'Docker Official Docs',
          url: 'https://docs.docker.com/get-started/',
          teaches:
              'Images, containers, volumes, and running reproducible apps locally.',
          kind: ResourceKind.officialDocs,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Dockerfile Reference',
          provider: 'Docker Official Docs',
          url: 'https://docs.docker.com/reference/dockerfile/',
          teaches:
              'Core Dockerfile instructions (`FROM`, `COPY`, `RUN`, `CMD`) and best practices.',
          kind: ResourceKind.reference,
        ),
      );
    }

    if (_matchesAny(hay, [
      'https',
      'tls',
      'cors',
      'dns',
      'cloud',
      'server',
      'env var',
    ])) {
      add(
        const ResolvedResource(
          title: 'HTTPS Glossary & Fundamentals',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Glossary/HTTPS',
          teaches:
              'How encrypted connections protect data between browsers and servers.',
          kind: ResourceKind.reference,
        ),
      );
      add(
        const ResolvedResource(
          title: 'Cross-Origin Resource Sharing (CORS)',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS',
          teaches:
              'Why browsers enforce origin rules and how APIs permit safe requests.',
          kind: ResourceKind.tutorial,
        ),
      );
    }

    if (_matchesAny(hay, [
      'security',
      'secret',
      'owasp',
      'hashing',
      'auth',
      'cryptography',
      'advisory',
      'cve',
      'validation',
    ])) {
      add(
        const ResolvedResource(
          title: 'OWASP Top 10 Web Risks',
          provider: 'OWASP Official Guides',
          url: 'https://owasp.org/www-project-top-ten/',
          teaches:
              'The most common real-world application security mistakes and how teams avoid them.',
          kind: ResourceKind.officialDocs,
        ),
      );
      if (_matchesAny(hay, ['secret', 'key', 'env', 'hygiene'])) {
        add(
          const ResolvedResource(
            title: 'OWASP Secrets Management Cheat Sheet',
            provider: 'OWASP Official Guides',
            url:
                'https://cheatsheetseries.owasp.org/cheatsheets/Secrets_Management_Cheat_Sheet.html',
            teaches:
                'Keeping API keys, tokens, and credentials out of source control and client apps.',
            kind: ResourceKind.reference,
          ),
        );
      }
      if (_matchesAny(hay, ['auth', 'hash', 'password', 'login'])) {
        add(
          const ResolvedResource(
            title: 'OWASP Authentication Cheat Sheet',
            provider: 'OWASP Official Guides',
            url:
                'https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html',
            teaches:
                'Safe login design, password hashing basics, and session security habits.',
            kind: ResourceKind.reference,
          ),
        );
      }
      add(
        const ResolvedResource(
          title: 'MDN Web Security Hub',
          provider: 'MDN Web Docs',
          url: 'https://developer.mozilla.org/en-US/docs/Web/Security',
          teaches:
              'Practical guides to HTTPS, cookies, content security, and safe browser defaults.',
          kind: ResourceKind.tutorial,
        ),
      );
    }

    if (_matchesAny(hay, ['robot', 'ros', 'sensor', 'actuator', 'embedded'])) {
      add(
        const ResolvedResource(
          title: 'ROS Documentation',
          provider: 'ROS Official Docs',
          url: 'https://docs.ros.org/',
          teaches:
              'Official concepts behind robot software nodes, sensors, and control pipelines.',
          kind: ResourceKind.officialDocs,
        ),
      );
    }

    // Ensure every topic always has direct, clearly labeled search links across
    // our trusted providers when curated links don't already cover them.
    final hasGfg = results.any((r) => r.provider == 'GeeksforGeeks');
    final hasFcc = results.any((r) => r.provider == 'freeCodeCamp');
    final hasMdn = results.any((r) => r.provider == 'MDN Web Docs');

    if (!hasGfg) {
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on GeeksforGeeks',
          provider: 'GeeksforGeeks',
          url: geeksForGeeksSearchUrl(queryTopic),
          teaches:
              'Search results for beginner explanations, syntax notes, and practice problems on this topic.',
          kind: ResourceKind.tutorial,
          isSearchLink: true,
        ),
      );
    }
    if (!hasFcc) {
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on freeCodeCamp',
          provider: 'freeCodeCamp',
          url: freeCodeCampSearchUrl(queryTopic),
          teaches:
              'Search results for free hands-on walkthroughs, articles, and practice projects.',
          kind: ResourceKind.practice,
          isSearchLink: true,
        ),
      );
    }
    if (!hasMdn &&
        _matchesAny(hay, [
          'web',
          'html',
          'css',
          'http',
          'api',
          'json',
          'security',
          'browser',
          'javascript',
          'typescript',
          'frontend',
        ])) {
      add(
        ResolvedResource(
          title: 'Search "$queryTopic" on MDN Web Docs',
          provider: 'MDN Web Docs',
          url: mdnSearchUrl(queryTopic),
          teaches:
              'Search results for web standards, browser behavior, and API reference pages.',
          kind: ResourceKind.reference,
          isSearchLink: true,
        ),
      );
    }

    return results;
  }

  /// Resolves 4 concise topic-specific resources for a learning path preview
  /// (never returning bare homepages as primary links).
  static List<ResolvedResource> resolveForPath({
    required String pathTitle,
    required String domainLabel,
    required String officialDocsLabel,
    required String officialDocsUrl,
  }) {
    final curated = resolve(
      technology: domainLabel,
      topic: pathTitle,
      roadmapTitle: pathTitle,
    );
    final out = <ResolvedResource>[];
    if (officialDocsUrl.trim().isNotEmpty) {
      out.add(
        ResolvedResource(
          title: officialDocsLabel,
          provider: officialDocsLabel,
          url: officialDocsUrl,
          teaches: 'Official documentation for tools covered in $pathTitle.',
          kind: ResourceKind.officialDocs,
        ),
      );
    }
    for (final item in curated) {
      if (out.any((r) => r.url == item.url)) continue;
      if (out.length >= 4) break;
      out.add(item);
    }
    // Always include direct GeeksforGeeks & freeCodeCamp topic searches if fewer than 4
    final gfg = ResolvedResource(
      title: 'Search "$pathTitle" on GeeksforGeeks',
      provider: 'GeeksforGeeks',
      url: geeksForGeeksSearchUrl(pathTitle),
      teaches: 'Topic-specific tutorials and syntax examples.',
      kind: ResourceKind.tutorial,
      isSearchLink: true,
    );
    final fcc = ResolvedResource(
      title: 'Search "$pathTitle" on freeCodeCamp',
      provider: 'freeCodeCamp',
      url: freeCodeCampSearchUrl(pathTitle),
      teaches: 'Topic-specific free guides and hands-on practice.',
      kind: ResourceKind.practice,
      isSearchLink: true,
    );
    if (!out.any((r) => r.provider == 'GeeksforGeeks')) out.add(gfg);
    if (!out.any((r) => r.provider == 'freeCodeCamp')) out.add(fcc);
    return out;
  }

  static Map<ResourceKind, List<ResolvedResource>> groupByKind(
    List<ResolvedResource> resources,
  ) {
    final map = <ResourceKind, List<ResolvedResource>>{};
    for (final kind in ResourceKind.values) {
      final bucket = resources.where((r) => r.kind == kind).toList();
      if (bucket.isNotEmpty) map[kind] = bucket;
    }
    return map;
  }

  static String _buildCleanQuery(String technology, String topic) {
    final tech = technology.trim();
    final t = topic.trim();
    if (tech.isEmpty) return t.isEmpty ? 'programming fundamentals' : t;
    if (t.isEmpty) return tech;
    if (t.toLowerCase().contains(tech.toLowerCase())) return t;
    return '$tech $t';
  }

  static bool _matchesAny(String hay, List<String> needles) =>
      needles.any(hay.contains);
}
