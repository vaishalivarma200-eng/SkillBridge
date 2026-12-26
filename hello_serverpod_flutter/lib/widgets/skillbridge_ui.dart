import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shared SkillBridge botanical-editorial palette.
///
/// Preserves the recognizable warm linen canvas and deep forest green anchor
/// while shifting away from harsh stark-white boxes toward quiet paper surfaces,
/// hairline rules, and restrained natural ochre/terracotta accents.
class SkillBridgePalette {
  const SkillBridgePalette._();

  static const forest = Color(0xFF1F4434);
  static const deepForest = Color(0xFF183529);
  static const sage = Color(0xFF3D634B);
  static const olive = Color(0xFF5A6848);
  static const sand = Color(0xFF8C7346);
  static const ochre = Color(0xFF9A7130);
  static const terracotta = Color(0xFF8F4B32);
  static const linen = Color(0xFFF4F1E8);
  static const warmPaper = Color(0xFFFAF8F2);
  static const purePaper = Color(0xFFFFFDF9);
  static const softSage = Color(0xFFE7EDE4);
  static const border = Color(0xFFDDD7C8);
  static const rule = Color(0xFFD6CEBD);
  static const muted = Color(0xFF66655B);
  static const ink = Color(0xFF1F2D26);
  static const codeBg = Color(0xFF192822);
  static const codeFg = Color(0xFFE6EDE7);
  static const errorBg = Color(0xFFF8E7E4);
  static const errorFg = Color(0xFF7B2B22);
  static const amberBg = Color(0xFFF3EAD5);
  static const amberFg = Color(0xFF72511B);
}

/// Shared SkillBridge typography helper restored to the app's original
/// Material 3 system font family (no custom Google Fonts overrides).
///
/// Matches the original weights, sizes, and compact line heights across all
/// screens while preserving the new layouts and code-block formatting.
class SkillBridgeType {
  const SkillBridgeType._();

  static TextStyle display({
    double size = 28,
    Color color = SkillBridgePalette.forest,
    FontWeight weight = FontWeight.w800,
    double height = 1.12,
    double letterSpacing = 0.0,
  }) => TextStyle(
    fontSize: size,
    color: color,
    fontWeight: weight,
    height: height,
    letterSpacing: letterSpacing,
  );

  static TextStyle heading({
    double size = 19,
    Color color = SkillBridgePalette.forest,
    FontWeight weight = FontWeight.w800,
    double height = 1.24,
    double letterSpacing = 0.0,
  }) => TextStyle(
    fontSize: size,
    color: color,
    fontWeight: weight,
    height: height,
    letterSpacing: letterSpacing,
  );

  static TextStyle eyebrow({
    double size = 10.5,
    Color color = SkillBridgePalette.muted,
    FontWeight weight = FontWeight.w800,
    double letterSpacing = 1.15,
  }) => TextStyle(
    fontSize: size,
    color: color,
    fontWeight: weight,
    letterSpacing: letterSpacing,
  );

  static TextStyle body({
    double size = 13.5,
    Color color = SkillBridgePalette.ink,
    FontWeight weight = FontWeight.w400,
    double height = 1.45,
  }) => TextStyle(
    fontSize: size,
    color: color,
    fontWeight: weight,
    height: height,
  );

  static TextStyle label({
    double size = 12.5,
    Color color = SkillBridgePalette.forest,
    FontWeight weight = FontWeight.w700,
    double height = 1.3,
  }) => TextStyle(
    fontSize: size,
    color: color,
    fontWeight: weight,
    height: height,
  );

  static TextStyle mono({
    double size = 12.5,
    Color color = SkillBridgePalette.codeFg,
    double height = 1.48,
  }) => TextStyle(
    fontFamily: 'monospace',
    fontSize: size,
    color: color,
    height: height,
  );

  static TextTheme buildTextTheme() {
    return Typography.material2021().black.copyWith(
      displayLarge: display(size: 32),
      displayMedium: display(size: 28),
      displaySmall: display(size: 24),
      headlineMedium: heading(size: 21),
      headlineSmall: heading(size: 19),
      titleLarge: heading(size: 18),
      titleMedium: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: SkillBridgePalette.ink,
      ),
      bodyLarge: body(size: 14),
      bodyMedium: body(size: 13.5),
      bodySmall: body(size: 12, color: SkillBridgePalette.muted, height: 1.4),
      labelLarge: label(size: 13, weight: FontWeight.w700),
      labelMedium: label(size: 11.5),
      labelSmall: eyebrow(size: 10.5),
    );
  }
}

/// Editorial section header with tracked eyebrow kicker, serif title, optional
/// trailing action, and crisp horizontal rule. Replaces boxed section headers.
class SkillBridgeSectionHeader extends StatelessWidget {
  final String? eyebrow;
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool showRule;

