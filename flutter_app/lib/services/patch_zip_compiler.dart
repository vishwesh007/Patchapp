/// Patch ZIP Compiler
/// Compiles patch content and resources into distributable ZIP
library;

import 'dart:io';
import 'dart:isolate';
import 'package:archive/archive.dart';
import 'package:path/path.dart' as p;

/// Parameters for isolate compilation
class CompileParams {
  final String outputPath;
  final String patchContent;
  final List<String> additionalFilePaths;
  final List<String> dexFilePaths;

  const CompileParams({
    required this.outputPath,
    required this.patchContent,
    this.additionalFilePaths = const [],
    this.dexFilePaths = const [],
  });
}

/// Result of patch compilation
class CompileResult {
  final bool success;
  final String? outputPath;
  final String? error;
  final int fileCount;

  const CompileResult.success(this.outputPath, this.fileCount)
      : success = true,
        error = null;

  const CompileResult.failure(this.error)
      : success = false,
        outputPath = null,
        fileCount = 0;
}

/// Compiles patch components into a distributable ZIP
class PatchZipCompiler {
  /// Compile patch to ZIP file
  static Future<CompileResult> compile({
    required String outputPath,
    required String patchContent,
    List<String> additionalFilePaths = const [],
    List<String> dexFilePaths = const [],
  }) async {
    try {
      final archive = Archive();
      int fileCount = 0;

      // Add patch.txt
      final patchBytes = patchContent.codeUnits;
      archive.addFile(ArchiveFile(
        'patch.txt',
        patchBytes.length,
        patchBytes,
      ));
      fileCount++;

      // Add DEX files
      for (final dexPath in dexFilePaths) {
        final dexFile = File(dexPath);
        if (await dexFile.exists()) {
          final bytes = await dexFile.readAsBytes();
          archive.addFile(ArchiveFile(
            p.basename(dexPath),
            bytes.length,
            bytes,
          ));
          fileCount++;
        }
      }

      // Add additional resource files
      for (final filePath in additionalFilePaths) {
        final file = File(filePath);
        if (await file.exists()) {
          final bytes = await file.readAsBytes();
          // Preserve relative path structure in files/ directory
          final archivePath = 'files/${p.basename(filePath)}';
          archive.addFile(ArchiveFile(
            archivePath,
            bytes.length,
            bytes,
          ));
          fileCount++;
        }
      }

      // Encode to ZIP
      final zipEncoder = ZipEncoder();
      final zipData = zipEncoder.encode(archive);

      if (zipData == null) {
        return const CompileResult.failure('Failed to encode ZIP archive');
      }

      // Write to file
      final outputFile = File(outputPath);
      await outputFile.parent.create(recursive: true);
      await outputFile.writeAsBytes(zipData);

      return CompileResult.success(outputPath, fileCount);
    } catch (e) {
      return CompileResult.failure('Compilation failed: $e');
    }
  }

  /// Compile in background isolate for heavy workloads
  static Future<CompileResult> compileInBackground({
    required String outputPath,
    required String patchContent,
    List<String> additionalFilePaths = const [],
    List<String> dexFilePaths = const [],
  }) async {
    final params = CompileParams(
      outputPath: outputPath,
      patchContent: patchContent,
      additionalFilePaths: additionalFilePaths,
      dexFilePaths: dexFilePaths,
    );

    return await Isolate.run(() => _compileInIsolate(params));
  }

  /// Isolate-safe compilation function
  static CompileResult _compileInIsolate(CompileParams params) {
    try {
      final archive = Archive();
      int fileCount = 0;

      // Add patch.txt
      final patchBytes = params.patchContent.codeUnits;
      archive.addFile(ArchiveFile(
        'patch.txt',
        patchBytes.length,
        patchBytes,
      ));
      fileCount++;

      // Add DEX files
      for (final dexPath in params.dexFilePaths) {
        final dexFile = File(dexPath);
        if (dexFile.existsSync()) {
          final bytes = dexFile.readAsBytesSync();
          archive.addFile(ArchiveFile(
            p.basename(dexPath),
            bytes.length,
            bytes,
          ));
          fileCount++;
        }
      }

      // Add additional resource files
      for (final filePath in params.additionalFilePaths) {
        final file = File(filePath);
        if (file.existsSync()) {
          final bytes = file.readAsBytesSync();
          final archivePath = 'files/${p.basename(filePath)}';
          archive.addFile(ArchiveFile(
            archivePath,
            bytes.length,
            bytes,
          ));
          fileCount++;
        }
      }

      // Encode to ZIP
      final zipEncoder = ZipEncoder();
      final zipData = zipEncoder.encode(archive);

      if (zipData == null) {
        return const CompileResult.failure('Failed to encode ZIP archive');
      }

      // Write to file
      final outputFile = File(params.outputPath);
      outputFile.parent.createSync(recursive: true);
      outputFile.writeAsBytesSync(zipData);

      return CompileResult.success(params.outputPath, fileCount);
    } catch (e) {
      return CompileResult.failure('Compilation failed: $e');
    }
  }

  /// Validate patch content before compilation
  static List<String> validatePatchContent(String content) {
    final errors = <String>[];

    if (content.isEmpty) {
      errors.add('Patch content is empty');
    }

    // Check for at least one block
    if (!content.contains('[') || !content.contains(']')) {
      errors.add('Patch has no blocks defined');
    }

    // Check for unclosed blocks
    final startBlocks =
        RegExp(r'\[([A-Z_]+)\]').allMatches(content).map((m) => m.group(1));
    final endBlocks =
        RegExp(r'\[/([A-Z_]+)\]').allMatches(content).map((m) => m.group(1));

    for (final block in startBlocks) {
      if (block != null && !endBlocks.contains(block)) {
        errors.add('Block [$block] is not closed');
      }
    }

    return errors;
  }
}
