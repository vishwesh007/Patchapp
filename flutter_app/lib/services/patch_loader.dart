/// Patch Loader Service
/// Loads patch definitions from filesystem or bundled Flutter assets.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/parser/patch_parser.dart';

class PatchLoaderService {
  static Future<List<PatchFile>> loadAllPatches(String dirPath) async {
    final root = Directory(dirPath);
    if (!await root.exists()) return <PatchFile>[];

    final patches = <PatchFile>[];
    final children = await root.list(followLinks: false).toList();

    for (final entity in children) {
      if (entity is! Directory) continue;
      final result = await PatchParser.parseDirectory(entity.path);
      if (result.success && result.data != null) {
        patches.add(result.data!);
      }
    }

    patches.sort((a, b) => a.filePath.compareTo(b.filePath));
    return patches;
  }

  static Future<List<PatchFile>> loadBundledPatches() async {
    final manifestStr = await rootBundle.loadString(
      'assets/patches_manifest.json',
    );
    final manifest = jsonDecode(manifestStr) as Map<String, dynamic>;
    final patchesJson =
        (manifest['patches'] as List<dynamic>? ?? const <dynamic>[]);

    final patches = <PatchFile>[];

    for (final item in patchesJson) {
      final patch = item as Map<String, dynamic>;
      final name = (patch['name'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;

      final assetPath = 'assets/patches/$name/patch.txt';
      try {
        final content = await rootBundle.loadString(assetPath);
        final result = PatchParser.parseContent(content, assetPath);
        if (result.success && result.data != null) {
          patches.add(result.data!);
        }
      } catch (_) {
        // Ignore missing/bad patches.
      }
    }

    patches.sort((a, b) => a.filePath.compareTo(b.filePath));
    return patches;
  }
}
