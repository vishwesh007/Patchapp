/// Add Files Tab
/// ADD_FILES block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Add files tab
class AddFilesTab extends ConsumerStatefulWidget {
  final String tabId;

  const AddFilesTab({super.key, required this.tabId});

  @override
  ConsumerState<AddFilesTab> createState() => _AddFilesTabState();
}

class _AddFilesTabState extends ConsumerState<AddFilesTab> {
  final _sourceController = TextEditingController();
  final _targetController = TextEditingController();
  final _commentController = TextEditingController();
  bool _extractToRoot = false;

  @override
  void dispose() {
    _sourceController.dispose();
    _targetController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _sourceController.text = result.files.first.name;
      });
    }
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
        .insertStartTag('ADD_FILES')
        .insertSource(_sourceController.text)
        .insertTargetTag(_targetController.text)
        .extractTrue(_extractToRoot)
        .insertEndTag('ADD_FILES');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _sourceController.clear();
    _targetController.clear();
    _commentController.clear();
    setState(() => _extractToRoot = false);
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFF6A9955);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.add_circle_outline, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Add Files', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Add files to the APK',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Source
          PatchInputField(
            label: 'Source (in patch ZIP)',
            hint: 'e.g. my_file.png',
            controller: _sourceController,
            suffixIcon: IconButton(
              onPressed: _pickFile,
              icon: const Icon(Icons.folder_open, size: 20),
            ),
          ),
          const SizedBox(height: 16),

          // Target
          PatchInputField(
            label: 'Target Path (in APK)',
            hint: 'e.g. res/drawable/icon.png',
            controller: _targetController,
          ),
          const SizedBox(height: 16),

          // Extract to root
          GlassSwitch(
            label: 'Extract to Root',
            subtitle: 'Extract files to APK root instead of relative path',
            value: _extractToRoot,
            onChanged: (v) => setState(() => _extractToRoot = v),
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
