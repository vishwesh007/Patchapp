/// Patch Creator Screen
/// Main screen for creating and editing patches
library;

import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patch_parser/models/patch_tab_config.dart';
import 'package:patch_parser/providers/patch_creator_provider.dart';
import 'package:patch_parser/services/patch_collection.dart';
import 'package:patch_parser/services/patch_zip_compiler.dart';
import 'package:patch_parser/widgets/patch_tab_bar.dart';
import 'package:patch_parser/widgets/skeleton_loader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'tabs/about_patch_tab.dart';
import 'tabs/add_files_tab.dart';
import 'tabs/remove_files_tab.dart';
import 'tabs/match_replace_tab.dart';
import 'tabs/match_assign_tab.dart';
import 'tabs/match_goto_tab.dart';
import 'tabs/goto_tab.dart';
import 'tabs/execute_dex_tab.dart';
import 'tabs/merge_tab.dart';

/// Main Patch Creator Screen
class PatchCreatorScreen extends ConsumerStatefulWidget {
  const PatchCreatorScreen({super.key});

  @override
  ConsumerState<PatchCreatorScreen> createState() => _PatchCreatorScreenState();
}

class _PatchCreatorScreenState extends ConsumerState<PatchCreatorScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  bool _isLoading = true;
  bool _isCompiling = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _initializeTabs();
  }

  Future<void> _initializeTabs() async {
    // Simulate loading delay for skeleton effect
    await Future.delayed(const Duration(milliseconds: 300));

    final tabs = ref.read(patchTabsProvider);
    if (tabs.isEmpty) {
      // Add default About tab
      ref.read(patchTabsProvider.notifier).addTabByType(PatchTabType.about);
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    ref.read(activeTabIndexProvider.notifier).state = index;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutQuint,
    );
  }

  void _onTabClosed(int index) {
    final tabs = ref.read(patchTabsProvider);
    if (tabs.length <= 1) {
      // Don't close the last tab
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot close the last tab')),
      );
      return;
    }

    final tabId = tabs[index].id;
    ref.read(patchTabsProvider.notifier).removeTab(index);
    ref.read(patchCollectionProvider.notifier).removeItem(tabId);

    // Adjust active index
    final activeIndex = ref.read(activeTabIndexProvider);
    if (activeIndex >= tabs.length - 1) {
      ref.read(activeTabIndexProvider.notifier).state = tabs.length - 2;
    }
  }

  void _onAddPressed() async {
    final type = await BlockTypeSelectorSheet.show(context);
    if (type != null) {
      ref.read(patchTabsProvider.notifier).addTabByType(type);

      // Jump to new tab
      final newIndex = ref.read(patchTabsProvider).length - 1;
      ref.read(activeTabIndexProvider.notifier).state = newIndex;

      await Future.delayed(const Duration(milliseconds: 50));
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          newIndex,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutQuint,
        );
      }
    }
  }

  Future<void> _compilePatch() async {
    setState(() => _isCompiling = true);

    try {
      final patchContent = ref.read(builtPatchContentProvider);

      // Validate
      final errors = PatchZipCompiler.validatePatchContent(patchContent);
      if (errors.isNotEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Validation errors: ${errors.join(', ')}'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
        return;
      }

      // Get output path
      final dir = await getApplicationDocumentsDirectory();
      final patchName = ref.read(patchNameProvider);
      final fileName =
          patchName.isEmpty ? 'patch_${DateTime.now().millisecondsSinceEpoch}' : patchName;
      final outputPath = '${dir.path}/patches/$fileName.zip';

      // Compile
      final result = await PatchZipCompiler.compileInBackground(
        outputPath: outputPath,
        patchContent: patchContent,
        dexFilePaths: ref.read(additionalDexFilesProvider),
        additionalFilePaths: ref.read(additionalResourceFilesProvider),
      );

      if (result.success && mounted) {
        // Also copy to Downloads folder
        String? downloadsPath;
        try {
          final downloadsDir = Directory('/storage/emulated/0/Download');
          if (await downloadsDir.exists()) {
            downloadsPath = '${downloadsDir.path}/$fileName.zip';
            await File(result.outputPath!).copy(downloadsPath);
          }
        } catch (e) {
          // Ignore download copy errors, main compilation succeeded
          debugPrint('Could not copy to Downloads: $e');
        }
        
        _showCompileSuccessDialog(result.outputPath!, result.fileCount, downloadsPath: downloadsPath);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Compilation failed: ${result.error}'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isCompiling = false);
      }
    }
  }

  void _showCompileSuccessDialog(String path, int fileCount, {String? downloadsPath}) {
    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return AlertDialog(
          title: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 12),
              const Text('Patch Created'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Successfully created patch with $fileCount file(s).'),
              const SizedBox(height: 12),
              Text(
                path,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
              if (downloadsPath != null) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.download_done, size: 16, color: theme.colorScheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Also saved to Downloads',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
            ElevatedButton.icon(
              onPressed: () async {
                Navigator.pop(context);
                await Share.shareXFiles([XFile(path)]);
              },
              icon: const Icon(Icons.share, size: 18),
              label: const Text('Share'),
            ),
          ],
        );
      },
    );
  }

  void _previewPatch() {
    final patchContent = ref.read(builtPatchContentProvider);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.dividerColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Text('Preview', style: theme.textTheme.titleLarge),
                    const Spacer(),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.dividerColor),
                    ),
                    child: SelectableText(
                      patchContent.isEmpty
                          ? '# No patch content yet\n# Add blocks and fill in the fields'
                          : patchContent,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tabs = ref.watch(patchTabsProvider);
    final activeIndex = ref.watch(activeTabIndexProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Patch Creator'),
        actions: [
          IconButton(
            onPressed: _previewPatch,
            icon: const Icon(Icons.visibility_outlined),
            tooltip: 'Preview',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _isLoading
          ? const PageSkeleton()
          : Column(
              children: [
                // Tab bar
                PatchTabBar(
                  tabs: tabs,
                  selectedIndex: activeIndex,
                  onTabSelected: _onTabSelected,
                  onTabClosed: _onTabClosed,
                  onAddPressed: _onAddPressed,
                ),

                // Page content
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      ref.read(activeTabIndexProvider.notifier).state = index;
                    },
                    itemCount: tabs.length,
                    itemBuilder: (context, index) {
                      return _buildTabContent(tabs[index]);
                    },
                  ),
                ),
              ],
            ),

      // FAB for compile
      floatingActionButton: _buildFAB(),
    );
  }

  Widget _buildTabContent(PatchTabConfig tab) {
    switch (tab.type) {
      case PatchTabType.about:
        return AboutPatchTab(tabId: tab.id);
      case PatchTabType.addFiles:
        return AddFilesTab(tabId: tab.id);
      case PatchTabType.removeFiles:
        return RemoveFilesTab(tabId: tab.id);
      case PatchTabType.matchReplace:
        return MatchReplaceTab(tabId: tab.id);
      case PatchTabType.matchAssign:
        return MatchAssignTab(tabId: tab.id);
      case PatchTabType.matchGoto:
        return MatchGotoTab(tabId: tab.id);
      case PatchTabType.goto:
        return GotoTab(tabId: tab.id);
      case PatchTabType.executeDex:
        return ExecuteDexTab(tabId: tab.id);
      case PatchTabType.merge:
        return MergeTab(tabId: tab.id);
      case PatchTabType.signatureRevise:
        // Use merge tab as placeholder
        return MergeTab(tabId: tab.id);
    }
  }

  Widget _buildFAB() {
    return FloatingActionButton.extended(
      onPressed: _isCompiling ? null : _compilePatch,
      backgroundColor: Theme.of(context).colorScheme.primary,
      icon: _isCompiling
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : const Icon(Icons.build_outlined),
      label: Text(_isCompiling ? 'Compiling...' : 'Compile'),
    );
  }
}
