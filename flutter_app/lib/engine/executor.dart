/// Patch Executor Engine
/// Optimized with glob pattern matching and parallel processing
library;

import 'dart:io';
import 'dart:async';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/engine/variable_context.dart';
import 'package:patch_parser/services/dex_executor.dart';
import 'package:patch_parser/services/background_executor.dart';
import 'package:archive/archive.dart';

/// Executor options
class ExecutorOptions {
  final String workingDirectory;
  final String patchDirectory;
  final String? packageName;
  final bool dryRun;
  final void Function(String message, String level)? onLog;

  const ExecutorOptions({
    required this.workingDirectory,
    required this.patchDirectory,
    this.packageName,
    this.dryRun = false,
    this.onLog,
  });
}

/// Patch executor class
class PatchExecutor {
  final ExecutorOptions options;
  final VariableContext _context = VariableContext();
  final List<String> _logs = [];
  final List<String> _errors = [];
  final Set<String> _filesModified = {};
  final Set<String> _filesAdded = {};
  final Set<String> _filesRemoved = {};
  String _manifestContent = '';
  String? _packageName;

  PatchExecutor(this.options);

  void _log(String message, {String level = 'info'}) {
    final logMessage = '[$level] $message';
    _logs.add(logMessage);
    options.onLog?.call(message, level);
  }

  /// Execute a patch
  Future<ExecutionSummary> execute(PatchFile patch) async {
    _logs.clear();
    _errors.clear();
    _filesModified.clear();
    _filesAdded.clear();
    _filesRemoved.clear();
    _context.clear();

    // Extract patch name from file path
    final patchName = path.basename(path.dirname(patch.filePath));

    // Start background service for Android
    await BackgroundExecutionService.start(
      patchName: patchName.isEmpty ? 'Patch' : patchName,
      totalBlocks: patch.blocks.length,
    );

    _log('Starting execution of patch: ${patch.filePath}');
    _log(
      'Author: ${patch.metadata.author}, Engine Version: ${patch.metadata.minEngineVersion}',
    );

    // Load AndroidManifest.xml
    final manifestPath = path.join(
      options.workingDirectory,
      'AndroidManifest.xml',
    );
    final manifestFile = File(manifestPath);
    if (await manifestFile.exists()) {
      _manifestContent = await manifestFile.readAsString();

      // Extract package name
      _packageName = options.packageName;
      if (_packageName == null) {
        final match = RegExp(r'package="([^"]+)"').firstMatch(_manifestContent);
        if (match != null) {
          _packageName = match.group(1);
          _log('Detected package name: $_packageName');
        }
      }
    }

    // Build block index for GOTO
    final blockIndex = <String, int>{};
    for (int i = 0; i < patch.blocks.length; i++) {
      final block = patch.blocks[i];
      if (block.name != null && block.name!.isNotEmpty) {
        blockIndex[block.name!] = i;
      }
    }

    // Execute blocks
    int blocksExecuted = 0;
    int blocksSkipped = 0;
    int currentIndex = 0;

    while (currentIndex < patch.blocks.length) {
      final block = patch.blocks[currentIndex];

      // Update progress in background service
      await BackgroundExecutionService.updateProgress(
        blockIndex: currentIndex + 1,
        blockName: block.name ?? block.type.name,
      );

      try {
        final result = await _executeBlock(block);

        if (result.gotoTarget != null) {
          final targetIndex = blockIndex[result.gotoTarget];
          if (targetIndex != null) {
            _log('Jumping to block: ${result.gotoTarget}');
            currentIndex = targetIndex;
            continue;
          } else {
            _log('GOTO target not found: ${result.gotoTarget}', level: 'warn');
          }
        }

        if (result.executed) {
          blocksExecuted++;
        } else {
          blocksSkipped++;
        }
      } catch (e) {
        final errorMsg = 'Error executing block ${block.type.name}: $e';
        _log(errorMsg, level: 'error');
        _errors.add(errorMsg);
      }

      currentIndex++;
    }

    _log(
      'Execution complete. Executed: $blocksExecuted, Skipped: $blocksSkipped',
    );

    final summary = ExecutionSummary(
      success: _errors.isEmpty,
      blocksExecuted: blocksExecuted,
      blocksSkipped: blocksSkipped,
      filesModified: _filesModified.toList(),
      filesAdded: _filesAdded.toList(),
      filesRemoved: _filesRemoved.toList(),
      variables: _context.getAllVariables(),
      errors: _errors,
      logs: _logs,
    );

    // Complete background service
    await BackgroundExecutionService.complete(
      success: summary.success,
      summary:
          'Executed $blocksExecuted blocks, ${_filesModified.length} files modified',
    );

    return summary;
  }

