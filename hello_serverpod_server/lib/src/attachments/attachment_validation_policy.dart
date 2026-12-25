import 'dart:typed_data';

/// Pure-Dart validation policy for SkillBridge private file attachments.
///
/// Kept free of Serverpod imports so all filename, MIME, extension, size,
/// path-traversal, and hashing invariants can be tested rapidly with `dart test`.
class AttachmentValidationPolicy {
  const AttachmentValidationPolicy._();

  /// Maximum size for direct Serverpod Cloud Storage uploads (10 MB).
  static const int maxDirectFileSizeBytes = 10 * 1024 * 1024;

  /// Maximum size for inline RPC uploads (256 KB, safely beneath the 512 KB
  /// default `maxRequestSize` limit in Serverpod config).
  static const int maxInlineFileSizeBytes = 256 * 1024;

  static const int maxDescriptionLength = 500;
  static const int maxFileNameLength = 120;

  /// Explicitly permitted file extensions mapped to canonical MIME types.
  static const Map<String, String> allowedExtensionsToMime = <String, String>{
    'pdf': 'application/pdf',
    'png': 'image/png',
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'webp': 'image/webp',
    'txt': 'text/plain',
    'md': 'text/markdown',
    'csv': 'text/csv',
    'json': 'application/json',
  };

  /// Sanitizes a user-supplied filename by stripping path segments, control
  /// characters, and unsafe symbols while preserving a safe extension.
  static String sanitizeFileName(String rawName) {
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) {
      throw const FormatException('File name cannot be empty.');
    }
    if (trimmed.contains('..') ||
        trimmed.contains('/') ||
        trimmed.contains(r'\') ||
        trimmed.contains('\u0000')) {
      throw const FormatException(
        'File name contains disallowed path characters.',
      );
    }

    var safe = trimmed.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
    safe = safe.replaceAll(RegExp(r'_+'), '_');
    if (safe.length > maxFileNameLength) {
      final dotIndex = safe.lastIndexOf('.');
      if (dotIndex > 0) {
        final ext = safe.substring(dotIndex);
        final stemLen = maxFileNameLength - ext.length;
        if (stemLen > 0) {
          safe = '${safe.substring(0, stemLen)}$ext';
        } else {
          safe = safe.substring(0, maxFileNameLength);
        }
      } else {
        safe = safe.substring(0, maxFileNameLength);
      }
    }
    if (safe.isEmpty || safe.startsWith('.')) {
      throw const FormatException('File name must include a valid base name.');
    }
    return safe;
  }

  /// Extracts lowercase extension (without dot) and validates against the
  /// explicit allowlist. If [suppliedMimeType] is provided, checks compatibility.
  static String validateExtensionAndMime({
    required String sanitizedFileName,
    String? suppliedMimeType,
  }) {
    final dotIndex = sanitizedFileName.lastIndexOf('.');
    if (dotIndex <= 0 || dotIndex == sanitizedFileName.length - 1) {
      throw const FormatException(
        'File must have an allowed extension (pdf, png, jpg, jpeg, webp, txt, md, csv, json).',
      );
    }
    final ext = sanitizedFileName.substring(dotIndex + 1).toLowerCase();
    final canonicalMime = allowedExtensionsToMime[ext];
    if (canonicalMime == null) {
      throw FormatException(
        'File type ".$ext" is not permitted. Allowed: ${allowedExtensionsToMime.keys.join(', ')}.',
      );
    }

    if (suppliedMimeType != null && suppliedMimeType.trim().isNotEmpty) {
      final normalized = suppliedMimeType.trim().toLowerCase().split(';').first;
      if (normalized != canonicalMime &&
          normalized != 'application/octet-stream') {
        throw FormatException(
          'Supplied MIME type "$normalized" does not match file extension ".$ext".',
        );
      }
    }
    return canonicalMime;
  }

  /// Validates declared or actual byte length against the requested limit.
  static void validateSizeBytes(int sizeBytes, {required bool inline}) {
    if (sizeBytes <= 0) {
      throw const FormatException('File cannot be empty.');
    }
    final limit = inline ? maxInlineFileSizeBytes : maxDirectFileSizeBytes;
    if (sizeBytes > limit) {
      final limitLabel = inline ? '256 KB' : '10 MB';
      throw FormatException(
        'File exceeds the maximum allowed size ($limitLabel).',
      );
    }
  }

