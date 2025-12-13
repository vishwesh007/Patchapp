/// Execute DEX Tab
/// EXECUTE_DEX block editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:patch_parser/providers/patch_creator_provider.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// Execute DEX tab
class ExecuteDexTab extends ConsumerStatefulWidget {
  final String tabId;

  const ExecuteDexTab({super.key, required this.tabId});

  @override
  ConsumerState<ExecuteDexTab> createState() => _ExecuteDexTabState();
}

class _ExecuteDexTabState extends ConsumerState<ExecuteDexTab> {
  final _scriptController = TextEditingController();
  final _mainClassController = TextEditingController();
  final _entranceController = TextEditingController();
  final _paramController = TextEditingController();
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  bool _smaliNeeded = false;

  @override
  void dispose() {
    _scriptController.dispose();
    _mainClassController.dispose();
    _entranceController.dispose();
    _paramController.dispose();
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _pickDex() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.any,
      allowMultiple: false,
    );

    if (result != null && result.files.isNotEmpty) {
      final file = result.files.first;
      setState(() {
        _scriptController.text = file.name;
      });

      // Add to additional DEX files
      if (file.path != null) {
        final currentFiles = ref.read(additionalDexFilesProvider);
        if (!currentFiles.contains(file.path)) {
          ref.read(additionalDexFilesProvider.notifier).state = [
            ...currentFiles,
            file.path!,
          ];
        }
      }
    }
  }

  void _savePatch() {
    if (_scriptController.text.isEmpty ||
        _mainClassController.text.isEmpty ||
        _entranceController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please fill in script, main class, and entrance')),
      );
      return;
    }

    final builder = PatchBuilder()
        .escapeComment(_commentController.text)
        .insertStartTag('EXECUTE_DEX')
        .insertName(_nameController.text)
        .insertScript(_scriptController.text)
        .smaliTrue(_smaliNeeded)
        .insertMainClass(_mainClassController.text)
        .insertEntrance(_entranceController.text)
        .insertParam(_paramController.text)
        .insertEndTag('EXECUTE_DEX');

    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Block saved')),
    );
  }

  void _clear() {
    _scriptController.clear();
    _mainClassController.clear();
    _entranceController.clear();
    _paramController.clear();
    _nameController.clear();
    _commentController.clear();
    setState(() => _smaliNeeded = false);
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = const Color(0xFFC586C0);
    final dexFiles = ref.watch(additionalDexFilesProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.play_circle_outline, color: color, size: 20),
              const SizedBox(width: 8),
              Text('Execute DEX', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Execute DEX script during patching',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Block Name
          PatchInputField(
            label: 'Block Name (optional)',
            hint: 'e.g. run_signature_fix',
            controller: _nameController,
          ),
          const SizedBox(height: 16),

          // Script
          PatchInputField(
            label: 'Script (DEX file)',
            hint: 'e.g. script.dex',
            controller: _scriptController,
            suffixIcon: IconButton(
              onPressed: _pickDex,
              icon: const Icon(Icons.folder_open, size: 20),
            ),
          ),
          const SizedBox(height: 16),

          // Main Class
          PatchInputField(
            label: 'Main Class',
            hint: 'e.g. com.example.Main',
            controller: _mainClassController,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Entrance
          PatchInputField(
            label: 'Entrance Method',
            hint: 'e.g. run',
            controller: _entranceController,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Param
          PatchInputField(
            label: 'Parameters (optional)',
            hint: 'Method parameters',
            controller: _paramController,
            multiline: true,
            minLines: 2,
            maxLines: 4,
            codeFont: true,
          ),
          const SizedBox(height: 16),

          // Smali needed
          GlassSwitch(
            label: 'Smali Needed',
            subtitle: 'Requires smali directories',
            value: _smaliNeeded,
            onChanged: (v) => setState(() => _smaliNeeded = v),
          ),
          const SizedBox(height: 16),

          // DEX files list
          if (dexFiles.isNotEmpty) ...[
            Text(
              'Added DEX Files:',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: dexFiles.map((path) {
                final name = path.split('/').last.split('\\').last;
                return Chip(
                  label: Text(name),
                  deleteIcon: const Icon(Icons.close, size: 16),
                  onDeleted: () {
                    ref.read(additionalDexFilesProvider.notifier).state =
                        dexFiles.where((f) => f != path).toList();
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],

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