  Future<_BlockResult> _executeBlock(PatchBlock block) async {
    switch (block.type) {
      case BlockType.matchReplace:
        return _executeMatchReplace(block as MatchReplaceBlock);
      case BlockType.matchAssign:
        return _executeMatchAssign(block as MatchAssignBlock);
      case BlockType.matchGoto:
        return _executeMatchGoto(block as MatchGotoBlock);
      case BlockType.goto:
        return _executeGoto(block as GotoBlock);
      case BlockType.addFiles:
        return _executeAddFiles(block as AddFilesBlock);
      case BlockType.removeFiles:
        return _executeRemoveFiles(block as RemoveFilesBlock);
      case BlockType.signatureRevise:
        return _executeSignatureRevise(block as SignatureReviseBlock);
      case BlockType.executeDex:
        return _executeExecuteDex(block as ExecuteDexBlock);
    }
  }

  Future<_BlockResult> _executeMatchReplace(MatchReplaceBlock block) async {
    _log('Executing MATCH_REPLACE on: ${block.target}');

    final targetFiles = await _resolveTargetFiles(block.target);
    if (targetFiles.isEmpty) {
      _log('No files matched target: ${block.target}', level: 'warn');
      return _BlockResult(executed: false);
    }

    _log('Processing ${targetFiles.length} files...');
    final matchPattern = interpolate(
      block.match,
      _context,
      packageName: _packageName,
    );
    final replacePattern = block.replace;
    final regex = block.isRegex ? RegExp(matchPattern) : null;

    // Process files in parallel batches for speed
    const batchSize = 20;
    int filesChanged = 0;

    for (int i = 0; i < targetFiles.length; i += batchSize) {
      final batch = targetFiles.skip(i).take(batchSize).toList();

      final results = await Future.wait(
        batch.map(
          (filePath) => _processFileReplace(
            filePath,
            matchPattern,
            replacePattern,
            regex,
          ),
        ),
      );

      for (final result in results) {
        if (result != null) {
          _filesModified.add(result);
          filesChanged++;
        }
      }
    }

    _log('MATCH_REPLACE complete: $filesChanged files modified');
    return _BlockResult(executed: filesChanged > 0);
  }

  /// Process a single file for MATCH_REPLACE - optimized for parallel execution
  Future<String?> _processFileReplace(
    String filePath,
    String matchPattern,
    String replacePattern,
    RegExp? regex,
  ) async {
    try {
      final file = File(filePath);
      final content = await file.readAsString();
      String newContent;

      if (regex != null) {
        // For regex, we need to handle capture groups per-file
        final localContext = _context.clone();
        newContent = content.replaceAllMapped(regex, (match) {
          localContext.setCaptureGroups(match);
          return interpolate(
            replacePattern,
            localContext,
            packageName: _packageName,
          );
        });
      } else {
        final replaceValue = interpolate(
          replacePattern,
          _context,
          packageName: _packageName,
        );
        newContent = content.replaceAll(matchPattern, replaceValue);
      }

      if (content != newContent) {
        if (!options.dryRun) {
          await file.writeAsString(newContent);
        }
        return filePath;
      }
    } catch (e) {
      _log('Error processing file $filePath: $e', level: 'error');
    }
    return null;
  }

