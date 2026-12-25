import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/skillbridge_ui.dart';

/// Validates that [rawUrl] uses an explicit `http` or `https` scheme with a
/// non-empty host. Rejects `javascript:`, `file:`, `data:`, and malformed URLs.
Uri? parseSafeWebUrl(String rawUrl) {
  final trimmed = rawUrl.trim();
  if (trimmed.isEmpty) return null;
  final uri = Uri.tryParse(trimmed);
  if (uri == null) return null;
  final scheme = uri.scheme.toLowerCase();
  if (scheme != 'https' && scheme != 'http') return null;
  if (uri.host.isEmpty) return null;
  return uri;
}

/// Safely previews a validated external source/resource URL and lets the user
/// copy it to their clipboard without introducing extra launcher plugins or
/// opening unvalidated URI schemes.
Future<void> showSafeUrlDialog(
  BuildContext context, {
  required String title,
  required String rawUrl,
}) async {
  final parsed = parseSafeWebUrl(rawUrl);

  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: SkillBridgePalette.warmPaper,
      title: Text(
        title,
        style: const TextStyle(
          color: SkillBridgePalette.forest,
          fontWeight: FontWeight.w800,
          fontSize: 17,
        ),
      ),
      content: parsed == null
          ? const Text(
              'This link does not use a valid http:// or https:// URL and was blocked for safety.',
              style: TextStyle(color: SkillBridgePalette.errorFg, fontSize: 13),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Domain: ${parsed.host}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: SkillBridgePalette.forest,
                  ),
                ),
                const SizedBox(height: 8),
                SelectableText(
                  parsed.toString(),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: SkillBridgePalette.ink,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Copy the URL to open it in your preferred browser.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: SkillBridgePalette.muted,
                  ),
                ),
              ],
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Close'),
        ),
        if (parsed != null)
          ElevatedButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: parsed.toString()));
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('URL copied to clipboard.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Copy URL'),
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.forest,
              foregroundColor: Colors.white,
            ),
          ),
      ],
    ),
  );
}
