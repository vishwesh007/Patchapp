/// Patch Parser - Main Entry Point
/// Orchestrates parsing of patch files
library;

import 'dart:io';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/parser/tokenizer.dart';

/// Parse patch content string
ParseResult<PatchFile> parsePatchContent(String content, {String filePath = ''}) {
  try {
    final tokenized = tokenize(content);
    final blocks = parseAllBlocks(tokenized.blocks);

    return ParseResult.success(PatchFile(
      filePath: filePath,
      metadata: tokenized.metadata,
      blocks: blocks,
      comments: tokenized.comments,
    ));
  } catch (e) {
    return ParseResult.failure('Parse error: $e');
  }
}

/// Parse patch file from path
Future<ParseResult<PatchFile>> parsePatchFile(String filePath) async {
  try {
    final file = File(filePath);
    if (!await file.exists()) {
      return ParseResult.failure('File not found: $filePath');
    }

    final content = await file.readAsString();
    return parsePatchContent(content, filePath: filePath);
  } catch (e) {
    return ParseResult.failure('Error reading file: $e');
  }
}

/// Parse patch from directory (looks for patch.txt)
Future<ParseResult<PatchFile>> parsePatchDirectory(String dirPath) async {
  final patchFile = File('$dirPath/patch.txt');
  if (!await patchFile.exists()) {
    return ParseResult.failure('patch.txt not found in $dirPath');
  }
  return parsePatchFile(patchFile.path);
}

/// Validate a patch file
ValidationResult validatePatch(PatchFile patch) {
  final errors = <String>[];
  final warnings = <String>[];

  // Check for empty blocks
  if (patch.blocks.isEmpty) {
    warnings.add('Patch has no blocks');
  }

  // Collect all named blocks and GOTO targets
  final namedBlocks = <String>{};
  final gotoTargets = <String>{};

  for (final block in patch.blocks) {
    if (block.name != null && block.name!.isNotEmpty) {
      namedBlocks.add(block.name!);
    }

    if (block is GotoBlock) {
      gotoTargets.add(block.gotoTarget);
    } else if (block is MatchGotoBlock) {
      gotoTargets.add(block.gotoTarget);
    }
  }

  // Validate GOTO targets exist
  for (final target in gotoTargets) {
    if (!namedBlocks.contains(target)) {
      errors.add('GOTO target "$target" does not exist');
    }
  }

  return ValidationResult(
    valid: errors.isEmpty,
    errors: errors,
    warnings: warnings,
  );
}

/// Get block type statistics
Map<String, int> getBlockStats(PatchFile patch) {
  return patch.blockStats;
}

/// Get all named blocks
Map<String, PatchBlock> getNamedBlocks(PatchFile patch) {
  final named = <String, PatchBlock>{};
  for (final block in patch.blocks) {
    if (block.name != null && block.name!.isNotEmpty) {
      named[block.name!] = block;
    }
  }
  return named;
}

/// Validation result
class ValidationResult {
  final bool valid;
  final List<String> errors;
  final List<String> warnings;

  const ValidationResult({
    required this.valid,
    required this.errors,
    required this.warnings,
  });
}

/// PatchParser class - wrapper for static access
class PatchParser {
  /// Parse patch content string
  static ParseResult<PatchFile> parseContent(String content, [String filePath = '']) {
    return parsePatchContent(content, filePath: filePath);
  }

  /// Parse patch file from path
  static Future<ParseResult<PatchFile>> parseFile(String filePath) {
    return parsePatchFile(filePath);
  }

  /// Parse patch from directory
  static Future<ParseResult<PatchFile>> parseDirectory(String dirPath) {
    return parsePatchDirectory(dirPath);
  }

  /// Validate a patch
  static ValidationResult validate(PatchFile patch) {
    return validatePatch(patch);
  }
}