  Future<_BlockResult> _executeMatchAssign(MatchAssignBlock block) async {
    _log('Executing MATCH_ASSIGN on: ${block.target}');

    final targetFiles = await _resolveTargetFiles(block.target);
    if (targetFiles.isEmpty) {
      _log('No files matched target: ${block.target}', level: 'warn');
      return _BlockResult(executed: false);
    }

    final matchPattern = interpolate(
      block.match,
      _context,
      packageName: _packageName,
    );
    bool matched = false;

    for (final filePath in targetFiles) {
      try {
        final file = File(filePath);
        final content = await file.readAsString();

        if (block.isRegex) {
          final regex = RegExp(matchPattern);
          final match = regex.firstMatch(content);

          if (match != null) {
            _context.setCaptureGroups(match);
            matched = true;

            for (final entry in block.assignments.entries) {
              final value = interpolate(
                entry.value,
                _context,
                packageName: _packageName,
              );
              _context.setVariable(entry.key, value);
              _log('Set variable ${entry.key} = $value');
            }
            break;
          }
        } else {
          if (content.contains(matchPattern)) {
            matched = true;
            for (final entry in block.assignments.entries) {
              _context.setVariable(entry.key, entry.value);
              _log('Set variable ${entry.key} = ${entry.value}');
            }
            break;
          }
        }
      } catch (e) {
        _log('Error processing file $filePath: $e', level: 'error');
      }
    }

    return _BlockResult(executed: matched);
  }

  Future<_BlockResult> _executeMatchGoto(MatchGotoBlock block) async {
    _log('Executing MATCH_GOTO on: ${block.target}');

    final targetFiles = await _resolveTargetFiles(block.target);
    final matchPattern = interpolate(
      block.match,
      _context,
      packageName: _packageName,
    );

    for (final filePath in targetFiles) {
      try {
        final file = File(filePath);
        final content = await file.readAsString();

        bool matched;
        if (block.isRegex) {
          matched = RegExp(matchPattern).hasMatch(content);
        } else {
          matched = content.contains(matchPattern);
        }

        if (matched) {
          _log('Pattern matched, jumping to: ${block.gotoTarget}');
          return _BlockResult(executed: true, gotoTarget: block.gotoTarget);
        }
      } catch (e) {
        _log('Error processing file $filePath: $e', level: 'error');
      }
    }

    _log('Pattern not matched, continuing');
    return _BlockResult(executed: false);
  }

  Future<_BlockResult> _executeGoto(GotoBlock block) async {
    _log('Executing GOTO: ${block.gotoTarget}');
    return _BlockResult(executed: true, gotoTarget: block.gotoTarget);
  }

  Future<_BlockResult> _executeAddFiles(AddFilesBlock block) async {
    _log('Executing ADD_FILES: ${block.source} -> ${block.target}');

    final sourcePath = path.join(options.patchDirectory, block.source);
    final targetPath = path.join(options.workingDirectory, block.target);

    final sourceFile = File(sourcePath);
    if (!await sourceFile.exists()) {
      _log('Source file not found: $sourcePath', level: 'error');
      return _BlockResult(executed: false);
    }

    try {
      if (block.extract && block.source.endsWith('.zip')) {
        _log('Extracting archive: ${block.source}');
        if (!options.dryRun) {
          await _extractZip(sourcePath, targetPath);
        }
        _filesAdded.add(targetPath);
      } else {
        if (!options.dryRun) {
          final targetDir = Directory(path.dirname(targetPath));
          if (!await targetDir.exists()) {
            await targetDir.create(recursive: true);
          }
          await sourceFile.copy(targetPath);
        }
        _filesAdded.add(targetPath);
        _log('Copied: ${block.source} -> ${block.target}');
      }
      return _BlockResult(executed: true);
    } catch (e) {
      _log('Error adding files: $e', level: 'error');
      return _BlockResult(executed: false);
    }
  }

