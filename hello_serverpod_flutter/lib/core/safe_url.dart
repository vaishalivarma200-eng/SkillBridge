import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/skillbridge_ui.dart';
import 'open_url_helper.dart';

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

/// Opens a validated external `http://` or `https://` resource directly in a
/// new browser tab on Web, or presents the preview-and-copy dialog on mobile
/// and desktop platforms where no URL-launcher plugin is bundled.
///
/// Returns `true` if a valid URL was opened or presented to the learner.
Future<bool> openSafeResourceUrl(
  BuildContext context, {
  required String title,
  required String rawUrl,
  bool preferDirectOpen = true,
}) async {
  final parsed = parseSafeWebUrl(rawUrl);
  if (parsed == null) {
    await showSafeUrlDialog(context, title: title, rawUrl: rawUrl);
    return false;
  }

  if (preferDirectOpen && openExternalWebUrl(parsed.toString())) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Opened $title in a new tab.'),
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'Copy URL',
            onPressed: () {
              Clipboard.setData(ClipboardData(text: parsed.toString()));
            },
          ),
        ),
      );
    }
    return true;
  }

  await showSafeUrlDialog(context, title: title, rawUrl: rawUrl);
  return true;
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
        style: SkillBridgeType.heading(size: 18),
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
                  'Open this link in your browser or copy it to save for later.',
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
