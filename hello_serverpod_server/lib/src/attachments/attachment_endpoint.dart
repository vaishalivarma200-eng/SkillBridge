import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../shared/skillbridge_auth.dart';
import 'attachment_service.dart';

/// Authenticated endpoint for private SkillBridge file attachments backed by
/// Serverpod `'private'` [CloudStorage] and PostgreSQL metadata records.
class AttachmentEndpoint extends Endpoint {
  static const AttachmentService _service = AttachmentService();

  @override
  bool get requireLogin => true;

  /// Requests a short-lived direct upload ticket (up to 10 MB) for private
  /// Serverpod Cloud Storage.
  Future<AttachmentUploadTicket> requestDirectUpload(
    Session session, {
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required int declaredSizeBytes,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.requestDirectUpload(
      session,
      authUserId: authUserId,
      category: category,
      entityType: entityType,
      entityId: entityId,
      fileName: fileName,
      mimeType: mimeType,
      declaredSizeBytes: declaredSizeBytes,
    );
  }

  /// Verifies a direct upload in private storage and saves metadata in Postgres.
  Future<AttachmentRecord> confirmDirectUpload(
    Session session, {
    required String storagePath,
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String originalFileName,
    String? mimeType,
    String? description,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.confirmDirectUpload(
      session,
      authUserId: authUserId,
      storagePath: storagePath,
      category: category,
      entityType: entityType,
      entityId: entityId,
      originalFileName: originalFileName,
      mimeType: mimeType,
      description: description,
    );
  }

  /// Uploads a small private file (`<= 256 KB`) directly via RPC.
  Future<AttachmentRecord> uploadInlineAttachment(
    Session session, {
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    String? mimeType,
    required ByteData bytes,
    String? description,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.uploadInline(
      session,
      authUserId: authUserId,
      category: category,
      entityType: entityType,
      entityId: entityId,
      fileName: fileName,
      mimeType: mimeType,
      bytes: bytes,
      description: description,
    );
  }

  /// Lists attachment metadata strictly scoped to the authenticated caller.
  Future<List<AttachmentRecord>> getAttachments(
    Session session, {
    AttachmentEntityType? entityType,
    int? entityId,
    AttachmentCategory? category,
    int? limit,
    int? offset,
  }) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.list(
      session,
      authUserId: authUserId,
      entityType: entityType,
      entityId: entityId,
      category: category,
      limit: limit ?? 50,
      offset: offset ?? 0,
    );
  }

  /// Downloads a private attachment after strict ownership verification.
  Future<AttachmentDownloadPayload> downloadAttachment(
    Session session,
    int attachmentId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.download(
      session,
      authUserId: authUserId,
      attachmentId: attachmentId,
    );
  }

  /// Deletes an owned attachment's metadata and backing private storage object.
  Future<AttachmentRecord> deleteAttachment(
    Session session,
    int attachmentId,
  ) {
    final authUserId = SkillBridgeAuth.requireAuthUserId(session);
    return _service.delete(
      session,
      authUserId: authUserId,
      attachmentId: attachmentId,
    );
  }
}