  Future<_BlockResult> _executeRemoveFiles(RemoveFilesBlock block) async {
    _log('Executing REMOVE_FILES: ${block.targets.join(", ")}');

    int removed = 0;

    for (final target in block.targets) {
      final targetPath = path.join(options.workingDirectory, target);

      try {
        final file = File(targetPath);
        final dir = Directory(targetPath);

        if (await file.exists()) {
          if (!options.dryRun) {
            await file.delete();
          }
          _filesRemoved.add(targetPath);
          removed++;
          _log('Removed: $target');
        } else if (await dir.exists()) {
          if (!options.dryRun) {
            await dir.delete(recursive: true);
          }
          _filesRemoved.add(targetPath);
          removed++;
          _log('Removed directory: $target');
        } else {
          _log('File not found (skipping): $target', level: 'warn');
        }
      } catch (e) {
        _log('Error removing $target: $e', level: 'error');
      }
    }

    return _BlockResult(executed: removed > 0);
  }

  Future<_BlockResult> _executeSignatureRevise(
    SignatureReviseBlock block,
  ) async {
    _log('Executing SIGNATURE_REVISE on: ${block.target}');
    _filesModified.add(path.join(options.workingDirectory, block.target));
    _log('Signature revise marked for: ${block.target}');
    return _BlockResult(executed: true);
  }

  Future<_BlockResult> _executeExecuteDex(ExecuteDexBlock block) async {
    _log('EXECUTE_DEX: ${block.script}');
    _log('  Main class: ${block.mainClass}');
    _log('  Entrance: ${block.entrance}');
    _log('  Param: ${block.param}');

    // Resolve DEX path
    final dexPath = path.join(options.patchDirectory, block.script);

    if (!await File(dexPath).exists()) {
      _log('DEX file not found: $dexPath', level: 'error');
      return _BlockResult(executed: false);
    }

    // Check if native DEX execution is available
    final isAvailable = await DexExecutorService.isAvailable();

    if (isAvailable && !options.dryRun) {
      _log('Executing DEX natively...');
      final result = await DexExecutorService.executeDex(
        dexPath: dexPath,
        mainClass: block.mainClass,
        entrance: block.entrance,
        workingDir: options.workingDirectory,
        param: block.param,
        variables: _context.getAllVariables(),
      );

      if (result.success) {
        _log('DEX execution successful');
        if (result.output != null && result.output!.isNotEmpty) {
          _log('Output: ${result.output}');
        }
        return _BlockResult(executed: true);
      } else {
        _log('DEX execution failed: ${result.error}', level: 'error');
        return _BlockResult(executed: false);
      }
    } else {
      // Simulate DEX execution for testing/dry run
      _log('Simulating DEX execution (native not available or dry run)...');
      final result = await DexExecutorService.simulateDex(
        dexPath: dexPath,
        mainClass: block.mainClass,
        entrance: block.entrance,
        workingDir: options.workingDirectory,
        param: block.param,
      );

      _log(result.output ?? 'Simulated DEX execution');
      return _BlockResult(executed: true);
    }
  }

  Future<List<String>> _resolveTargetFiles(String target) async {
    // Handle special targets
    if (target == '[LAUNCHER_ACTIVITIES]') {
      return _resolveLauncherActivities();
    }

    // Handle glob patterns
    if (target.contains('*')) {
      return _resolveGlobPattern(target);
    }

    // Direct file path
    final directPath = path.join(options.workingDirectory, target);
    if (await File(directPath).exists()) {
      return [directPath];
    }

    return [];
  }

  Future<List<String>> _resolveLauncherActivities() async {
    final activities = <String>[];

    if (_manifestContent.isNotEmpty) {
      final regex = RegExp(
        r'<activity[^>]+android:name="([^"]+)"[^>]*>[\s\S]*?<category[^>]+android:name="android\.intent\.category\.LAUNCHER"',
      );

      for (final match in regex.allMatches(_manifestContent)) {
        activities.add(match.group(1)!);
      }
    }

    final resolvedPaths = <String>[];
    for (final activity in activities) {
      final smaliPath = '${activity.replaceAll('.', '/')}.smali';

      // Check in smali directories
      final workDir = Directory(options.workingDirectory);
      await for (final entity in workDir.list()) {
        if (entity is Directory &&
            path.basename(entity.path).startsWith('smali')) {
          final fullPath = path.join(entity.path, smaliPath);
          if (await File(fullPath).exists()) {
            resolvedPaths.add(fullPath);
          }
        }
      }
    }

    return resolvedPaths;
  }

