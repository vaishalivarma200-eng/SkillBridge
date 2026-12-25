import 'dart:convert';
import 'dart:typed_data';

import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../core/api_error.dart';

/// Client repository for private SkillBridge file attachments backed by
/// Serverpod `'private'` Cloud Storage and PostgreSQL metadata records.
class AttachmentRepository {
  final Client client;

  const AttachmentRepository({required this.client});

  Future<List<AttachmentRecord>> listAttachments({
    AttachmentEntityType? entityType,
    int? entityId,
    AttachmentCategory? category,
    int? limit,
    int? offset,
  }) async {
    try {
      return await client.attachment.getAttachments(
        entityType: entityType,
        entityId: entityId,
        category: category,
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  /// Uploads a small supporting document (`<= 256 KB`) directly into private
  /// Serverpod Cloud Storage and persists its verified SHA-256 metadata.
  Future<AttachmentRecord> uploadTextDocument({
    required AttachmentCategory category,
    required AttachmentEntityType entityType,
    required int entityId,
    required String fileName,
    required String content,
    String mimeType = 'text/plain',
    String? description,
  }) async {
    final encoded = Uint8List.fromList(utf8.encode(content));
    try {
      return await client.attachment.uploadInlineAttachment(
        category: category,
        entityType: entityType,
        entityId: entityId,
        fileName: fileName,
        mimeType: mimeType,
        bytes: ByteData.sublistView(encoded),
        description: description,
      );
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<AttachmentDownloadPayload> downloadAttachment(
    int attachmentId,
  ) async {
    try {
      return await client.attachment.downloadAttachment(attachmentId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }

  Future<AttachmentRecord> deleteAttachment(int attachmentId) async {
    try {
      return await client.attachment.deleteAttachment(attachmentId);
    } catch (e) {
      throw ApiError.from(e);
    }
  }
}