  /// Builds a collision-resistant, strictly user-scoped relative storage path.
  /// Never starts with `/` and never trusts raw user path segments.
  static String buildStoragePath({
    required String authUserId,
    required String entityTypeName,
    required int entityId,
    required String uniqueToken,
    required String sanitizedFileName,
  }) {
    final safeUser = authUserId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '');
    if (safeUser.isEmpty) {
      throw const FormatException('Authenticated user ID is invalid.');
    }
    if (entityId <= 0) {
      throw const FormatException('Target record ID must be positive.');
    }
    final safeToken = uniqueToken.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '');
    if (safeToken.isEmpty) {
      throw const FormatException('Unique upload token cannot be empty.');
    }
    final path =
        'skillbridge/$safeUser/$entityTypeName/$entityId/${safeToken}_$sanitizedFileName';
    if (path.contains('..') || path.startsWith('/')) {
      throw const FormatException('Generated storage path is unsafe.');
    }
    return path;
  }

  /// Verifies that a caller-supplied `storagePath` belongs strictly to
  /// [authUserId] and contains no traversal segments.
  static bool isStoragePathOwnedByUser({
    required String storagePath,
    required String authUserId,
  }) {
    if (storagePath.isEmpty ||
        storagePath.startsWith('/') ||
        storagePath.contains('..') ||
        storagePath.contains(r'\') ||
        storagePath.contains('\u0000')) {
      return false;
    }
    final safeUser = authUserId.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '');
    if (safeUser.isEmpty) return false;
    return storagePath.startsWith('skillbridge/$safeUser/');
  }

  /// Validates optional attachment description.
  static String? sanitizeDescription(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.length > maxDescriptionLength) {
      throw const FormatException(
        'Description must be 500 characters or fewer.',
      );
    }
    return trimmed;
  }

  /// Standard FIPS 180-4 SHA-256 hex digest with zero external packages.
  static String sha256Hex(Uint8List bytes) {
    const k = <int>[
      0x428a2f98,
      0x71374491,
      0xb5c0fbcf,
      0xe9b5dba5,
      0x3956c25b,
      0x59f111f1,
      0x923f82a4,
      0xab1c5ed5,
      0xd807aa98,
      0x12835b01,
      0x243185be,
      0x550c7dc3,
      0x72be5d74,
      0x80deb1fe,
      0x9bdc06a7,
      0xc19bf174,
      0xe49b69c1,
      0xefbe4786,
      0x0fc19dc6,
      0x240ca1cc,
      0x2de92c6f,
      0x4a7484aa,
      0x5cb0a9dc,
      0x76f988da,
      0x983e5152,
      0xa831c66d,
      0xb00327c8,
      0xbf597fc7,
      0xc6e00bf3,
      0xd5a79147,
      0x06ca6351,
      0x14292967,
      0x27b70a85,
      0x2e1b2138,
      0x4d2c6dfc,
      0x53380d13,
      0x650a7354,
      0x766a0abb,
      0x81c2c92e,
      0x92722c85,
      0xa2bfe8a1,
      0xa81a664b,
      0xc24b8b70,
      0xc76c51a3,
      0xd192e819,
      0xd6990624,
      0xf40e3585,
      0x106aa070,
      0x19a4c116,
      0x1e376c08,
      0x2748774c,
      0x34b0bcb5,
      0x391c0cb3,
      0x4ed8aa4a,
      0x5b9cca4f,
      0x682e6ff3,
      0x748f82ee,
      0x78a5636f,
      0x84c87814,
      0x8cc70208,
      0x90befffa,
      0xa4506ceb,
      0xbef9a3f7,
      0xc67178f2,
    ];

    var h0 = 0x6a09e667;
    var h1 = 0xbb67ae85;
    var h2 = 0x3c6ef372;
    var h3 = 0xa54ff53a;
    var h4 = 0x510e527f;
    var h5 = 0x9b05688c;
    var h6 = 0x1f83d9ab;
    var h7 = 0x5be0cd19;

    final bitLen = bytes.length * 8;
    final paddedLen = ((bytes.length + 9 + 63) ~/ 64) * 64;
    final padded = Uint8List(paddedLen);
    padded.setRange(0, bytes.length, bytes);
    padded[bytes.length] = 0x80;

    final bd = ByteData.sublistView(padded);
    bd.setUint64(paddedLen - 8, bitLen, Endian.big);

    final w = Uint32List(64);
    int rotr(int x, int n) => ((x >> n) | (x << (32 - n))) & 0xffffffff;

    for (var offset = 0; offset < paddedLen; offset += 64) {
      for (var i = 0; i < 16; i++) {
        w[i] = bd.getUint32(offset + i * 4, Endian.big);
      }
      for (var i = 16; i < 64; i++) {
        final s0 = rotr(w[i - 15], 7) ^ rotr(w[i - 15], 18) ^ (w[i - 15] >> 3);
        final s1 = rotr(w[i - 2], 17) ^ rotr(w[i - 2], 19) ^ (w[i - 2] >> 10);
        w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & 0xffffffff;
      }

      var a = h0, b = h1, c = h2, d = h3, e = h4, f = h5, g = h6, h = h7;
      for (var i = 0; i < 64; i++) {
        final s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
        final ch = (e & f) ^ ((~e & 0xffffffff) & g);
        final temp1 = (h + s1 + ch + k[i] + w[i]) & 0xffffffff;
        final s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
        final maj = (a & b) ^ (a & c) ^ (b & c);
        final temp2 = (s0 + maj) & 0xffffffff;

        h = g;
        g = f;
        f = e;
        e = (d + temp1) & 0xffffffff;
        d = c;
        c = b;
        b = a;
        a = (temp1 + temp2) & 0xffffffff;
      }

      h0 = (h0 + a) & 0xffffffff;
      h1 = (h1 + b) & 0xffffffff;
      h2 = (h2 + c) & 0xffffffff;
      h3 = (h3 + d) & 0xffffffff;
      h4 = (h4 + e) & 0xffffffff;
      h5 = (h5 + f) & 0xffffffff;
      h6 = (h6 + g) & 0xffffffff;
      h7 = (h7 + h) & 0xffffffff;
    }

    final out = StringBuffer();
    for (final v in [h0, h1, h2, h3, h4, h5, h6, h7]) {
      out.write(v.toRadixString(16).padLeft(8, '0'));
    }
    return out.toString();
  }
}
