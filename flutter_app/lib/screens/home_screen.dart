/// Home Screen - Code Editor Style
/// Inspired by Acode/Xed-Editor with drawer and bottom bar
library;

import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/parser/patch_parser.dart';
import 'package:patch_parser/providers/state_providers.dart';
import 'package:patch_parser/theme/app_theme.dart';
import 'package:patch_parser/engine/executor.dart';
import 'package:patch_parser/services/asset_extractor.dart';
import 'package:patch_parser/services/patch_persistence.dart';
import 'package:patch_parser/screens/patch_creator/patch_creator_screen.dart';
import 'package:path_provider/path_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  int _currentTab = 0;
  bool _loadingPatches = true;
  int _patchCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPatches();
  }

  Future<void> _loadPatches() async {
    // First extract bundled assets to cache directory
    try {
      await AssetExtractor.extractAllPatches(
        onProgress: (name, current, total) {
          debugPrint('Extracting: $name ($current/$total)');
        },
      );
    } catch (e) {
      debugPrint('Failed to extract bundled assets: $e');
    }

    // Then load bundled patches from assets
    try {
      final count = await ref
          .read(patchesProvider.notifier)
          .loadBundledPatches();
      if (count > 0) {
        if (mounted) {
          setState(() {
            _patchCount = count;
            _loadingPatches = false;
          });
        }
      }
    } catch (e) {
      debugPrint('Failed to load bundled patches: $e');
    }

    // Load persisted patches from SharedPreferences
    await _loadPersistedPatches();

    // Fallback: try loading from external storage
    final possiblePaths = [
      '/storage/emulated/0/Patchapp/patches',
      '/storage/emulated/0/Download/Patchapp/patches',
      '/sdcard/Patchapp/patches',
    ];

    for (final patchDir in possiblePaths) {
      final dir = Directory(patchDir);
      if (await dir.exists()) {
        final count = await ref
            .read(patchesProvider.notifier)
            .loadFromDirectory(patchDir);
        if (count > 0) {
          if (mounted) {
            setState(() {
              _patchCount = count;
              _loadingPatches = false;
            });
          }
        }
      }
    }

    // Update patch count from current state
    final patches = ref.read(patchesProvider);
    if (mounted) {
      setState(() {
        _patchCount = patches.length;
        _loadingPatches = false;
      });
    }
  }

  /// Load patches that were previously loaded via Load button and persisted
  Future<void> _loadPersistedPatches() async {
    try {
      final paths = await PatchPersistenceService.loadPatchPaths();
      debugPrint('[HomeScreen] Loading ${paths.length} persisted patches');
      
      for (final path in paths) {
        try {
          final file = File(path);
          if (!await file.exists()) {
            debugPrint('[HomeScreen] Persisted file not found, removing: $path');
            await PatchPersistenceService.removePatchPath(path);
            continue;
          }
          
          final content = await file.readAsString();
          final parseResult = PatchParser.parseContent(content, path);
          
          if (parseResult.success && parseResult.data != null) {
            // Check if patch already exists (avoid duplicates)
            final existingPatches = ref.read(patchesProvider);
            final alreadyLoaded = existingPatches.any((p) => p.filePath == path);
            if (!alreadyLoaded) {
              ref.read(patchesProvider.notifier).addPatch(parseResult.data!);
              debugPrint('[HomeScreen] Restored persisted patch: $path');
            }
          }
        } catch (e) {
          debugPrint('[HomeScreen] Error loading persisted patch $path: $e');
        }
      }
    } catch (e) {
      debugPrint('[HomeScreen] Error loading persisted patches: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedPatch = ref.watch(selectedPatchProvider);

    return Scaffold(
      key: _scaffoldKey,
      appBar: _buildAppBar(selectedPatch),
      drawer: const _PatchDrawer(),
      body: IndexedStack(
        index: _currentTab,
        children: [
          _EditorTab(patch: selectedPatch),
          const _ExecuteTab(),
          const _LogsTab(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const PatchCreatorScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Create'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(PatchFile? patch) {
    final patchName = patch != null
        ? patch.filePath.split('/').reversed.skip(1).first
        : 'Patch Parser';

    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      title: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: patch != null ? AppTheme.success : AppTheme.muted,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(patchName, overflow: TextOverflow.ellipsis)),
        ],
      ),
      actions: [
        if (_loadingPatches)
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        if (_patchCount > 0)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Chip(
              label: Text('$_patchCount patches'),
              backgroundColor: AppTheme.card,
              side: BorderSide.none,
              labelStyle: const TextStyle(fontSize: 11),
              padding: EdgeInsets.zero,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        if (patch != null)
          Chip(
            label: Text('${patch.blocks.length} blocks'),
            backgroundColor: AppTheme.card,
            side: BorderSide.none,
            labelStyle: const TextStyle(fontSize: 11),
            padding: EdgeInsets.zero,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        const SizedBox(width: 8),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'about', child: Text('About')),
            const PopupMenuItem(value: 'help', child: Text('Help')),
          ],
          onSelected: (value) {
            if (value == 'about') _showAbout();
          },
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: AppTheme.surfaceVariant,
              border: Border.fromBorderSide(
                BorderSide(color: AppTheme.border, width: 0.5),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: _currentTab,
              onTap: (index) => setState(() => _currentTab = index),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.code),
                  label: 'Blocks',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.play_circle_outline),
                  label: 'Execute',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.terminal),
                  label: 'Logs',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.build_circle, color: AppTheme.primary),
            SizedBox(width: 8),
            Text('Patch Parser'),
          ],
        ),
        content: const Text(
          'APK Patch Parser & Executor\n\n'
          'Parse and execute patch files for Android APK modifications.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// Drawer with patch list
class _PatchDrawer extends ConsumerStatefulWidget {
  const _PatchDrawer();

  @override
  ConsumerState<_PatchDrawer> createState() => _PatchDrawerState();
}

class _PatchDrawerState extends ConsumerState<_PatchDrawer> {
  bool _loading = false;

  Future<void> _loadPatch() async {
    debugPrint('[LoadPatch] Starting patch load from drawer...');
    
    try {
      debugPrint('[LoadPatch] Opening file picker...');
      // Pick a file or directory
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        debugPrint('[LoadPatch] File picker cancelled or no file selected');
        return;
      }
      
      final filePath = result.files.first.path;
      debugPrint('[LoadPatch] File selected: $filePath');
      
      if (filePath == null) {
        debugPrint('[LoadPatch] ERROR: filePath is null');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error: Could not access selected file'),
              backgroundColor: AppTheme.error,
            ),
          );
        }
        return;
      }

      setState(() => _loading = true);

      String patchContent;
      String patchPath;

      // Check if it's a ZIP file
      if (filePath.toLowerCase().endsWith('.zip')) {
        debugPrint('[LoadPatch] ZIP file detected, extracting...');
        final extractedDir = await _extractZipPatch(filePath);
        if (extractedDir == null) {
          debugPrint('[LoadPatch] ERROR: Failed to extract ZIP');
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to extract ZIP file'),
                backgroundColor: AppTheme.error,
              ),
            );
          }
          return;
        }
        
        // Look for patch.txt in extracted directory
        final patchFile = File('$extractedDir/patch.txt');
        if (await patchFile.exists()) {
          patchContent = await patchFile.readAsString();
          patchPath = patchFile.path;
          debugPrint('[LoadPatch] Found patch.txt in ZIP at: $patchPath');
        } else {
          // Check subdirectories for patch.txt
          final dir = Directory(extractedDir);
          String? foundPath;
          await for (final entity in dir.list(recursive: true)) {
            if (entity is File && entity.path.endsWith('patch.txt')) {
              foundPath = entity.path;
              break;
            }
          }
          if (foundPath != null) {
            patchContent = await File(foundPath).readAsString();
            patchPath = foundPath;
            debugPrint('[LoadPatch] Found patch.txt in subdirectory: $patchPath');
          } else {
            debugPrint('[LoadPatch] ERROR: No patch.txt in ZIP');
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No patch.txt found in ZIP'),
                  backgroundColor: AppTheme.error,
                ),
              );
            }
            return;
          }
        }
      } else {
        // Regular file or directory handling
        final file = File(filePath);

        if (await file.exists()) {
          debugPrint('[LoadPatch] Reading file directly: $filePath');
          patchContent = await file.readAsString();
          
          // Copy to persistent storage so it survives app restarts
          final persistentPath = await _copyToPersistentStorage(filePath);
          patchPath = persistentPath ?? filePath;
          
          debugPrint('[LoadPatch] File content length: ${patchContent.length}');
        } else {
          debugPrint('[LoadPatch] File does not exist, trying patch.txt in directory');
          final patchFile = File('$filePath/patch.txt');
          if (await patchFile.exists()) {
            patchContent = await patchFile.readAsString();
            
            // Copy to persistent storage
            final persistentPath = await _copyToPersistentStorage(patchFile.path);
            patchPath = persistentPath ?? patchFile.path;
            
            debugPrint('[LoadPatch] Found patch.txt at: $patchPath');
          } else {
            debugPrint('[LoadPatch] ERROR: No patch.txt found');
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No patch.txt found'),
                  backgroundColor: AppTheme.error,
                ),
              );
            }
            return;
          }
        }
      }

      debugPrint('[LoadPatch] Parsing patch content...');
      final parseResult = PatchParser.parseContent(patchContent, patchPath);
      debugPrint('[LoadPatch] Parse result - success: ${parseResult.success}, error: ${parseResult.error}');

      if (!parseResult.success) {
        debugPrint('[LoadPatch] ERROR: Parse failed - ${parseResult.error}');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Parse error: ${parseResult.error}'),
              backgroundColor: AppTheme.error,
            ),
          );
        }
        return;
      }

      if (parseResult.data != null) {
        ref.read(patchesProvider.notifier).addPatch(parseResult.data!);
        final patches = ref.read(patchesProvider);
        ref.read(selectedPatchIndexProvider.notifier).state =
            patches.length - 1;

        // Persist the patch path so it survives app restart
        await PatchPersistenceService.addPatchPath(patchPath);

        debugPrint('[LoadPatch] SUCCESS: Patch added. Total patches: ${patches.length}');
        debugPrint('[LoadPatch] Patch blocks: ${parseResult.data!.blocks.length}');
        debugPrint('[LoadPatch] Patch author: ${parseResult.data!.metadata.author}');

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Loaded: ${parseResult.data!.metadata.author}\'s patch (${parseResult.data!.blocks.length} blocks)',
              ),
              backgroundColor: AppTheme.success,
            ),
          );
        }
      }
    } catch (e, stackTrace) {
      debugPrint('[LoadPatch] EXCEPTION: $e');
      debugPrint('[LoadPatch] Stack trace: $stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading patch: $e'),
            backgroundColor: AppTheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Extract ZIP file to persistent app directory and return path
  Future<String?> _extractZipPatch(String zipPath) async {
    try {
      final bytes = await File(zipPath).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);
      
      // Use app documents directory for persistence (survives app restarts)
      final appDir = await getApplicationDocumentsDirectory();
      final patchesDir = Directory('${appDir.path}/loaded_patches');
      if (!await patchesDir.exists()) {
        await patchesDir.create(recursive: true);
      }
      
      // Use original filename as folder name for better identification
      final zipName = zipPath.split('/').last.replaceAll('.zip', '').replaceAll('.ZIP', '');
      final extractDir = '${patchesDir.path}/${zipName}_${DateTime.now().millisecondsSinceEpoch}';
      await Directory(extractDir).create(recursive: true);
      
      for (final file in archive) {
        final filename = file.name;
        if (file.isFile) {
          final outFile = File('$extractDir/$filename');
          await outFile.parent.create(recursive: true);
          await outFile.writeAsBytes(file.content as List<int>);
          debugPrint('[LoadPatch] Extracted: $filename');
        } else {
          await Directory('$extractDir/$filename').create(recursive: true);
        }
      }
      
      debugPrint('[LoadPatch] ZIP extracted to persistent storage: $extractDir');
      return extractDir;
    } catch (e) {
      debugPrint('[LoadPatch] ZIP extraction error: $e');
      return null;
    }
  }

  /// Copy a patch file to persistent app storage and return the new path
  Future<String?> _copyToPersistentStorage(String sourcePath) async {
    try {
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) return null;
      
      final appDir = await getApplicationDocumentsDirectory();
      final patchesDir = Directory('${appDir.path}/loaded_patches');
      if (!await patchesDir.exists()) {
        await patchesDir.create(recursive: true);
      }
      
      // Create unique folder for this patch
      final patchName = sourcePath.split('/').last.replaceAll('.txt', '').replaceAll('.TXT', '');
      final patchDir = Directory('${patchesDir.path}/${patchName}_${DateTime.now().millisecondsSinceEpoch}');
      await patchDir.create(recursive: true);
      
      final destPath = '${patchDir.path}/patch.txt';
      await sourceFile.copy(destPath);
      
      debugPrint('[LoadPatch] Copied patch to persistent storage: $destPath');
      return destPath;
    } catch (e) {
      debugPrint('[LoadPatch] Error copying to persistent storage: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final patches = ref.watch(patchesProvider);
    final selectedIndex = ref.watch(selectedPatchIndexProvider);

    return Drawer(
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            decoration: const BoxDecoration(
              color: AppTheme.card,
              border: Border(bottom: BorderSide(color: AppTheme.border)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withAlpha(30),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                  child: const Icon(
                    Icons.folder_open,
                    color: AppTheme.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Patches',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Select to edit',
                        style: TextStyle(fontSize: 12, color: AppTheme.muted),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  ),
                  child: Text(
                    '${patches.length}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Patch List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: patches.length,
              itemBuilder: (context, index) {
                final patch = patches[index];
                final isSelected = selectedIndex == index;
                final name = _getPatchName(patch.filePath);

                return _PatchTile(
                  name: name,
                  author: patch.metadata.author,
                  blockCount: patch.blocks.length,
                  isSelected: isSelected,
                  onTap: () {
                    ref.read(selectedPatchIndexProvider.notifier).state = index;
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _loading ? null : _loadPatch,
                    icon: _loading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.add, size: 18),
                    label: Text(_loading ? 'Loading...' : 'Load Patch'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getPatchName(String filePath) {
    // Try to get parent folder name or filename
    final parts = filePath.replaceAll('\\', '/').split('/');
    if (parts.length >= 2) {
      final fileName = parts.last;
      if (fileName == 'patch.txt') {
        return parts[parts.length - 2];
      }
      return fileName.replaceAll('.txt', '');
    }
    return filePath;
  }
}

class _PatchTile extends StatelessWidget {
  final String name;
  final String author;
  final int blockCount;
  final bool isSelected;
  final VoidCallback onTap;

  const _PatchTile({
    required this.name,
    required this.author,
    required this.blockCount,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primary.withAlpha(20) : Colors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        border: isSelected
            ? Border.all(color: AppTheme.primary.withAlpha(100))
            : null,
      ),
      child: ListTile(
        dense: true,
        onTap: onTap,
        leading: Icon(
          Icons.description_outlined,
          size: 18,
          color: isSelected ? AppTheme.primary : AppTheme.onSurfaceVariant,
        ),
        title: Text(
          name,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
            color: isSelected ? AppTheme.onSurface : AppTheme.onSurfaceVariant,
          ),
        ),
        subtitle: Text(author, style: const TextStyle(fontSize: 11)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: AppTheme.surfaceVariant,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
          child: Text(
            '$blockCount',
            style: const TextStyle(fontSize: 10, color: AppTheme.muted),
          ),
        ),
      ),
    );
  }
}

/// Editor Tab - shows blocks
class _EditorTab extends ConsumerWidget {
  final PatchFile? patch;

  const _EditorTab({this.patch});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (patch == null) {
      return const _EmptyState();
    }

    return Column(
      children: [
        // Metadata bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: const BoxDecoration(
            color: AppTheme.surfaceVariant,
            border: Border(bottom: BorderSide(color: AppTheme.border)),
          ),
          child: Row(
            children: [
              _MetaChip(Icons.person_outline, patch!.metadata.author),
              const SizedBox(width: 12),
              _MetaChip(Icons.memory, 'v${patch!.metadata.minEngineVersion}'),
              const SizedBox(width: 12),
              _MetaChip(Icons.filter_none, patch!.metadata.packageFilter),
            ],
          ),
        ),

        // Blocks list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: patch!.blocks.length,
            itemBuilder: (context, index) {
              return _BlockItem(block: patch!.blocks[index], index: index);
            },
          ),
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppTheme.muted),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _BlockItem extends StatefulWidget {
  final PatchBlock block;
  final int index;

  const _BlockItem({required this.block, required this.index});

  @override
  State<_BlockItem> createState() => _BlockItemState();
}

class _BlockItemState extends State<_BlockItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final color =
        AppTheme.blockColors[widget.block.type.name] ?? AppTheme.muted;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Line number
                  SizedBox(
                    width: 28,
                    child: Text(
                      '${widget.index + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.muted,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                  // Type badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: color.withAlpha(25),
                      borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      border: Border.all(color: color.withAlpha(60)),
                    ),
                    child: Text(
                      widget.block.type.name,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: color,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Name
                  if (widget.block.name != null)
                    Expanded(
                      child: Text(
                        widget.block.name!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  else
                    const Spacer(),
                  // Expand icon
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: AppTheme.muted,
                  ),
                ],
              ),
            ),
          ),

          // Content
          if (_expanded)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: _buildContent(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    final block = widget.block;
    final List<(String, String)> fields = [];

    if (block is MatchReplaceBlock) {
      fields.add(('target', block.target));
      fields.add(('match', block.match));
      fields.add(('regex', block.isRegex.toString()));
      fields.add((
        'replace',
        block.replace.isEmpty ? '(empty)' : block.replace,
      ));
    } else if (block is MatchAssignBlock) {
      fields.add(('target', block.target));
      fields.add(('match', block.match));
      for (final e in block.assignments.entries) {
        fields.add((e.key, e.value));
      }
    } else if (block is AddFilesBlock) {
      fields.add(('source', block.source));
      fields.add(('target', block.target));
      fields.add(('extract', block.extract.toString()));
    } else if (block is RemoveFilesBlock) {
      for (final t in block.targets) {
        fields.add(('target', t));
      }
    } else if (block is GotoBlock) {
      fields.add(('goto', block.gotoTarget));
    } else if (block is MatchGotoBlock) {
      fields.add(('target', block.target));
      fields.add(('match', block.match));
      fields.add(('goto', block.gotoTarget));
    } else if (block is SignatureReviseBlock) {
      fields.add(('target', block.target));
    } else if (block is ExecuteDexBlock) {
      fields.add(('script', block.script));
      fields.add(('mainClass', block.mainClass));
      fields.add(('entrance', block.entrance));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: fields.map((f) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  f.$1,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.info,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  f.$2,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.onSurface,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Execute Tab
class _ExecuteTab extends ConsumerStatefulWidget {
  const _ExecuteTab();

  @override
  ConsumerState<_ExecuteTab> createState() => _ExecuteTabState();
}

class _ExecuteTabState extends ConsumerState<_ExecuteTab> {
  final _pathController = TextEditingController();
  bool _executing = false;

  @override
  void dispose() {
    _pathController.dispose();
    super.dispose();
  }

  Future<void> _selectFolder() async {
    final result = await FilePicker.platform.getDirectoryPath();
    if (result != null) {
      _pathController.text = result;
      ref.read(workingDirProvider.notifier).state = result;
    }
  }

  Future<void> _execute() async {
    final patch = ref.read(selectedPatchProvider);
    final workingDir = ref.read(workingDirProvider);
    final dryRun = ref.read(dryRunProvider);

    if (patch == null || workingDir.isEmpty) return;

    setState(() => _executing = true);
    ref.read(executionProvider.notifier).setRunning();

    try {
      final summary = await executePatch(
        patch,
        workingDir,
        dryRun: dryRun,
        onLog: (msg, level) =>
            ref.read(executionProvider.notifier).addLog(msg, level),
      );
      ref.read(executionProvider.notifier).setComplete(summary);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(dryRun ? 'Dry run complete' : 'Execution complete'),
            backgroundColor: AppTheme.success,
          ),
        );
      }
    } catch (e) {
      ref.read(executionProvider.notifier).addLog('Error: $e', 'error');
    } finally {
      if (mounted) setState(() => _executing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final patch = ref.watch(selectedPatchProvider);
    final dryRun = ref.watch(dryRunProvider);
    final execution = ref.watch(executionProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _getStatusColor(execution.status).withAlpha(25),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getStatusIcon(execution.status),
                      color: _getStatusColor(execution.status),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getStatusText(execution.status),
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        if (patch != null)
                          Text(
                            patch.filePath.split('/').reversed.skip(1).first,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Working directory
          const Text(
            'Working Directory',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _pathController,
                  onChanged: (v) =>
                      ref.read(workingDirProvider.notifier).state = v,
                  decoration: const InputDecoration(
                    hintText: '/path/to/decompiled/apk',
                    prefixIcon: Icon(Icons.folder_outlined, size: 20),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _selectFolder,
                icon: const Icon(Icons.folder_open),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Options
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dry Run'),
                  subtitle: const Text('Preview without making changes'),
                  value: dryRun,
                  onChanged: (v) => ref.read(dryRunProvider.notifier).state = v,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Execute button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed:
                  patch != null &&
                      _pathController.text.isNotEmpty &&
                      !_executing
                  ? _execute
                  : null,
              icon: _executing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.play_arrow),
              label: Text(_executing ? 'Executing...' : 'Execute Patch'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
          ),

          // Summary
          if (execution.summary != null) ...[
            const SizedBox(height: 24),
            const Text(
              'Summary',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            _SummaryCard(summary: execution.summary!),
          ],
        ],
      ),
    );
  }

  Color _getStatusColor(ExecutionStatus status) {
    return switch (status) {
      ExecutionStatus.idle => AppTheme.muted,
      ExecutionStatus.running => AppTheme.warning,
      ExecutionStatus.success => AppTheme.success,
      ExecutionStatus.error => AppTheme.error,
    };
  }

  IconData _getStatusIcon(ExecutionStatus status) {
    return switch (status) {
      ExecutionStatus.idle => Icons.hourglass_empty,
      ExecutionStatus.running => Icons.sync,
      ExecutionStatus.success => Icons.check_circle,
      ExecutionStatus.error => Icons.error,
    };
  }

  String _getStatusText(ExecutionStatus status) {
    return switch (status) {
      ExecutionStatus.idle => 'Ready',
      ExecutionStatus.running => 'Executing...',
      ExecutionStatus.success => 'Success',
      ExecutionStatus.error => 'Error',
    };
  }
}

class _SummaryCard extends StatelessWidget {
  final ExecutionSummary summary;

  const _SummaryCard({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _SummaryRow(
              'Blocks Executed',
              '${summary.blocksExecuted}',
              Icons.check,
            ),
            _SummaryRow(
              'Files Modified',
              '${summary.filesModified.length}',
              Icons.edit,
            ),
            _SummaryRow(
              'Files Added',
              '${summary.filesAdded.length}',
              Icons.add,
            ),
            _SummaryRow(
              'Files Removed',
              '${summary.filesRemoved.length}',
              Icons.delete,
            ),
            _SummaryRow(
              'Variables',
              '${summary.variables.length}',
              Icons.data_object,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _SummaryRow(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppTheme.muted),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 13))),
          Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

/// Logs Tab
class _LogsTab extends ConsumerWidget {
  const _LogsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final execution = ref.watch(executionProvider);

    if (execution.logs.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.terminal, size: 48, color: AppTheme.muted),
            SizedBox(height: 16),
            Text('No logs yet', style: TextStyle(color: AppTheme.muted)),
            Text(
              'Execute a patch to see logs',
              style: TextStyle(fontSize: 12, color: AppTheme.muted),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: const BoxDecoration(
            color: AppTheme.surfaceVariant,
            border: Border(bottom: BorderSide(color: AppTheme.border)),
          ),
          child: Row(
            children: [
              const Icon(Icons.terminal, size: 16, color: AppTheme.muted),
              const SizedBox(width: 8),
              Text(
                '${execution.logs.length} entries',
                style: const TextStyle(fontSize: 12, color: AppTheme.muted),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 18),
                onPressed: () => ref.read(executionProvider.notifier).reset(),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ),

        // Logs
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: execution.logs.length,
            itemBuilder: (context, index) {
              final log = execution.logs[index];
              Color color = AppTheme.onSurface;
              if (log.contains('[error]')) color = AppTheme.error;
              if (log.contains('[warn]')) color = AppTheme.warning;
              if (log.contains('[success]')) color = AppTheme.success;

              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  log,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    color: color,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Empty State
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.primary.withAlpha(15),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.folder_open,
              size: 48,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'No Patch Selected',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Text(
            'Open the drawer to select a patch',
            style: TextStyle(color: AppTheme.muted),
          ),
          const SizedBox(height: 24),
          Builder(
            builder: (context) => OutlinedButton.icon(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
              label: const Text('Open Drawer'),
            ),
          ),
        ],
      ),
    );
  }
}