  const SkillBridgeSectionHeader({
    super.key,
    this.eyebrow,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.showRule = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (eyebrow != null && eyebrow!.isNotEmpty) ...[
                    Text(
                      eyebrow!.toUpperCase(),
                      style: SkillBridgeType.eyebrow(
                        color: SkillBridgePalette.sage,
                      ),
                    ),
                    const SizedBox(height: 3),
                  ],
                  Text(
                    title,
                    style: SkillBridgeType.heading(size: 22),
                  ),
                ],
              ),
            ),
            if (actionLabel != null && onAction != null)
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: SkillBridgePalette.forest,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: onAction,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      actionLabel!,
                      style: SkillBridgeType.label(
                        size: 12.5,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(Icons.arrow_forward, size: 14),
                  ],
                ),
              ),
          ],
        ),
        if (showRule) ...[
          const SizedBox(height: 10),
          const Divider(
            height: 1,
            thickness: 1,
            color: SkillBridgePalette.rule,
          ),
        ],
      ],
    );
  }
}

/// Thin, honest architectural progress rail (`done of total`).
/// Never renders arbitrary AI percentages.
class SkillBridgeProgressRail extends StatelessWidget {
  final int completed;
  final int total;
  final String label;
  final Color? fillColor;

  const SkillBridgeProgressRail({
    super.key,
    required this.completed,
    required this.total,
    required this.label,
    this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    final safeTotal = total <= 0 ? 1 : total;
    final ratio = (completed / safeTotal).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: SkillBridgeType.label(
                  size: 11.5,
                  color: SkillBridgePalette.muted,
                  weight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$completed / $total',
              style: SkillBridgeType.mono(
                size: 11.2,
                color: SkillBridgePalette.forest,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Container(
            height: 4,
            width: double.infinity,
            color: SkillBridgePalette.border,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: ratio,
              child: Container(
                color: fillColor ?? SkillBridgePalette.forest,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Botanical dark-slate code example block with language header and copy action.
class SkillBridgeCodeBlock extends StatelessWidget {
  final String code;
  final String language;
  final String? caption;

  const SkillBridgeCodeBlock({
    super.key,
    required this.code,
    required this.language,
    this.caption,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: SkillBridgePalette.codeBg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(14, 8, 8, 6),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      language.toUpperCase(),
                      style: SkillBridgeType.eyebrow(
                        size: 9.8,
                        color: const Color(0xFFAEC0B4),
                        letterSpacing: 1.4,
                      ),
                    ),
                    const Spacer(),
                    InkWell(
                      borderRadius: BorderRadius.circular(4),
                      onTap: () {
                        Clipboard.setData(ClipboardData(text: code));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Example copied.'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.copy_rounded,
                              size: 13,
                              color: Color(0xFFC5D5CA),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Copy',
                              style: SkillBridgeType.label(
                                size: 11,
                                color: const Color(0xFFC5D5CA),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(14),
                child: SelectableText(
                  code,
                  style: SkillBridgeType.mono(size: 12.6),
                ),
              ),
            ],
          ),
        ),
        if (caption != null && caption!.trim().isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(
            caption!,
            style: SkillBridgeType.body(
              size: 12.2,
              color: SkillBridgePalette.muted,
              height: 1.42,
            ),
          ),
        ],
      ],
    );
  }
}

/// Reusable understated status/feedback strip with editorial left accent rule.
class SkillBridgeBanner extends StatelessWidget {
  final String message;
  final bool isError;
  final VoidCallback? onDismiss;

  const SkillBridgeBanner({
    super.key,
    required this.message,
    this.isError = false,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isError
        ? SkillBridgePalette.errorBg
        : SkillBridgePalette.softSage;
    final fg = isError ? SkillBridgePalette.errorFg : SkillBridgePalette.forest;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      decoration: BoxDecoration(
        color: bg,
        border: Border(
          left: BorderSide(color: fg, width: 3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            size: 17,
            color: fg,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: SkillBridgeType.body(
                size: 12.6,
                color: fg,
                height: 1.38,
              ),
            ),
          ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              icon: Icon(Icons.close, size: 16, color: fg),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}

/// Restrained typographic badge used sparingly for honest status/provenance.
class SkillBridgePill extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  const SkillBridgePill({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: foreground),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: SkillBridgeType.label(
                size: 10.8,
                color: foreground,
                weight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Editorial empty state with calm spacing, serif headline, and single CTA.
class SkillBridgeEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SkillBridgeEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: SkillBridgePalette.rule),
                ),
                child: Icon(icon, size: 22, color: SkillBridgePalette.sage),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: SkillBridgeType.heading(size: 21),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: SkillBridgeType.body(
                  size: 13.5,
                  color: SkillBridgePalette.muted,
                  height: 1.52,
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: onAction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SkillBridgePalette.forest,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    actionLabel!,
                    style: SkillBridgeType.label(
                      size: 13,
                      color: Colors.white,
                      weight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Safe error state with editorial typography and retry action.
class SkillBridgeErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const SkillBridgeErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_outlined,
                size: 32,
                color: SkillBridgePalette.terracotta,
              ),
              const SizedBox(height: 12),
              Text(
                'Could not load right now',
                style: SkillBridgeType.heading(size: 19),
              ),
              const SizedBox(height: 6),
              Text(
                message,
                textAlign: TextAlign.center,
                style: SkillBridgeType.body(
                  size: 13.5,
                  color: SkillBridgePalette.muted,
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: 17),
                label: const Text('Try again'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: SkillBridgePalette.forest,
                  side: const BorderSide(color: SkillBridgePalette.rule),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
