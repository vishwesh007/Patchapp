/// Patch Parser - Tokenizer and Block Parsers
/// Parses patch.txt files into structured data
library;

import 'package:patch_parser/models/patch_models.dart';

/// Block types that can be parsed
const List<String> blockTypes = [
  'EXECUTE_DEX',
  'MATCH_REPLACE',
  'MATCH_ASSIGN',
  'MATCH_GOTO',
  'GOTO',
  'ADD_FILES',
  'REMOVE_FILES',
  'SIGNATURE_REVISE',
];

/// Tokenized block representation
class TokenizedBlock {
  final String type;
  final String content;
  final int startLine;
  final int endLine;

  const TokenizedBlock({
    required this.type,
    required this.content,
    required this.startLine,
    required this.endLine,
  });
}

/// Tokenize result
class TokenizeResult {
  final PatchMetadata metadata;
  final List<TokenizedBlock> blocks;
  final List<String> comments;

  TokenizeResult({
    required this.metadata,
    required this.blocks,
    required this.comments,
  });
}

/// Tokenize patch content into metadata and blocks
TokenizeResult tokenize(String content) {
  final normalizedContent = content.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
  final lines = normalizedContent.split('\n');

  int minEngineVersion = 1;
  String author = '';
  String packageFilter = '*';
  final blocks = <TokenizedBlock>[];
  final comments = <String>[];

  int currentLine = 0;

  while (currentLine < lines.length) {
    final line = lines[currentLine].trim();

    // Skip empty lines
    if (line.isEmpty) {
      currentLine++;
      continue;
    }

    // Parse comments
    if (line.startsWith('#')) {
      comments.add(line.substring(1).trim());
      currentLine++;
      continue;
    }

    // Parse metadata
    final metadataMatch = RegExp(r'^\[([A-Z_]+)\]$').firstMatch(line);
    if (metadataMatch != null) {
      final metaType = metadataMatch.group(1)!;

      if (metaType == 'MIN_ENGINE_VER') {
        currentLine++;
        if (currentLine < lines.length) {
          minEngineVersion = int.tryParse(lines[currentLine].trim()) ?? 1;
        }
        currentLine++;
        continue;
      }

      if (metaType == 'AUTHOR') {
        currentLine++;
        if (currentLine < lines.length) {
          author = lines[currentLine].trim();
        }
        currentLine++;
        continue;
      }

      if (metaType == 'PACKAGE') {
        currentLine++;
        if (currentLine < lines.length) {
          packageFilter = lines[currentLine].trim();
        }
        currentLine++;
        continue;
      }

      // Parse block
      if (blockTypes.contains(metaType)) {
        final startLine = currentLine;
        final endTag = '[/$metaType]';
        final blockContent = StringBuffer();
        currentLine++;

        while (currentLine < lines.length) {
          final contentLine = lines[currentLine];
          if (contentLine.trim() == endTag) {
            currentLine++;
            break;
          }
          blockContent.writeln(contentLine);
          currentLine++;
        }

        blocks.add(TokenizedBlock(
          type: metaType,
          content: blockContent.toString().trimRight(),
          startLine: startLine + 1,
          endLine: currentLine,
        ));
        continue;
      }
    }

    currentLine++;
  }

  return TokenizeResult(
    metadata: PatchMetadata(
      minEngineVersion: minEngineVersion,
      author: author,
      packageFilter: packageFilter,
    ),
    blocks: blocks,
    comments: comments,
  );
}

/// Parse block fields from content
Map<String, String> parseBlockFields(String content) {
  final fields = <String, String>{};
  final lines = content.split('\n');

  String? currentKey;
  final currentValue = StringBuffer();

  for (final line in lines) {
    final trimmedLine = line.trim();
    if (trimmedLine.isEmpty) continue;

    // Check for key: format
    final keyMatch = RegExp(r'^([A-Z_]+):$').firstMatch(trimmedLine);
    if (keyMatch != null) {
      // Save previous key-value
      if (currentKey != null) {
        fields[currentKey] = currentValue.toString().trim();
        currentValue.clear();
      }
      currentKey = keyMatch.group(1)!;
    } else if (currentKey != null) {
      // Accumulate value
      if (currentValue.isNotEmpty) {
        currentValue.writeln();
      }
      currentValue.write(line.trimLeft().replaceFirst(RegExp(r'^\s{4}'), ''));
    }
  }

  // Save last key-value
  if (currentKey != null) {
    fields[currentKey] = currentValue.toString().trim();
  }

  return fields;
}

