/// Goto Tab
/// GOTO block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/providers/patch_creator_provider.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Goto tab - unconditional jump
class GotoTab extends ConsumerStatefulWidget {
  final String tabId;

  const GotoTab({super.key, required this.tabId});

  @override
  ConsumerState<GotoTab> createState() => _GotoTabState();
}

class _GotoTabState extends ConsumerState<GotoTab> {
  final _gotoController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();

  @override
  void dispose() {
    _gotoController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _savePatch() {
    if (_gotoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a goto target')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('GOTO')
        .insertName(_nameController.text)
        .insertGoto(_gotoController.text)
        .insertEndTag('GOTO');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _gotoController.clear();
    _nameController.clear();
    _commentController.clear();
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  List<String> _getAvailableBlocks() {
    final tabs = ref.read(patchTabsProvider);
    return tabs
        .where((tab) => tab.id != widget.tabId)
        .map((tab) => tab.title)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFFCE9178);
    final availableBlocks = _getAvailableBlocks();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.arrow_forward, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Goto', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Unconditionally jump to another block',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. skip_to_end',
            controller: _nameController,
          ),
          const SizedBox(height: 16),

          // Goto target
          PatchInputField(
            label: 'Goto Block Name',
            hint: 'Block to jump to',
            controller: _gotoController,
            suffixIcon: availableBlocks.isNotEmpty
                ? PopupMenuButton<String>(
                    icon: const Icon(Icons.arrow_drop_down, size: 24),
                    onSelected: (value) {
                      _gotoController.text = value;
                    },
                    itemBuilder: (context) {
                      return availableBlocks.map((block) {
                        return PopupMenuItem(
                          value: block,
                          child: Text(block),
                        );
                      }).toList();
                    },
                  )
                : null,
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
                    'GOTO jumps unconditionally to the specified block. Use MATCH_GOTO for conditional jumps.',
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
