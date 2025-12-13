/// Match Assign Tab
/// MATCH_ASSIGN block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Match Assign tab
class MatchAssignTab extends ConsumerStatefulWidget {
  final String tabId;

  const MatchAssignTab({super.key, required this.tabId});

  @override
  ConsumerState<MatchAssignTab> createState() => _MatchAssignTabState();
}

class _MatchAssignTabState extends ConsumerState<MatchAssignTab> {
  final _targetController = TextEditingController();
  final _matchController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  final List<_AssignmentEntry> _assignments = [];
  bool _isRegex = false;

  @override
  void initState() {
    super.initState();
    // Add one empty assignment by default
    _assignments.add(_AssignmentEntry());
  }

  @override
  void dispose() {
    _targetController.dispose();
    _matchController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    for (final entry in _assignments) {
      entry.dispose();
    }
    super.dispose();
  }

  void _addAssignment() {
    setState(() {
      _assignments.add(_AssignmentEntry());
    });
  }

  void _removeAssignment(int index) {
    if (_assignments.length > 1) {
      setState(() {
        _assignments[index].dispose();
        _assignments.removeAt(index);
      });
    }
  }

  void _savePatch() {
    if (_targetController.text.isEmpty || _matchController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in target and match pattern')),
      );
      return;
    }

    // Build assignments map
    final assignments = <String, String>{};
    for (final entry in _assignments) {
      if (entry.varName.isNotEmpty && entry.groupIndex.isNotEmpty) {
        assignments[entry.varName] = entry.groupIndex;
      }
    }

    if (assignments.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one assignment')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('MATCH_ASSIGN')
        .insertName(_nameController.text)
        .insertTargetTag(_targetController.text)
        .insertMatchTag(_matchController.text)
        .insertAssignments(assignments)
        .regexTrue(_isRegex)
        .insertEndTag('MATCH_ASSIGN');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _targetController.clear();
    _matchController.clear();
    _nameController.clear();
    _commentController.clear();
    for (final entry in _assignments) {
      entry.dispose();
    }
    _assignments.clear();
    _assignments.add(_AssignmentEntry());
    setState(() => _isRegex = false);
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFF4EC9B0);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.assignment_outlined, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Match Assign', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Assign matched groups to variables',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. extract_version',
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
            label: 'Match Pattern (with groups)',
            hint: 'e.g. const-string v0, "version:(\\d+)"',
            controller: _matchController,
            multiline: true,
            minLines: 3,
            maxLines: 8,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Regex toggle
          GlassSwitch(
            label: 'Use Regex',
            subtitle: 'Treat match pattern as regular expression',
            value: _isRegex,
            onChanged: (v) => setState(() => _isRegex = v),
          ),
          const SizedBox(height: 24),

          // Assignments header
          Row(
            children: [
              Text(
                'Variable Assignments',
                style: theme.textTheme.titleSmall,
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: _addAssignment,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Assignment entries
          ...List.generate(_assignments.length, (index) {
            return _AssignmentRow(
              entry: _assignments[index],
              index: index,
              onRemove: () => _removeAssignment(index),
              canRemove: _assignments.length > 1,
            );
          }),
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

/// Assignment entry helper
class _AssignmentEntry {
  final varNameController = TextEditingController();
  final groupIndexController = TextEditingController();

  String get varName => varNameController.text;
  String get groupIndex => groupIndexController.text;

  void dispose() {
    varNameController.dispose();
    groupIndexController.dispose();
  }
}

/// Assignment row widget
class _AssignmentRow extends StatelessWidget {
  final _AssignmentEntry entry;
  final int index;
  final VoidCallback onRemove;
  final bool canRemove;

  const _AssignmentRow({
    required this.entry,
    required this.index,
    required this.onRemove,
    required this.canRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: PatchInputField(
              label: 'Variable Name',
              hint: 'e.g. VERSION',
              controller: entry.varNameController,
            ),
          ),
          const SizedBox(width: 8),
          const Text('='),
          const SizedBox(width: 8),
          Expanded(
            child: PatchInputField(
              label: 'Group #',
              hint: '1',
              controller: entry.groupIndexController,
              keyboardType: TextInputType.number,
            ),
          ),
          if (canRemove)
            IconButton(
              onPressed: onRemove,
              icon: const Icon(Icons.remove_circle_outline, size: 20),
              color: Theme.of(context).colorScheme.error,
            ),
        ],
      ),
    );
  }
}