  Future<List<String>> _resolveGlobPattern(String pattern) async {
    final results = <String>[];
    _log('Resolving glob pattern: $pattern');

    // Handle smali*/*.smali or smali*/**/*.smali patterns
    if (pattern.startsWith('smali')) {
      final smaliPattern = RegExp(r'^smali\*?(.*)$');
      final match = smaliPattern.firstMatch(pattern);

      if (match != null) {
        final subPattern = match.group(1) ?? '';
        _log('smali subPattern: $subPattern');

        // Find all smali directories
        final workDir = Directory(options.workingDirectory);
        if (!await workDir.exists()) {
          _log(
            'Working directory does not exist: ${options.workingDirectory}',
            level: 'error',
          );
          return results;
        }

        await for (final entity in workDir.list()) {
          if (entity is Directory &&
              path.basename(entity.path).startsWith('smali')) {
            _log('Found smali directory: ${entity.path}');

            // Get files matching the sub-pattern
            final matches = await _matchFilesInDir(entity.path, subPattern);
            _log('Found ${matches.length} files in ${entity.path}');
            results.addAll(matches);
          }
        }

        return results;
      }
    }

    // Handle res/layout* pattern
    if (pattern.contains('layout*')) {
      final resDir = Directory(path.join(options.workingDirectory, 'res'));
      if (await resDir.exists()) {
        await for (final entity in resDir.list()) {
          if (entity is Directory &&
              path.basename(entity.path).startsWith('layout')) {
            final subPattern = pattern.split('layout*').last;
            final matches = await _matchFilesInDir(
              entity.path,
              subPattern.startsWith('/') ? subPattern.substring(1) : subPattern,
            );
            results.addAll(matches);
          }
        }
      }
      return results;
    }

    // Handle generic glob patterns like *.smali or path/*.txt
    final parts = pattern.split('/');
    var currentDir = options.workingDirectory;

    for (int i = 0; i < parts.length - 1; i++) {
      final part = parts[i];
      if (part.contains('*')) {
        // Wildcard in directory name
        final dir = Directory(currentDir);
        if (await dir.exists()) {
          await for (final entity in dir.list()) {
            if (entity is Directory &&
                _matchGlobPart(path.basename(entity.path), part)) {
              final remaining = parts.sublist(i + 1).join('/');
              final subResults = await _resolveGlobPattern(
                path.join(
                  path.relative(entity.path, from: options.workingDirectory),
                  remaining,
                ),
              );
              results.addAll(subResults);
            }
          }
        }
        return results;
      } else {
        currentDir = path.join(currentDir, part);
      }
    }

    // Match files in final directory
    final filePattern = parts.last;
    final dir = Directory(currentDir);
    if (await dir.exists()) {
      await for (final entity in dir.list(recursive: true)) {
        if (entity is File &&
            _matchGlobPart(path.basename(entity.path), filePattern)) {
          results.add(entity.path);
        }
      }
    }

    return results;
  }

  Future<List<String>> _matchFilesInDir(String dir, String pattern) async {
    final results = <String>[];
    final directory = Directory(dir);

    if (!await directory.exists()) {
      return results;
    }

    // Clean up pattern - remove leading slash or backslash
    var cleanPattern = pattern;
    while (cleanPattern.startsWith('/') || cleanPattern.startsWith('\\')) {
      cleanPattern = cleanPattern.substring(1);
    }

    _log('Matching files in $dir with pattern: $cleanPattern');

    // If pattern contains path separators, handle it
    if (cleanPattern.contains('/')) {
      final parts = cleanPattern.split('/');
      final filePattern = parts.last;

      // Recursively search
      await for (final entity in directory.list(recursive: true)) {
        if (entity is File) {
          final fileName = path.basename(entity.path);
          if (_matchGlobPart(fileName, filePattern)) {
            results.add(entity.path);
          }
        }
      }
    } else {
      // Simple pattern like *.smali
      await for (final entity in directory.list(recursive: true)) {
        if (entity is File) {
          final fileName = path.basename(entity.path);
          if (_matchGlobPart(fileName, cleanPattern)) {
            results.add(entity.path);
          }
        }
      }
    }

    return results;
  }

