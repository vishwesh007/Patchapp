/// Remove Files Tab
/// REMOVE_FILES block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Remove files tab
class RemoveFilesTab extends ConsumerStatefulWidget {
  final String tabId;

  const RemoveFilesTab({super.key, required this.tabId});

  @override
  ConsumerState<RemoveFilesTab> createState() => _RemoveFilesTabState();
}

class _RemoveFilesTabState extends ConsumerState<RemoveFilesTab> {
  final _targetsController = TextEditingController();
  final _commentController = TextEditingController();
  bool _smaliNeeded = false;

  @override
  void dispose() {
    _targetsController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _savePatch() {
    if (_targetsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least one target')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('REMOVE_FILES')
        .insertTargetTag(_targetsController.text)
        .smaliTrue(_smaliNeeded)
        .insertEndTag('REMOVE_FILES');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _targetsController.clear();
    _commentController.clear();
    setState(() => _smaliNeeded = false);
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFFF14C4C);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.remove_circle_outline, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Remove Files', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Remove files from the APK',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Targets
          PatchInputField(
            label: 'File Paths to Remove',
            hint: 'One path per line:\nres/drawable/icon.png\nassets/config.json',
            controller: _targetsController,
            multiline: true,
            minLines: 5,
            maxLines: 10,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Smali needed
          GlassSwitch(
            label: 'Smali Needed',
            subtitle: 'Remove from smali directories',
            value: _smaliNeeded,
            onChanged: (v) => setState(() => _smaliNeeded = v),
          ),
          const SizedBox(height: 16),

          // Comment
          PatchInputField(
            label: 'Comment',
            hint: 'Optional comment',
            controller: _commentController,
            multiline: true,
            minLines: 2,
            maxLines: 3,
          ),
          const SizedBox(height: 24),

          // Actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _clear,
                  icon: const Icon(Icons.clear, size: 18),
                  label: const Text('Clear'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _savePatch,
                  icon: const Icon(Icons.save_outlined, size: 18),
                  label: const Text('Save Block'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
