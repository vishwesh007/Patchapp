/// Match Replace Tab
/// MATCH_REPLACE block editor - the most complex tab
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Match Replace tab - find and replace in files
class MatchReplaceTab extends ConsumerStatefulWidget {
  final String tabId;

  const MatchReplaceTab({super.key, required this.tabId});

  @override
  ConsumerState<MatchReplaceTab> createState() => _MatchReplaceTabState();
}

class _MatchReplaceTabState extends ConsumerState<MatchReplaceTab> {
  final _targetController = TextEditingController();
  final _matchController = TextEditingController();
  final _replaceController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  bool _isRegex = false;
  bool _escapeSmali = true;

  @override
  void dispose() {
    _targetController.dispose();
    _matchController.dispose();
    _replaceController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _savePatch() {
    if (_targetController.text.isEmpty || _matchController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in target and match pattern')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('MATCH_REPLACE')
        .insertName(_nameController.text)
        .insertTargetTag(_targetController.text)
        .insertMatchTag(_matchController.text, escapeSmali: _escapeSmali)
        .insertReplaceTag(_replaceController.text)
        .regexTrue(_isRegex)
        .insertEndTag('MATCH_REPLACE');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _targetController.clear();
    _matchController.clear();
    _replaceController.clear();
    _nameController.clear();
    _commentController.clear();
    setState(() {
      _isRegex = false;
      _escapeSmali = true;
    });
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  void _showPreview() {
    final builder = PatchBuilder();
    final escapedMatch = _escapeSmali
        ? builder.escapeFind(_matchController.text)
        : _matchController.text;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Match Pattern Preview'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Original:',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                Container(
                  margin: const EdgeInsets.only(top: 4, bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SelectableText(
                    _matchController.text,
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                  ),
                ),
                Text(
                  'Escaped for Regex:',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: SelectableText(
                    escapedMatch,
                    style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFF569CD6);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.find_replace, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Match Replace', style: theme.textTheme.titleMedium),
              const Spacer(),
              TextButton.icon(
                onPressed: _showPreview,
                icon: const Icon(Icons.preview, size: 16),
                label: const Text('Preview'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Find and replace text in files',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. fix_ad_loading',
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
            hint: 'Text or pattern to find',
            controller: _matchController,
            multiline: true,
            minLines: 4,
            maxLines: 10,
            codeFont: true,
            showLineNumbers: true,
          ),
          const SizedBox(height: 16),

          // Replace
          PatchInputField(
            label: 'Replace With',
            hint: 'Replacement text (leave empty to delete)',
            controller: _replaceController,
            multiline: true,
            minLines: 4,
            maxLines: 10,
            codeFont: true,
            showLineNumbers: true,
          ),
          const SizedBox(height: 16),

          // Options
          GlassSwitch(
            label: 'Use Regex',
            subtitle: 'Treat match pattern as regular expression',
            value: _isRegex,
            onChanged: (v) => setState(() => _isRegex = v),
          ),
          const SizedBox(height: 12),

          GlassSwitch(
            label: 'Auto-escape Smali',
            subtitle: 'Automatically escape common smali patterns',
            value: _escapeSmali,
            onChanged: (v) => setState(() => _escapeSmali = v),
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
