import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../core/api_error.dart';
import '../repositories/attachment_repository.dart';
import 'skillbridge_ui.dart';

/// Reusable modal sheet for listing, uploading, previewing, and deleting
/// private SkillBridge attachments stored in Serverpod `'private'` storage.
Future<void> showAttachmentsSheet(
  BuildContext context, {
  required String title,
  required AttachmentEntityType entityType,
  required int entityId,
  required AttachmentCategory defaultCategory,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: SkillBridgePalette.linen,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => _AttachmentsSheet(
      title: title,
      entityType: entityType,
      entityId: entityId,
      defaultCategory: defaultCategory,
    ),
  );
}

class _AttachmentsSheet extends StatefulWidget {
  final String title;
  final AttachmentEntityType entityType;
  final int entityId;
  final AttachmentCategory defaultCategory;

  const _AttachmentsSheet({
    required this.title,
    required this.entityType,
    required this.entityId,
    required this.defaultCategory,
  });

  @override
  State<_AttachmentsSheet> createState() => _AttachmentsSheetState();
}

class _AttachmentsSheetState extends State<_AttachmentsSheet> {
  late final AttachmentRepository _repository;
  List<AttachmentRecord> _items = const [];
  bool _loading = true;
  bool _uploading = false;
  ApiError? _error;
  String? _status;

