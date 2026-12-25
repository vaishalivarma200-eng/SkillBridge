import '../generated/protocol.dart';

/// Validates and canonicalizes source URLs for deterministic duplicate checks.
class TechnologyUrlUtils {
  const TechnologyUrlUtils._();

  static const int maxUrlLength = 2048;

  static const Set<String> _trackingParams = {
    'fbclid',
    'gclid',
    'mc_cid',
    'mc_eid',
    'ref',
    'ref_src',
  };

  /// Validates that [rawUrl] is an absolute `http` or `https` URL with a host,
  /// returning the trimmed original URL and its canonical [normalizedUrl].
  static ({String sourceUrl, String normalizedUrl}) validateAndNormalize(
    String rawUrl, {
    String field = 'sourceUrl',
  }) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field cannot be empty.',
        field: field,
        retryable: false,
      );
    }
    if (trimmed.length > maxUrlLength) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be $maxUrlLength characters or fewer.',
        field: field,
        retryable: false,
      );
    }

    final uri = Uri.tryParse(trimmed);
    if (uri == null ||
        !uri.hasScheme ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        !uri.hasAuthority ||
        uri.host.trim().isEmpty) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'The $field field must be a valid http or https URL.',
        field: field,
        retryable: false,
      );
    }

    final scheme = uri.scheme.toLowerCase();
    final host = uri.host.toLowerCase();
    final defaultPort = scheme == 'https' ? 443 : 80;
    final includePort = uri.hasPort && uri.port != defaultPort;

    var path = uri.path;
    if (path.length > 1 && path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }

    // Filter out tracking parameters and sort remaining pairs deterministically.
    final filteredEntries = uri.queryParametersAll.entries.where((entry) {
      final key = entry.key.toLowerCase();
      return !key.startsWith('utm_') && !_trackingParams.contains(key);
    }).toList()..sort((a, b) => a.key.compareTo(b.key));

    final queryMap = <String, List<String>>{};
    for (final entry in filteredEntries) {
      final sortedValues = List<String>.from(entry.value)..sort();
      queryMap[entry.key] = sortedValues;
    }

    final normalizedUri = Uri(
      scheme: scheme,
      host: host,
      port: includePort ? uri.port : null,
      path: path,
      queryParameters: queryMap.isEmpty ? null : queryMap,
    );

    return (
      sourceUrl: trimmed,
      normalizedUrl: normalizedUri.toString(),
    );
  }
}
