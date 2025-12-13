/// Merge Tab
/// MERGE block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Merge tab
class MergeTab extends ConsumerStatefulWidget {
  final String tabId;

  const MergeTab({super.key, required this.tabId});

  @override
  ConsumerState<MergeTab> createState() => _MergeTabState();
}

class _MergeTabState extends ConsumerState<MergeTab> {
  final _sourceController = TextEditingController();
  final _targetController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _sourceController.dispose();
    _targetController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _savePatch() {
    if (_sourceController.text.isEmpty || _targetController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in source and target')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('MERGE')
        .insertName(_nameController.text)
        .insertSource(_sourceController.text)
        .insertTargetTag(_targetController.text)
        .insertEndTag('MERGE');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _sourceController.clear();
    _targetController.clear();
    _nameController.clear();
    _commentController.clear();
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFF7C4DFF);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.merge_type, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Merge', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Merge resources into target',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. merge_strings',
            controller: _nameController,
          ),
          const SizedBox(height: 16),

          // Source
          PatchInputField(
            label: 'Source (in patch)',
            hint: 'e.g. resources/strings.xml',
            controller: _sourceController,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Target
          PatchInputField(
            label: 'Target (in APK)',
            hint: 'e.g. res/values/strings.xml',
            controller: _targetController,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Info card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: color, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'MERGE combines the source file with the target, typically used for XML resources like strings or styles.',
                    style: theme.textTheme.bodySmall?.copyWith(color: color),
                  ),
                ),
              ],
            ),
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
