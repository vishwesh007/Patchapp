/// Asset Extractor
/// Extracts bundled patch assets to a writable directory.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

typedef AssetExtractionProgress =
    void Function(String name, int current, int total);

class AssetExtractor {
  static Future<Directory> _defaultOutputDir() async {
    final base = await getTemporaryDirectory();
    final out = Directory(p.join(base.path, 'patches'));
    if (!await out.exists()) {
      await out.create(recursive: true);
    }
    return out;
  }

  /// Extracts all bundled patches under `assets/patches/` into a cache directory.
  ///
  /// Returns the extraction root directory path.
  static Future<Directory> extractAllPatches({
    Directory? outputDir,
    AssetExtractionProgress? onProgress,
  }) async {
    final out = outputDir ?? await _defaultOutputDir();

    final manifestStr = await rootBundle.loadString(
      'assets/patches_manifest.json',
    );
    final manifest = jsonDecode(manifestStr) as Map<String, dynamic>;
    final patchesJson =
        (manifest['patches'] as List<dynamic>? ?? const <dynamic>[]);

    var totalFiles = 0;
    for (final item in patchesJson) {
      final patch = item as Map<String, dynamic>;
      final files = (patch['files'] as List<dynamic>? ?? const <dynamic>[]);
      totalFiles += files.length;
    }

    var current = 0;

    for (final item in patchesJson) {
      final patch = item as Map<String, dynamic>;
      final name = (patch['name'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;

      final files = (patch['files'] as List<dynamic>? ?? const <dynamic>[])
          .map((e) => e.toString())
          .where((s) => s.isNotEmpty)
          .toList();

      for (final relFile in files) {
        current++;
        final assetPath = 'assets/patches/$name/$relFile';
        final outPath = p.joinAll([out.path, name, ...p.split(relFile)]);

        onProgress?.call('$name/$relFile', current, totalFiles);

        final outFile = File(outPath);
        if (!await outFile.parent.exists()) {
          await outFile.parent.create(recursive: true);
        }

        if (await outFile.exists()) continue;

        try {
          final data = await rootBundle.load(assetPath);
          await outFile.writeAsBytes(
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            flush: true,
          );
        } catch (_) {
          // If an asset is missing, skip it; patch execution can still rely on assets.
        }
      }
    }

    return out;
  }
}
