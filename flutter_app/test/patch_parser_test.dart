/// Patch Parser Unit Tests
/// Tests for models, parser, and executor
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:patch_parser/models/patch_models.dart';
import 'package:patch_parser/parser/tokenizer.dart';
import 'package:patch_parser/parser/patch_parser.dart';
import 'package:patch_parser/engine/variable_context.dart';

void main() {
  group('PatchMetadata', () {
    test('creates with default values', () {
      const metadata = PatchMetadata();
      expect(metadata.minEngineVersion, 1);
      expect(metadata.author, '');
      expect(metadata.packageFilter, '*');
    });

    test('creates with custom values', () {
      const metadata = PatchMetadata(
        minEngineVersion: 3,
        author: 'TestAuthor',
        packageFilter: 'com.example.*',
      );
      expect(metadata.minEngineVersion, 3);
      expect(metadata.author, 'TestAuthor');
      expect(metadata.packageFilter, 'com.example.*');
    });

    test('serializes to JSON', () {
      const metadata = PatchMetadata(
        minEngineVersion: 2,
        author: 'Test',
        packageFilter: '*',
      );
      final json = metadata.toJson();
      expect(json['minEngineVersion'], 2);
      expect(json['author'], 'Test');
    });
  });

  group('BlockType', () {
    test('fromString parses valid types', () {
      expect(BlockTypeExt.fromString('MATCH_REPLACE'), BlockType.matchReplace);
      expect(BlockTypeExt.fromString('EXECUTE_DEX'), BlockType.executeDex);
      expect(BlockTypeExt.fromString('ADD_FILES'), BlockType.addFiles);
      expect(BlockTypeExt.fromString('REMOVE_FILES'), BlockType.removeFiles);
      expect(BlockTypeExt.fromString('GOTO'), BlockType.goto);
    });

    test('fromString returns null for invalid types', () {
      expect(BlockTypeExt.fromString('INVALID'), null);
      expect(BlockTypeExt.fromString(''), null);
    });

    test('name returns correct string', () {
      expect(BlockType.matchReplace.name, 'MATCH_REPLACE');
      expect(BlockType.addFiles.name, 'ADD_FILES');
      expect(BlockType.executeDex.name, 'EXECUTE_DEX');
    });
  });

  group('PatchBlock types', () {
    test('MatchReplaceBlock serializes correctly', () {
      const block = MatchReplaceBlock(
        target: 'test.smali',
        match: 'pattern',
        isRegex: true,
        replace: 'replacement',
      );
      final json = block.toJson();
      expect(json['type'], 'MATCH_REPLACE');
      expect(json['target'], 'test.smali');
      expect(json['isRegex'], true);
    });

    test('AddFilesBlock has correct type', () {
      const block = AddFilesBlock(
        source: 'file.zip',
        target: 'smali/',
        extract: true,
      );
      expect(block.type, BlockType.addFiles);
      expect(block.extract, true);
    });

    test('RemoveFilesBlock accepts multiple targets', () {
      const block = RemoveFilesBlock(
        targets: ['file1.txt', 'file2.txt', 'dir/'],
      );
      expect(block.targets.length, 3);
      expect(block.type, BlockType.removeFiles);
    });

    test('GotoBlock has gotoTarget', () {
      const block = GotoBlock(gotoTarget: 'BlockName');
      expect(block.gotoTarget, 'BlockName');
      expect(block.type, BlockType.goto);
    });
  });

  group('Tokenizer', () {
    test('tokenizes metadata correctly', () {
      const content = '''
[MIN_ENGINE_VER]
2
[AUTHOR]
TestAuthor
[PACKAGE]
com.example.*
''';
      final result = tokenize(content);
      expect(result.metadata.minEngineVersion, 2);
      expect(result.metadata.author, 'TestAuthor');
      expect(result.metadata.packageFilter, 'com.example.*');
    });

    test('tokenizes empty content', () {
      final result = tokenize('');
      expect(result.blocks, isEmpty);
      expect(result.metadata.minEngineVersion, 1);
    });

    test('tokenizes comments', () {
      const content = '''
# This is a comment
# Another comment
[MIN_ENGINE_VER]
1
''';
      final result = tokenize(content);
      expect(result.comments.length, 2);
      expect(result.comments[0], 'This is a comment');
    });

    test('tokenizes MATCH_REPLACE block', () {
      const content = '''
[MATCH_REPLACE]
TARGET:
    smali/*.smali
MATCH:
    old_text
REGEX:
    false
REPLACE:
    new_text
[/MATCH_REPLACE]
''';
      final result = tokenize(content);
      expect(result.blocks.length, 1);
      expect(result.blocks[0].type, 'MATCH_REPLACE');
    });

    test('tokenizes ADD_FILES block', () {
      const content = '''
[ADD_FILES]
SOURCE:
    files.zip
TARGET:
    smali/
EXTRACT:
    true
[/ADD_FILES]
''';
      final result = tokenize(content);
      expect(result.blocks.length, 1);
      expect(result.blocks[0].type, 'ADD_FILES');
    });
  });

  group('Block Parsers', () {
    test('parseBlockFields extracts key-value pairs', () {
      const content = '''
TARGET:
    test.smali
MATCH:
    pattern here
REGEX:
    true
''';
      final fields = parseBlockFields(content);
      expect(fields['TARGET'], 'test.smali');
      expect(fields['MATCH'], 'pattern here');
      expect(fields['REGEX'], 'true');
    });

    test('parseBoolean handles various formats', () {
      expect(parseBoolean('true'), true);
      expect(parseBoolean('TRUE'), true);
      expect(parseBoolean('1'), true);
      expect(parseBoolean('yes'), true);
      expect(parseBoolean('false'), false);
      expect(parseBoolean('no'), false);
      expect(parseBoolean(null), false);
    });
  });

  group('Patch Parser', () {
    test('parsePatchContent parses valid content', () {
      const content = '''
[MIN_ENGINE_VER]
2
[AUTHOR]
TestAuthor
[MATCH_REPLACE]
TARGET:
    test.smali
MATCH:
    old
REPLACE:
    new
[/MATCH_REPLACE]
''';
      final result = parsePatchContent(content);
      expect(result.success, true);
      expect(result.data!.metadata.author, 'TestAuthor');
      expect(result.data!.blocks.length, 1);
    });

    test('parsePatchContent handles empty content', () {
      final result = parsePatchContent('');
      expect(result.success, true);
      expect(result.data!.blocks, isEmpty);
    });
  });

  group('Validation', () {
    test('validatePatch detects missing GOTO targets', () {
      final patch = PatchFile(
        filePath: 'test.txt',
        metadata: const PatchMetadata(),
        blocks: [
          const GotoBlock(gotoTarget: 'NonExistentBlock'),
        ],
      );
      final result = validatePatch(patch);
      expect(result.valid, false);
      expect(result.errors.any((e) => e.contains('NonExistentBlock')), true);
    });

    test('validatePatch passes for valid patches', () {
      final patch = PatchFile(
        filePath: 'test.txt',
        metadata: const PatchMetadata(),
        blocks: [
          const MatchReplaceBlock(
            name: 'Block1',
            target: 'test.smali',
            match: 'old',
            replace: 'new',
          ),
          const GotoBlock(name: 'Jump', gotoTarget: 'Block1'),
        ],
      );
      final result = validatePatch(patch);
      expect(result.valid, true);
    });
  });

  group('VariableContext', () {
    test('sets and gets variables', () {
      final context = VariableContext();
      context.setVariable('test', 'value');
      expect(context.getVariable('test'), 'value');
      expect(context.hasVariable('test'), true);
      expect(context.hasVariable('other'), false);
    });

    test('handles capture groups', () {
      final context = VariableContext();
      final match = RegExp(r'package="([^"]+)"').firstMatch('package="com.example"');
      context.setCaptureGroups(match);
      expect(context.getCaptureGroup('GROUP1'), 'com.example');
    });

    test('clear removes all data', () {
      final context = VariableContext();
      context.setVariable('test', 'value');
      context.clear();
      expect(context.hasVariable('test'), false);
    });

    test('clone creates independent copy', () {
      final context = VariableContext();
      context.setVariable('test', 'value');
      final clone = context.clone();
      context.setVariable('test', 'modified');
      expect(clone.getVariable('test'), 'value');
    });
  });

  group('Interpolation', () {
    test('interpolates variables', () {
      final context = VariableContext();
      context.setVariable('name', 'world');
      final result = interpolate('Hello \${name}!', context);
      expect(result, 'Hello world!');
    });

    test('interpolates capture groups', () {
      final context = VariableContext();
      final match = RegExp(r'(\w+)@(\w+)').firstMatch('test@example');
      context.setCaptureGroups(match);
      final result = interpolate('\${GROUP1}@\${GROUP2}.com', context);
      expect(result, 'test@example.com');
    });

    test('interpolates package name', () {
      final context = VariableContext();
      final result = interpolate(
        'Authority: %PACKAGE_NAME%.provider',
        context,
        packageName: 'com.example',
      );
      expect(result, 'Authority: com.example.provider');
    });

    test('preserves unknown variables', () {
      final context = VariableContext();
      final result = interpolate('Keep \${unknown} as is', context);
      expect(result, 'Keep \${unknown} as is');
    });
  });

  group('PatchFile', () {
    test('blockCount returns correct count', () {
      final patch = PatchFile(
        filePath: 'test.txt',
        metadata: const PatchMetadata(),
        blocks: [
          const MatchReplaceBlock(target: 't1', match: 'm1', replace: 'r1'),
          const MatchReplaceBlock(target: 't2', match: 'm2', replace: 'r2'),
          const AddFilesBlock(source: 's', target: 't', extract: false),
        ],
      );
      expect(patch.blockCount, 3);
    });

    test('blockStats counts by type', () {
      final patch = PatchFile(
        filePath: 'test.txt',
        metadata: const PatchMetadata(),
        blocks: [
          const MatchReplaceBlock(target: 't1', match: 'm1', replace: 'r1'),
          const MatchReplaceBlock(target: 't2', match: 'm2', replace: 'r2'),
          const AddFilesBlock(source: 's', target: 't', extract: false),
        ],
      );
      final stats = patch.blockStats;
      expect(stats['MATCH_REPLACE'], 2);
      expect(stats['ADD_FILES'], 1);
    });
  });
}