/// Parse boolean from string
bool parseBoolean(String? value) {
  if (value == null) return false;
  final lower = value.toLowerCase().trim();
  return lower == 'true' || lower == '1' || lower == 'yes';
}

/// Parse EXECUTE_DEX block
ExecuteDexBlock parseExecuteDex(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return ExecuteDexBlock(
    name: name,
    rawContent: token.content,
    script: fields['SCRIPT'] ?? '',
    smaliNeeded: parseBoolean(fields['SMALI_NEEDED']),
    mainClass: fields['MAIN_CLASS'] ?? '',
    entrance: fields['ENTRANCE'] ?? '',
    param: fields['PARAM'],
  );
}

/// Parse MATCH_REPLACE block
MatchReplaceBlock parseMatchReplace(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return MatchReplaceBlock(
    name: name,
    rawContent: token.content,
    target: fields['TARGET'] ?? '',
    match: fields['MATCH'] ?? '',
    isRegex: parseBoolean(fields['REGEX']),
    replace: fields['REPLACE'] ?? '',
  );
}

/// Parse MATCH_ASSIGN block
MatchAssignBlock parseMatchAssign(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  // Parse assignments
  final assignments = <String, String>{};
  final assignContent = fields['ASSIGN'] ?? '';
  for (final line in assignContent.split('\n')) {
    final match = RegExp(r'^([a-zA-Z_][a-zA-Z0-9_]*)=(.+)$').firstMatch(line.trim());
    if (match != null) {
      assignments[match.group(1)!] = match.group(2)!;
    }
  }

  return MatchAssignBlock(
    name: name,
    rawContent: token.content,
    target: fields['TARGET'] ?? '',
    match: fields['MATCH'] ?? '',
    isRegex: parseBoolean(fields['REGEX']),
    assignments: assignments,
  );
}

/// Parse MATCH_GOTO block
MatchGotoBlock parseMatchGoto(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return MatchGotoBlock(
    name: name,
    rawContent: token.content,
    target: fields['TARGET'] ?? '',
    match: fields['MATCH'] ?? '',
    isRegex: parseBoolean(fields['REGEX']),
    gotoTarget: fields['GOTO'] ?? '',
  );
}

/// Parse GOTO block
GotoBlock parseGoto(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return GotoBlock(
    name: name,
    rawContent: token.content,
    gotoTarget: fields['GOTO'] ?? '',
  );
}

/// Parse ADD_FILES block
AddFilesBlock parseAddFiles(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return AddFilesBlock(
    name: name,
    rawContent: token.content,
    source: fields['SOURCE'] ?? '',
    target: fields['TARGET'] ?? '',
    extract: parseBoolean(fields['EXTRACT']),
  );
}

/// Parse REMOVE_FILES block
RemoveFilesBlock parseRemoveFiles(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  final targetContent = fields['TARGET'] ?? '';
  final targets = targetContent
      .split('\n')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  return RemoveFilesBlock(
    name: name,
    rawContent: token.content,
    targets: targets,
  );
}

/// Parse SIGNATURE_REVISE block
SignatureReviseBlock parseSignatureRevise(TokenizedBlock token) {
  final fields = parseBlockFields(token.content);
  final name = _extractBlockName(token.content);

  return SignatureReviseBlock(
    name: name,
    rawContent: token.content,
    target: fields['TARGET'] ?? '',
  );
}

/// Extract block name from content (e.g., "NAME: MyBlock")
String? _extractBlockName(String content) {
  final match = RegExp(r'NAME:\s*(.+)', caseSensitive: false).firstMatch(content);
  return match?.group(1)?.trim();
}

/// Parse a single tokenized block
PatchBlock parseBlock(TokenizedBlock token) {
  switch (token.type) {
    case 'EXECUTE_DEX':
      return parseExecuteDex(token);
    case 'MATCH_REPLACE':
      return parseMatchReplace(token);
    case 'MATCH_ASSIGN':
      return parseMatchAssign(token);
    case 'MATCH_GOTO':
      return parseMatchGoto(token);
    case 'GOTO':
      return parseGoto(token);
    case 'ADD_FILES':
      return parseAddFiles(token);
    case 'REMOVE_FILES':
      return parseRemoveFiles(token);
    case 'SIGNATURE_REVISE':
      return parseSignatureRevise(token);
    default:
      throw Exception('Unknown block type: ${token.type}');
  }
}

/// Parse all tokenized blocks
List<PatchBlock> parseAllBlocks(List<TokenizedBlock> tokens) {
  return tokens.map(parseBlock).toList();
}