  bool _matchGlobPart(String name, String pattern) {
    if (pattern.isEmpty || pattern == '*') return true;

    // *.ext pattern
    if (pattern.startsWith('*.')) {
      return name.endsWith(pattern.substring(1));
    }

    // prefix* pattern
    if (pattern.endsWith('*') && !pattern.startsWith('*')) {
      return name.startsWith(pattern.substring(0, pattern.length - 1));
    }

    // *suffix pattern
    if (pattern.startsWith('*') && !pattern.endsWith('*')) {
      return name.endsWith(pattern.substring(1));
    }

    // *contains* pattern
    if (pattern.startsWith('*') && pattern.endsWith('*')) {
      return name.contains(pattern.substring(1, pattern.length - 1));
    }

    // Exact match or simple contains
    return name == pattern || name.contains(pattern.replaceAll('*', ''));
  }

  Future<void> _extractZip(String zipPath, String destPath) async {
    _log('Extracting ZIP: $zipPath -> $destPath');

    final bytes = await File(zipPath).readAsBytes();
    final archive = ZipDecoder().decodeBytes(bytes);

    _log('Archive contains ${archive.files.length} files');
    int filesExtracted = 0;
    int dirsCreated = 0;

    // Ensure destination exists
    final destDir = Directory(destPath);
    if (!await destDir.exists()) {
      await destDir.create(recursive: true);
    }

    for (final file in archive) {
      // Clean up the filename - handle both / and \ separators
      final cleanName = file.name.replaceAll('\\', '/');
      final filename = path.join(destPath, cleanName);

      if (file.isFile) {
        try {
          final outFile = File(filename);
          // Create parent directories
          final parentDir = Directory(path.dirname(filename));
          if (!await parentDir.exists()) {
            await parentDir.create(recursive: true);
          }
          // Write file content
          final content = file.content;
          await outFile.writeAsBytes(content as List<int>);
          filesExtracted++;
          _log('  Extracted: $cleanName');
        } catch (e) {
          _log('  Error extracting $cleanName: $e', level: 'error');
        }
      } else {
        // Directory entry
        try {
          final dir = Directory(filename);
          if (!await dir.exists()) {
            await dir.create(recursive: true);
            dirsCreated++;
          }
        } catch (e) {
          _log('  Error creating directory $cleanName: $e', level: 'error');
        }
      }
    }

    _log(
      'ZIP extraction complete: $filesExtracted files, $dirsCreated directories',
    );
  }
}

class _BlockResult {
  final bool executed;
  final String? gotoTarget;

  const _BlockResult({required this.executed, this.gotoTarget});
}

/// Convenience function
Future<ExecutionSummary> executePatch(
  PatchFile patch,
  String workingDirectory, {
  String? patchDirectory,
  bool dryRun = false,
  void Function(String, String)? onLog,
}) async {
  // Resolve patch directory - handle bundled assets vs filesystem paths
  String resolvedPatchDir;
  if (patchDirectory != null) {
    resolvedPatchDir = patchDirectory;
  } else {
    final filePath = patch.filePath.replaceAll('\\', '/');
    if (filePath.startsWith('assets/patches/')) {
      // Bundled asset - resolve to extracted cache directory
      final tempDir = await getTemporaryDirectory();
      final patchName = filePath.split('/')[2]; // Get patch folder name
      resolvedPatchDir = '${tempDir.path}/patches/$patchName';
    } else {
      // Filesystem path - use parent directory
      resolvedPatchDir = path.dirname(filePath);
    }
  }

  final executor = PatchExecutor(
    ExecutorOptions(
      workingDirectory: workingDirectory,
      patchDirectory: resolvedPatchDir,
      dryRun: dryRun,
      onLog: onLog,
    ),
  );

  return executor.execute(patch);
}
