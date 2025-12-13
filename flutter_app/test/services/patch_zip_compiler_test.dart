import 'package:flutter_test/flutter_test.dart';
import 'package:patch_parser/services/patch_zip_compiler.dart';

void main() {
  group('CompileResult', () {
    test('success result has correct properties', () {
      final result = CompileResult.success('/path/to/output.zip', 3);
      
      expect(result.success, isTrue);
      expect(result.outputPath, equals('/path/to/output.zip'));
      expect(result.fileCount, equals(3));
      expect(result.error, isNull);
    });

    test('failure result has correct properties', () {
      final result = CompileResult.failure('Compilation error');
      
      expect(result.success, isFalse);
      expect(result.outputPath, isNull);
      expect(result.fileCount, equals(0));
      expect(result.error, equals('Compilation error'));
    });
  });

  group('CompileParams', () {
    test('creates with required fields', () {
      final params = CompileParams(
        outputPath: '/output/patch.zip',
        patchContent: '[MATCH_REPLACE]\ntest content\n[/MATCH_REPLACE]',
      );

      expect(params.outputPath, equals('/output/patch.zip'));
      expect(params.patchContent, contains('MATCH_REPLACE'));
      expect(params.additionalFilePaths, isEmpty);
      expect(params.dexFilePaths, isEmpty);
    });

    test('creates with all fields', () {
      final params = CompileParams(
        outputPath: '/output/patch.zip',
        patchContent: 'test content',
        additionalFilePaths: ['/file1.png', '/file2.xml'],
        dexFilePaths: ['/script.dex'],
      );

      expect(params.additionalFilePaths.length, equals(2));
      expect(params.dexFilePaths.length, equals(1));
    });
  });

  group('PatchZipCompiler.validatePatchContent', () {
    test('returns error for empty content', () {
      final errors = PatchZipCompiler.validatePatchContent('');
      expect(errors, contains('Patch content is empty'));
    });

    test('returns error for content without blocks', () {
      final errors = PatchZipCompiler.validatePatchContent('just plain text');
      expect(errors, contains('Patch has no blocks defined'));
    });

    test('returns error for unclosed blocks', () {
      final errors = PatchZipCompiler.validatePatchContent(
        '[MATCH_REPLACE]\nsome content\n',
      );
      expect(errors.any((e) => e.contains('not closed')), isTrue);
    });

    test('returns empty list for valid content', () {
      final errors = PatchZipCompiler.validatePatchContent(
        '[MATCH_REPLACE]\nTARGET:\ntest.smali\nMATCH:\nold\nREPLACE:\nnew\n[/MATCH_REPLACE]',
      );
      expect(errors, isEmpty);
    });

    test('validates multiple blocks', () {
      final errors = PatchZipCompiler.validatePatchContent('''
[MATCH_REPLACE]
TARGET:
test.smali
MATCH:
old
REPLACE:
new
[/MATCH_REPLACE]

[ADD_FILES]
SOURCE:
file.png
TARGET:
res/drawable/file.png
[/ADD_FILES]
''');
      expect(errors, isEmpty);
    });
  });
}