  @override
  void initState() {
    super.initState();
    _repository = AttachmentRepository(client: client);
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final rows = await _repository.listAttachments(
        entityType: widget.entityType,
        entityId: widget.entityId,
      );
      if (mounted) {
        setState(() {
          _items = rows;
          _loading = false;
        });
      }
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _loading = false;
        });
      }
    }
  }

  Future<void> _addNoteDocument() async {
    final result =
        await showDialog<({String name, String content, String ext})>(
          context: context,
          builder: (_) => const _AddDocumentDialog(),
        );
    if (result == null || !mounted) return;

    setState(() {
      _uploading = true;
      _error = null;
      _status = 'Uploading securely to private storage…';
    });
    try {
      final safeName = result.name.contains('.')
          ? result.name
          : '${result.name}.${result.ext}';
      final mime = switch (result.ext) {
        'md' => 'text/markdown',
        'json' => 'application/json',
        'csv' => 'text/csv',
        _ => 'text/plain',
      };
      await _repository.uploadTextDocument(
        category: widget.defaultCategory,
        entityType: widget.entityType,
        entityId: widget.entityId,
        fileName: safeName,
        content: result.content,
        mimeType: mime,
      );
      if (!mounted) return;
      setState(() => _status = 'File saved privately.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) {
        setState(() {
          _status = null;
          _error = e;
        });
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _preview(AttachmentRecord item) async {
    if (item.id == null) return;
    try {
      final payload = await _repository.downloadAttachment(item.id!);
      if (!mounted) return;
      final rawBytes = payload.bytes.buffer.asUint8List(
        payload.bytes.offsetInBytes,
        payload.bytes.lengthInBytes,
      );
      final isText =
          item.mimeType.startsWith('text/') ||
          item.mimeType == 'application/json';
      final bodyText = isText
          ? utf8.decode(rawBytes, allowMalformed: true)
          : 'Binary file (${item.mimeType}, ${_formatBytes(item.sizeBytes)}).';
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: SkillBridgePalette.linen,
          title: Text(
            item.originalFileName,
            style: const TextStyle(
              color: SkillBridgePalette.forest,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${_formatBytes(item.sizeBytes)} · Private storage · Verified checksum',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: SkillBridgePalette.muted,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: SkillBridgePalette.border),
                  ),
                  child: SelectableText(
                    bodyText,
                    style: const TextStyle(fontSize: 12.5, height: 1.45),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _delete(AttachmentRecord item) async {
    if (item.id == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: SkillBridgePalette.linen,
        title: const Text(
          'Remove private file?',
          style: TextStyle(
            color: SkillBridgePalette.forest,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          'Delete "${item.originalFileName}" permanently from private storage?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: SkillBridgePalette.errorFg,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await _repository.deleteAttachment(item.id!);
      if (!mounted) return;
      setState(() => _status = 'File removed.');
      await _load();
    } on ApiError catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.78,
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20, 18, 20, 18 + bottomInset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.lock_outline,
                    size: 18,
                    color: SkillBridgePalette.forest,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: SkillBridgePalette.forest,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _uploading ? null : _addNoteDocument,
                    icon: const Icon(Icons.upload_file, size: 17),
                    label: const Text('Add file'),
                  ),
                ],
              ),
              const Text(
                'Stored privately for your account only via Serverpod Cloud Storage.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: SkillBridgePalette.muted,
                ),
              ),
              if (_uploading) ...[
                const SizedBox(height: 8),
                const LinearProgressIndicator(
                  color: SkillBridgePalette.forest,
                  backgroundColor: SkillBridgePalette.softSage,
                ),
              ],
              if (_status != null) ...[
                const SizedBox(height: 8),
                SkillBridgeBanner(
                  message: _status!,
                  onDismiss: () => setState(() => _status = null),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 8),
                SkillBridgeBanner(
                  message: _error!.message,
                  isError: true,
                  onDismiss: () => setState(() => _error = null),
                ),
              ],
              const SizedBox(height: 12),
              Flexible(
                child: _loading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: SkillBridgePalette.forest,
                        ),
                      )
                    : _items.isEmpty
                    ? const SkillBridgeEmptyState(
                        icon: Icons.folder_open_outlined,
                        title: 'No private files attached yet',
                        description:
                            'Add project notes, documentation, or proof of work (PDF/images via direct upload; text, Markdown, JSON, or CSV notes directly here).',
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: _items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final item = _items[index];
                          return ListTile(
                            tileColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: const BorderSide(
                                color: SkillBridgePalette.border,
                              ),
                            ),
                            leading: const Icon(
                              Icons.description_outlined,
                              color: SkillBridgePalette.forest,
                            ),
                            title: Text(
                              item.originalFileName,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: SkillBridgePalette.ink,
                              ),
                            ),
                            subtitle: Text(
                              '${_formatBytes(item.sizeBytes)} · ${item.mimeType}',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: SkillBridgePalette.muted,
                              ),
                            ),
                            onTap: () => _preview(item),
                            trailing: IconButton(
                              tooltip: 'Delete file',
                              icon: const Icon(
                                Icons.delete_outline,
                                size: 20,
                                color: SkillBridgePalette.errorFg,
                              ),
                              onPressed: () => _delete(item),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class _AddDocumentDialog extends StatefulWidget {
  const _AddDocumentDialog();

  @override
  State<_AddDocumentDialog> createState() => _AddDocumentDialogState();
}

class _AddDocumentDialogState extends State<_AddDocumentDialog> {
  final _nameController = TextEditingController();
  final _contentController = TextEditingController();
  String _ext = 'md';
  String? _validation;

  @override
  void dispose() {
    _nameController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final content = _contentController.text.trim();
    if (name.isEmpty || content.isEmpty) {
      setState(() => _validation = 'Enter both a file name and content.');
      return;
    }
    Navigator.of(context).pop((name: name, content: content, ext: _ext));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: SkillBridgePalette.linen,
      title: const Text(
        'Add private document',
        style: TextStyle(
          color: SkillBridgePalette.forest,
          fontWeight: FontWeight.w800,
          fontSize: 16.5,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'File name (e.g. architecture-notes)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _ext,
              decoration: const InputDecoration(
                labelText: 'Format',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'md', child: Text('Markdown (.md)')),
                DropdownMenuItem(
                  value: 'txt',
                  child: Text('Plain text (.txt)'),
                ),
                DropdownMenuItem(value: 'json', child: Text('JSON (.json)')),
                DropdownMenuItem(value: 'csv', child: Text('CSV (.csv)')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _ext = v);
              },
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _contentController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Document content',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            if (_validation != null) ...[
              const SizedBox(height: 8),
              Text(
                _validation!,
                style: const TextStyle(
                  color: SkillBridgePalette.errorFg,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: SkillBridgePalette.forest,
            foregroundColor: Colors.white,
          ),
          onPressed: _submit,
          child: const Text('Upload'),
        ),
      ],
    );
  }
}
