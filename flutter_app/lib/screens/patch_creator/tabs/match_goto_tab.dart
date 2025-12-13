/// Match Goto Tab
/// MATCH_GOTO block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/providers/patch_creator_provider.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Match Goto tab
class MatchGotoTab extends ConsumerStatefulWidget {
  final String tabId;

  const MatchGotoTab({super.key, required this.tabId});

  @override
  ConsumerState<MatchGotoTab> createState() => _MatchGotoTabState();
}

class _MatchGotoTabState extends ConsumerState<MatchGotoTab> {
  final _targetController = TextEditingController();
  final _matchController = TextEditingController();
  final _gotoController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  bool _isRegex = false;

  @override
  void dispose() {
    _targetController.dispose();
    _matchController.dispose();
    _gotoController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _savePatch() {
    if (_targetController.text.isEmpty ||
        _matchController.text.isEmpty ||
        _gotoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('MATCH_GOTO')
        .insertName(_nameController.text)
        .insertTargetTag(_targetController.text)
        .insertMatchTag(_matchController.text)
        .insertGoto(_gotoController.text)
        .regexTrue(_isRegex)
        .insertEndTag('MATCH_GOTO');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _targetController.clear();
    _matchController.clear();
    _gotoController.clear();
    _nameController.clear();
    _commentController.clear();
    setState(() => _isRegex = false);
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
    final color = const Color(0xFFDCDCAA);
    final availableBlocks = _getAvailableBlocks();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.call_split, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Match Goto', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Conditionally jump to another block',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. check_version',
            controller: _nameController,
          ),
          const SizedBox(height: 16),

          // Target
          PatchInputField(
            label: 'Target Path',
            hint: 'e.g. smali/com/example/MyClass.smali',
            controller: _targetController,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Match
          PatchInputField(
            label: 'Match Pattern',
            hint: 'Pattern to search for',
            controller: _matchController,
            multiline: true,
            minLines: 3,
            maxLines: 8,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Goto target
          PatchInputField(
            label: 'Goto Block Name',
            hint: 'Block to jump to if matched',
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

          // Regex toggle
          GlassSwitch(
            label: 'Use Regex',
            subtitle: 'Treat match pattern as regular expression',
            value: _isRegex,
            onChanged: (v) => setState(() => _isRegex = v),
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
