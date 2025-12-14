/// Patch App Home Screen - Liquid Glass Design
/// Modern glassmorphism UI for APK patching
library;

import 'dart:io';
import 'dart:ui';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/parser/patch_parser.dart';
import 'package:patch_parser/providers/state_providers.dart';
import 'package:patch_parser/engine/executor.dart';
import 'package:patch_parser/services/asset_extractor.dart';
import 'package:patch_parser/services/patch_persistence.dart';
import 'package:patch_parser/widgets/liquid_glass.dart';
import 'package:path_provider/path_provider.dart';

class PatchAppHome extends ConsumerStatefulWidget {
  const PatchAppHome({super.key});

  @override
  ConsumerState<PatchAppHome> createState() => _PatchAppHomeState();
}

class _PatchAppHomeState extends ConsumerState<PatchAppHome> {
  int _currentTab = 0;
  bool _loadingPatches = true;
  int _patchCount = 0;

  @override
  void initState() {
    super.initState();
    _loadPatches();
  }

  Future<void> _loadPatches() async {
    try {
      await AssetExtractor.extractAllPatches(
        onProgress: (name, current, total) {
          debugPrint('Extracting: $name ($current/$total)');
        },
      );
    } catch (e) {
      debugPrint('Failed to extract bundled assets: $e');
    }

    try {
      final count = await ref.read(patchesProvider.notifier).loadBundledPatches();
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

    final possiblePaths = [
      '/storage/emulated/0/Patchapp/patches',
      '/storage/emulated/0/Download/Patchapp/patches',
      '/sdcard/Patchapp/patches',
    ];

    for (final patchDir in possiblePaths) {
      final dir = Directory(patchDir);
      if (await dir.exists()) {
        final count = await ref.read(patchesProvider.notifier).loadFromDirectory(patchDir);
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
      debugPrint('[PatchAppHome] Loading ${paths.length} persisted patches');
      
      for (final path in paths) {
        try {
          final file = File(path);
          if (!await file.exists()) {
            debugPrint('[PatchAppHome] Persisted file not found, removing: $path');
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
              debugPrint('[PatchAppHome] Restored persisted patch: $path');
            }
          }
        } catch (e) {
          debugPrint('[PatchAppHome] Error loading persisted patch $path: $e');
        }
      }
    } catch (e) {
      debugPrint('[PatchAppHome] Error loading persisted patches: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1A2E),
              Color(0xFF16213E),
              Color(0xFF0F3460),
              Color(0xFF1A1A2E),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Animated gradient orbs
            _buildGradientOrbs(),
            // Main content
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: IndexedStack(
                      index: _currentTab,
                      children: [
                        _PatchesTab(
                          loadingPatches: _loadingPatches,
                          patchCount: _patchCount,
                        ),
                        const _ExecuteGlassTab(),
                        const _LogsGlassTab(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Bottom nav
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: GlassNavBar(
                currentIndex: _currentTab,
                onTap: (index) => setState(() => _currentTab = index),
                items: const [
                  GlassNavItem(icon: Icons.code, label: 'Patches'),
                  GlassNavItem(icon: Icons.play_circle_outline, label: 'Execute'),
                  GlassNavItem(icon: Icons.terminal, label: 'Logs'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGradientOrbs() {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -100,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF5FBDAF).withValues(alpha: 0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 100,
          left: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF7C4DFF).withValues(alpha: 0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 200,
          left: 100,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFFFF6B6B).withValues(alpha: 0.15),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    final selectedPatch = ref.watch(selectedPatchProvider);
    final patchName = selectedPatch != null
        ? selectedPatch.filePath.split('/').reversed.skip(1).first
        : 'PatchApp';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: LiquidGlass(
        blur: 20,
        opacity: 0.1,
        tintColor: Colors.white,
        borderRadius: BorderRadius.circular(20),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // Logo
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5FBDAF), Color(0xFF3D9B8E)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.build_circle, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            // Title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    patchName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (selectedPatch != null)
                    Text(
                      '${selectedPatch.blocks.length} blocks',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                ],
              ),
            ),
            // Status
            if (_loadingPatches)
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(Color(0xFF5FBDAF)),
                ),
              )
            else if (_patchCount > 0)
              GlassButton(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                blur: 10,
                child: Text(
                  '$_patchCount patches',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Patches Tab with glass cards
class _PatchesTab extends ConsumerWidget {
  final bool loadingPatches;
  final int patchCount;

  const _PatchesTab({
    required this.loadingPatches,
    required this.patchCount,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final patches = ref.watch(patchesProvider);
    final selectedIndex = ref.watch(selectedPatchIndexProvider);
    final selectedPatch = ref.watch(selectedPatchProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats row
          Row(
            children: [
              Expanded(
                child: _GlassStatCard(
                  icon: Icons.folder_outlined,
                  label: 'Patches',
                  value: patchCount.toString(),
                  color: const Color(0xFF5FBDAF),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlassStatCard(
                  icon: Icons.code,
                  label: 'Blocks',
                  value: selectedPatch?.blocks.length.toString() ?? '0',
                  color: const Color(0xFF7C4DFF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Patches list
          Expanded(
            child: loadingPatches
                ? const SkeletonList(
                    itemCount: 5,
                    itemHeight: 80,
                  )
                : patches.isEmpty
                    ? _buildEmptyState(context, ref)
                    : ListView.builder(
                        itemCount: patches.length,
                        itemBuilder: (context, index) {
                          final patch = patches[index];
                          final isSelected = selectedIndex == index;
                          return _PatchGlassCard(
                            patch: patch,
                            isSelected: isSelected,
                            onTap: () {
                              ref.read(selectedPatchIndexProvider.notifier).state = index;
                            },
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref) {
    return Center(
      child: GlassCard(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.folder_off_outlined,
              size: 64,
              color: Colors.white.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 16),
            const Text(
              'No patches found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Load patches to get started',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 24),
            GlassButton(
              onPressed: () => _loadPatch(context, ref),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.add, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Load Patch',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadPatch(BuildContext context, WidgetRef ref) async {
    debugPrint('[LoadPatch] Starting patch load...');
    
    try {
      debugPrint('[LoadPatch] Opening file picker...');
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
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error: Could not access selected file'),
              backgroundColor: Color(0xFFFF6B6B),
            ),
          );
        }
        return;
      }

      String patchContent;
      String patchPath;

      // Check if it's a ZIP file
      if (filePath.toLowerCase().endsWith('.zip')) {
        debugPrint('[LoadPatch] ZIP file detected, extracting...');
        final extractedDir = await _extractZipPatch(filePath);
        if (extractedDir == null) {
          debugPrint('[LoadPatch] ERROR: Failed to extract ZIP');
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to extract ZIP file'),
                backgroundColor: Color(0xFFFF6B6B),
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
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No patch.txt found in ZIP'),
                  backgroundColor: Color(0xFFFF6B6B),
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
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No patch.txt found in selected location'),
                  backgroundColor: Color(0xFFFF6B6B),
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

      if (parseResult.success && parseResult.data != null) {
        ref.read(patchesProvider.notifier).addPatch(parseResult.data!);
        final patches = ref.read(patchesProvider);
        ref.read(selectedPatchIndexProvider.notifier).state = patches.length - 1;
        
        // Persist the patch path so it survives app restart
        await PatchPersistenceService.addPatchPath(patchPath);
        
        debugPrint('[LoadPatch] SUCCESS: Patch added. Total patches: ${patches.length}');
        debugPrint('[LoadPatch] Patch blocks: ${parseResult.data!.blocks.length}');
        debugPrint('[LoadPatch] Patch author: ${parseResult.data!.metadata.author}');
        
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Loaded: ${parseResult.data!.metadata.author}\'s patch (${parseResult.data!.blocks.length} blocks)',
              ),
              backgroundColor: const Color(0xFF5FBDAF),
            ),
          );
        }
      } else {
        debugPrint('[LoadPatch] ERROR: Parse failed - ${parseResult.error}');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Parse error: ${parseResult.error ?? "Unknown error"}'),
              backgroundColor: const Color(0xFFFF6B6B),
            ),
          );
        }
      }
    } catch (e, stackTrace) {
      debugPrint('[LoadPatch] EXCEPTION: $e');
      debugPrint('[LoadPatch] Stack trace: $stackTrace');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading patch: $e'),
            backgroundColor: const Color(0xFFFF6B6B),
          ),
        );
      }
    }
  }

  /// Extract ZIP file to persistent app directory and return path
  static Future<String?> _extractZipPatch(String zipPath) async {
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
  static Future<String?> _copyToPersistentStorage(String sourcePath) async {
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
}

class _GlassStatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _GlassStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PatchGlassCard extends StatelessWidget {
  final PatchFile patch;
  final bool isSelected;
  final VoidCallback onTap;

  const _PatchGlassCard({
    required this.patch,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final name = _getPatchName(patch.filePath);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        onTap: onTap,
        color: isSelected ? const Color(0xFF5FBDAF) : Colors.white,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.2)
                    : const Color(0xFF5FBDAF).withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.description_outlined,
                color: isSelected ? Colors.white : const Color(0xFF5FBDAF),
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'by ${patch.metadata.author}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${patch.blocks.length}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getPatchName(String filePath) {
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

/// Execute Tab with glass styling
class _ExecuteGlassTab extends ConsumerStatefulWidget {
  const _ExecuteGlassTab();

  @override
  ConsumerState<_ExecuteGlassTab> createState() => _ExecuteGlassTabState();
}

class _ExecuteGlassTabState extends ConsumerState<_ExecuteGlassTab> {
  bool _executing = false;
  String? _apkPath;
  String? _status;

  @override
  Widget build(BuildContext context) {
    final selectedPatch = ref.watch(selectedPatchProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // APK Selection
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF6B6B).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.android,
                          color: Color(0xFFFF6B6B),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Select APK',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GlassButton(
                    onPressed: _selectApk,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.folder_open, color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          _apkPath != null ? 'APK Selected' : 'Choose APK File',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  if (_apkPath != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _apkPath!.split('/').last,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Patch Info
            if (selectedPatch != null)
              GlassCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5FBDAF).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.code,
                            color: Color(0xFF5FBDAF),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Selected Patch',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _InfoRow('Author', selectedPatch.metadata.author),
                    _InfoRow('Blocks', '${selectedPatch.blocks.length}'),
                    _InfoRow('Filter', selectedPatch.metadata.packageFilter),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            // Execute Button
            if (selectedPatch != null && _apkPath != null)
              Center(
                child: GlassButton(
                  onPressed: _executing ? null : () => _execute(selectedPatch),
                  color: const Color(0xFF5FBDAF),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  child: _executing
                      ? const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation(Colors.white),
                              ),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Executing...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        )
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.play_arrow, color: Colors.white, size: 24),
                            SizedBox(width: 8),
                            Text(
                              'Execute Patch',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            // Status
            if (_status != null) ...[
              const SizedBox(height: 16),
              GlassCard(
                padding: const EdgeInsets.all(16),
                color: const Color(0xFF7C4DFF),
                child: Text(
                  _status!,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _selectApk() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['apk'],
      );
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _apkPath = result.files.first.path;
        });
      }
    } catch (e) {
      debugPrint('Error selecting APK: $e');
    }
  }

  Future<void> _execute(PatchFile patch) async {
    if (_apkPath == null) return;

    setState(() {
      _executing = true;
      _status = 'Starting execution...';
    });

    try {
      // Resolve patch directory - handle both bundled assets and filesystem paths
      String patchDirectory;
      final filePath = patch.filePath.replaceAll('\\', '/');
      
      if (filePath.startsWith('assets/patches/')) {
        // Bundled asset - resolve to extracted cache directory
        final tempDir = await getTemporaryDirectory();
        final patchName = filePath.split('/')[2]; // Get patch folder name
        patchDirectory = '${tempDir.path}/patches/$patchName';
      } else {
        // Filesystem path - use parent directory
        final patchDir = filePath.split('/');
        patchDir.removeLast(); // Remove filename
        patchDirectory = patchDir.join('/');
      }

      // For now, use the APK path directory as working directory
      // In a real scenario, this would be the decompiled APK directory
      final workingDir = _apkPath!.replaceAll('\\', '/').split('/');
      workingDir.removeLast();
      final workingDirectory = workingDir.join('/');

      final options = ExecutorOptions(
        workingDirectory: workingDirectory,
        patchDirectory: patchDirectory,
        dryRun: true, // Dry run for safety
        onLog: (msg, level) {
          if (mounted) {
            setState(() => _status = msg);
            ref.read(logsProvider.notifier).addLog('[$level] $msg');
          }
        },
      );

      final executor = PatchExecutor(options);
      final result = await executor.execute(patch);

      if (mounted) {
        setState(() {
          _status = result.success
              ? 'Execution completed! ${result.blocksExecuted} blocks executed.'
              : 'Execution failed: ${result.errors.join(", ")}';
          _executing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _status = 'Error: $e';
          _executing = false;
        });
      }
    }
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// Logs Tab with glass styling
class _LogsGlassTab extends ConsumerWidget {
  const _LogsGlassTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logs = ref.watch(logsProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Execution Logs',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              GlassButton(
                onPressed: () => ref.read(logsProvider.notifier).clear(),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: const Text(
                  'Clear',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Logs
          Expanded(
            child: GlassCard(
              padding: const EdgeInsets.all(16),
              child: logs.isEmpty
                  ? Center(
                      child: Text(
                        'No logs yet',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: logs.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            logs[index],
                            style: const TextStyle(
                              fontSize: 12,
                              fontFamily: 'monospace',
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
