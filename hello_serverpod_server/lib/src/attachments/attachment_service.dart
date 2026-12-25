import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'attachment_validation_policy.dart';

/// Manages private SkillBridge attachments using Serverpod's configured
/// `'private'` [CloudStorage] (Serverpod Cloud Storage in production, with
/// [DatabaseCloudStorage] fallback locally).
///
/// Guarantees:
/// - Strict ownership verification on both the linked record and attachment row.
/// - Never exposes private files via `'public'` storage.
/// - Validates filename, extension, MIME compatibility, and file size.
/// - Stores only metadata in `attachment_record`, never raw binary blobs.
/// - Cleans up uploaded blobs on DB failure to avoid orphaned storage objects.
class AttachmentService {
  static const String privateStorageId = 'private';
  static const Duration uploadTicketValidity = Duration(minutes: 10);

  const AttachmentService();

  /// Issues a short-lived Serverpod direct-upload ticket for files up to 10 MB.
  Future<AttachmentUploadTicket> requestDirectUpload(
    Session session, {
    required String authUserId,
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required int declaredSizeBytes,
  }) async {
    await _assertEntityOwned(session, authUserId, entityType, entityId);

    final sanitized = _wrapFormat(
      () => AttachmentValidationPolicy.sanitizeFileName(fileName),
    );
    final canonicalMime = _wrapFormat(
      () => AttachmentValidationPolicy.validateExtensionAndMime(
        sanitizedFileName: sanitized,
        suppliedMimeType: mimeType,
      ),
    );
    _wrapFormat(
      () => AttachmentValidationPolicy.validateSizeBytes(
        declaredSizeBytes,
        inline: false,
      ),
    );

    final uniqueToken = const Uuid().v4().replaceAll('-', '').substring(0, 12);
    final storagePath = _wrapFormat(
      () => AttachmentValidationPolicy.buildStoragePath(
        authUserId: authUserId,
        entityTypeName: entityType.name,
        entityId: entityId,
        uniqueToken: uniqueToken,
        sanitizedFileName: sanitized,
      ),
    );

    final uploadDescription = await session.storage.createUploadDescription(
      storageId: privateStorageId,
      path: storagePath,
      options: UploadOptions(
        expirationDuration: uploadTicketValidity,
        maxFileSize: AttachmentValidationPolicy.maxDirectFileSizeBytes,
        contentLength: declaredSizeBytes,
        preventOverwrite: true,
      ),
    );

    return AttachmentUploadTicket(
      storagePath: storagePath,
      uploadDescription: uploadDescription,
      sanitizedFileName: sanitized,
      mimeType: canonicalMime,
      maxFileSizeBytes: AttachmentValidationPolicy.maxDirectFileSizeBytes,
      expiresAt: DateTime.now().toUtc().add(uploadTicketValidity),
    );
  }

  /// Verifies a completed direct upload in Serverpod `'private'` storage and
  /// atomically records its metadata row in PostgreSQL.
  Future<AttachmentRecord> confirmDirectUpload(
    Session session, {
    required String authUserId,
    required String storagePath,
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    String? mimeType,
    String? description,
  }) async {
    if (!AttachmentValidationPolicy.isStoragePathOwnedByUser(
      storagePath: storagePath,
      authUserId: authUserId,
    )) {
      throw SkillBridgeException(
        code: 'forbidden',
        message: 'You do not have access to this upload path.',
        retryable: false,
      );
    }

    await _assertEntityOwned(session, authUserId, entityType, entityId);

    final sanitized = _wrapFormat(
      () => AttachmentValidationPolicy.sanitizeFileName(originalFileName),
    );
    final canonicalMime = _wrapFormat(
      () => AttachmentValidationPolicy.validateExtensionAndMime(
        sanitizedFileName: sanitized,
        suppliedMimeType: mimeType,
      ),
    );
    final cleanDescription = _wrapFormat(
      () => AttachmentValidationPolicy.sanitizeDescription(description),
    );

    final verified = await session.storage.verifyUpload(
      storageId: privateStorageId,
      path: storagePath,
    );
    if (!verified) {
      throw SkillBridgeException(
        code: 'upload_not_verified',
        message: 'The uploaded file could not be verified in private storage.',
        retryable: true,
      );
    }

    final byteData = await session.storage.retrieveFile(
      storageId: privateStorageId,
      path: storagePath,
    );
    final bytes = byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );

    try {
      AttachmentValidationPolicy.validateSizeBytes(bytes.length, inline: false);
    } catch (e) {
      await _safeDeleteBlob(session, storagePath);
      throw SkillBridgeException(
        code: 'validation_error',
        message: e.toString().replaceFirst('FormatException: ', ''),
        field: 'sizeBytes',
        retryable: false,
      );
    }

    final hash = AttachmentValidationPolicy.sha256Hex(bytes);
    try {
      return await AttachmentRecord.db.insertRow(
        session,
        AttachmentRecord(
          authUserId: authUserId,
          category: category,
          entityType: entityType,
          entityId: entityId,
          originalFileName: originalFileName.trim(),
          sanitizedFileName: sanitized,
          storageId: privateStorageId,
          storagePath: storagePath,
          mimeType: canonicalMime,
          sizeBytes: bytes.length,
          contentHash: hash,
          description: cleanDescription,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    } catch (e) {
      await _safeDeleteBlob(session, storagePath);
      rethrow;
    }
  }

  /// Stores a small file (`<= 256 KB`) directly through Serverpod `'private'`
  /// storage and persists its metadata inside PostgreSQL.
  Future<AttachmentRecord> uploadInline(
    Session session, {
    required String authUserId,
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required ByteData bytes,
    String? description,
  }) async {
    await _assertEntityOwned(session, authUserId, entityType, entityId);

    final sanitized = _wrapFormat(
      () => AttachmentValidationPolicy.sanitizeFileName(fileName),
    );
    final canonicalMime = _wrapFormat(
      () => AttachmentValidationPolicy.validateExtensionAndMime(
        sanitizedFileName: sanitized,
        suppliedMimeType: mimeType,
      ),
    );
    final rawBytes = bytes.buffer.asUint8List(
      bytes.offsetInBytes,
      bytes.lengthInBytes,
    );
    _wrapFormat(
      () => AttachmentValidationPolicy.validateSizeBytes(
        rawBytes.length,
        inline: true,
      ),
    );
    final cleanDescription = _wrapFormat(
      () => AttachmentValidationPolicy.sanitizeDescription(description),
    );

    final uniqueToken = const Uuid().v4().replaceAll('-', '').substring(0, 12);
    final storagePath = _wrapFormat(
      () => AttachmentValidationPolicy.buildStoragePath(
        authUserId: authUserId,
        entityTypeName: entityType.name,
        entityId: entityId,
        uniqueToken: uniqueToken,
        sanitizedFileName: sanitized,
      ),
    );
    final hash = AttachmentValidationPolicy.sha256Hex(rawBytes);

    await session.storage.storeFile(
      storageId: privateStorageId,
      path: storagePath,
      byteData: bytes,
      options: const StoreFileOptions(preventOverwrite: true),
    );

    try {
      final created = await AttachmentRecord.db.insertRow(
        session,
        AttachmentRecord(
          authUserId: authUserId,
          category: category,
          entityType: entityType,
          entityId: entityId,
          originalFileName: fileName.trim(),
          sanitizedFileName: sanitized,
          storageId: privateStorageId,
          storagePath: storagePath,
          mimeType: canonicalMime,
          sizeBytes: rawBytes.length,
          contentHash: hash,
          description: cleanDescription,
          createdAt: DateTime.now().toUtc(),
        ),
      );
      session.log(
        'Stored private attachment #${created.id} (${created.sizeBytes} bytes, ${created.mimeType})',
        level: LogLevel.info,
      );
      return created;
    } catch (_) {
      // Roll back blob storage if metadata insert fails.
      await _safeDeleteBlob(session, storagePath);
      rethrow;
    }
  }

  /// Lists attachment metadata scoped strictly to [authUserId].
  Future<List<AttachmentRecord>> list(
    Session session, {
    required String authUserId,
    AttachmentEntityType? entityType,
    int? entityId,
    AttachmentCategory? category,
    int limit = 50,
    int offset = 0,
  }) {
    final safeLimit = limit < 1 ? 1 : (limit > 100 ? 100 : limit);
    final safeOffset = offset < 0 ? 0 : offset;
    return AttachmentRecord.db.find(
      session,
      where: (t) {
        Expression<dynamic> filter = t.authUserId.equals(authUserId);
        if (entityType != null) {
          filter = filter & t.entityType.equals(entityType);
        }
        if (entityId != null) {
          filter = filter & t.entityId.equals(entityId);
        }
        if (category != null) {
          filter = filter & t.category.equals(category);
        }
        return filter;
      },
      orderBy: (t) => t.createdAt.desc(),
      limit: safeLimit,
      offset: safeOffset,
    );
  }

  /// Retrieves a private attachment's bytes strictly after ownership checks.
  Future<AttachmentDownloadPayload> download(
    Session session, {
    required String authUserId,
    required int attachmentId,
  }) async {
    final record = await _requireOwnedAttachment(
      session,
      authUserId: authUserId,
      attachmentId: attachmentId,
    );
    final bytes = await session.storage.retrieveFile(
      storageId: record.storageId,
      path: record.storagePath,
    );
    return AttachmentDownloadPayload(record: record, bytes: bytes);
  }

  /// Deletes metadata atomically inside a transaction and then removes the
  /// underlying object from Serverpod `'private'` storage.
  Future<AttachmentRecord> delete(
    Session session, {
    required String authUserId,
    required int attachmentId,
  }) async {
    final owned = await _requireOwnedAttachment(
      session,
      authUserId: authUserId,
      attachmentId: attachmentId,
    );
    final deleted = await session.db.transaction((transaction) async {
      return AttachmentRecord.db.deleteRow(
        session,
        owned,
        transaction: transaction,
      );
    });
    await _safeDeleteBlob(session, deleted.storagePath);
    session.log(
      'Deleted private attachment #${deleted.id}',
      level: LogLevel.info,
    );
    return deleted;
  }

  Future<AttachmentRecord> _requireOwnedAttachment(
    Session session, {
    required String authUserId,
    required int attachmentId,
  }) async {
    if (attachmentId <= 0) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'Attachment ID must be a positive integer.',
        field: 'id',
        retryable: false,
      );
    }
    final record = await AttachmentRecord.db.findFirstRow(
      session,
      where: (t) => t.id.equals(attachmentId) & t.authUserId.equals(authUserId),
    );
    if (record == null) {
      throw SkillBridgeException(
        code: 'attachment_not_found',
        message: 'No attachment found for ID $attachmentId.',
        field: 'id',
        retryable: false,
      );
    }
    return record;
  }

  Future<void> _assertEntityOwned(
    Session session,
    String authUserId,
    AttachmentEntityType entityType,
    int entityId,
  ) async {
    if (entityId <= 0) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: 'Target record ID must be positive.',
        field: 'entityId',
        retryable: false,
      );
    }

    final exists = switch (entityType) {
      AttachmentEntityType.projectWorkspace =>
        await ProjectWorkspace.db.findFirstRow(
              session,
              where: (t) =>
                  t.id.equals(entityId) & t.authUserId.equals(authUserId),
            ) !=
            null,
      AttachmentEntityType.growthEvidence =>
        await GrowthEvidence.db.findFirstRow(
              session,
              where: (t) =>
                  t.id.equals(entityId) & t.authUserId.equals(authUserId),
            ) !=
            null,
      AttachmentEntityType.growthMilestone =>
        await GrowthMilestone.db.findFirstRow(
              session,
              where: (t) =>
                  t.id.equals(entityId) & t.authUserId.equals(authUserId),
            ) !=
            null,
      AttachmentEntityType.learnerProfile =>
        await LearnerProfile.db.findFirstRow(
              session,
              where: (t) =>
                  t.id.equals(entityId) & t.authUserId.equals(authUserId),
            ) !=
            null,
      AttachmentEntityType.learningGoal =>
        await LearningGoal.db.findFirstRow(
              session,
              where: (t) =>
                  t.id.equals(entityId) & t.authUserId.equals(authUserId),
            ) !=
            null,
    };

    if (!exists) {
      throw SkillBridgeException(
        code: 'entity_not_found',
        message:
            'The linked ${entityType.name} record ($entityId) was not found for your account.',
        field: 'entityId',
        retryable: false,
      );
    }
  }

  Future<void> _safeDeleteBlob(Session session, String storagePath) async {
    try {
      await session.storage.deleteFile(
        storageId: privateStorageId,
        path: storagePath,
      );
    } catch (e) {
      session.log(
        'Failed to remove private storage object at $storagePath: ${e.runtimeType}',
        level: LogLevel.warning,
      );
    }
  }

  T _wrapFormat<T>(T Function() fn) {
    try {
      return fn();
    } on FormatException catch (e) {
      throw SkillBridgeException(
        code: 'validation_error',
        message: e.message,
        retryable: false,
      );
    }
  }
}
