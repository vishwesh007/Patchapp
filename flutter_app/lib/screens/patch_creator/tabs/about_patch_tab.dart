/// About Patch Tab
/// Patch metadata editor
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/providers/patch_creator_provider.dart';
import 'package:patch_parser/services/patch_builder.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/widgets/patch_input_field.dart';

/// About patch tab - metadata editor
class AboutPatchTab extends ConsumerStatefulWidget {
  final String tabId;

  const AboutPatchTab({super.key, required this.tabId});

  @override
  ConsumerState<AboutPatchTab> createState() => _AboutPatchTabState();
}

class _AboutPatchTabState extends ConsumerState<AboutPatchTab> {
  final _nameController = TextEditingController();
  final _authorController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _packageFilterController = TextEditingController();
  final _commentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadExistingData();
    _setupListeners();
  }

  void _loadExistingData() {
    _nameController.text = ref.read(patchNameProvider);
    _authorController.text = ref.read(patchAuthorProvider);
    _descriptionController.text = ref.read(patchDescriptionProvider);
    _packageFilterController.text = ref.read(patchPackageFilterProvider);
  }

  void _setupListeners() {
    _nameController.addListener(_onChanged);
    _authorController.addListener(_onChanged);
    _descriptionController.addListener(_onChanged);
    _packageFilterController.addListener(_onChanged);
    _commentController.addListener(_onChanged);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    _packageFilterController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _onChanged() {
    // Update providers
    ref.read(patchNameProvider.notifier).state = _nameController.text;
    ref.read(patchAuthorProvider.notifier).state = _authorController.text;
    ref.read(patchDescriptionProvider.notifier).state =
        _descriptionController.text;
    ref.read(patchPackageFilterProvider.notifier).state =
        _packageFilterController.text.isEmpty
            ? '*'
            : _packageFilterController.text;

    // Build and save patch content
    _savePatch();
  }

  void _savePatch() {
    final builder = PatchBuilder();

    // Add comment if present
    if (_commentController.text.isNotEmpty) {
      builder.escapeComment(_commentController.text);
    }

    // Build about section (not a standard block, but metadata)
    if (_nameController.text.isNotEmpty) {
      builder.insertAboutTag(_nameController.text, 'NAME');
    }
    if (_authorController.text.isNotEmpty) {
      builder.insertAboutTag(_authorController.text, 'AUTHOR');
    }
    if (_descriptionController.text.isNotEmpty) {
      builder.insertAboutTag(_descriptionController.text, 'DESCRIPTION');
    }
    if (_packageFilterController.text.isNotEmpty &&
        _packageFilterController.text != '*') {
      builder.insertAboutTag(_packageFilterController.text, 'PACKAGE');
    }

    // Save to collection
    ref.read(patchCollectionProvider.notifier).setItem(widget.tabId, builder);
  }

  void _clear() {
    _nameController.clear();
    _authorController.clear();
    _descriptionController.clear();
    _packageFilterController.clear();
    _commentController.clear();
    ref.read(patchCollectionProvider.notifier).removeItem(widget.tabId);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: theme.colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Patch Information',
                style: theme.textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Basic metadata about your patch',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 24),

          // Name
          PatchInputField(
            label: 'Patch Name',
            hint: 'e.g. MyAwesomePatch',
            controller: _nameController,
          ),
          const SizedBox(height: 16),

          // Author
          PatchInputField(
            label: 'Author',
            hint: 'Your name or alias',
            controller: _authorController,
          ),
          const SizedBox(height: 16),

          // Package Filter
          PatchInputField(
            label: 'Package Filter',
            hint: '* for all, or com.example.app',
            controller: _packageFilterController,
            suffixIcon: Tooltip(
              message: 'Use * for all packages or specify a package name',
              child: Icon(
                Icons.help_outline,
                size: 18,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Description
          PatchInputField(
            label: 'Description',
            hint: 'What does this patch do?',
            controller: _descriptionController,
            multiline: true,
            minLines: 3,
            maxLines: 5,
          ),
          const SizedBox(height: 16),

          // Comment
          PatchInputField(
            label: 'Comment (in patch file)',
            hint: 'This will appear as # comment',
            controller: _commentController,
            multiline: true,
            minLines: 2,
            maxLines: 4,
          ),
          const SizedBox(height: 24),

          // Action buttons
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
                  label: const Text('Save'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
