import 'package:flutter_test/flutter_test.dart';
import 'package:patch_parser/services/patch_builder.dart';

void main() {
  group('RegexPatterns', () {
    test('registers pattern matches smali registers', () {
      expect(RegexPatterns.registers.hasMatch('p0'), isTrue);
      expect(RegexPatterns.registers.hasMatch('v1'), isTrue);
      expect(RegexPatterns.registers.hasMatch('p12'), isTrue);
      expect(RegexPatterns.registers.hasMatch('abc'), isFalse);
    });

    test('eightSpaces pattern matches 8 spaces', () {
      expect(RegexPatterns.eightSpaces.hasMatch('        '), isTrue);
      expect(RegexPatterns.eightSpaces.hasMatch('    '), isFalse);
    });
  });

  group('PatchBuilder', () {
    late PatchBuilder builder;

    setUp(() {
      builder = PatchBuilder();
    });

    test('creates empty builder', () {
      expect(builder.isEmpty, isTrue);
      expect(builder.isNotEmpty, isFalse);
    });

    test('insertStartTag formats correctly', () {
      builder.insertStartTag('MATCH_REPLACE');
      final result = builder.toString();
      expect(result, contains('[MATCH_REPLACE]'));
    });

    test('insertEndTag formats correctly', () {
      builder.insertEndTag('MATCH_REPLACE');
      final result = builder.toString();
      expect(result, contains('[/MATCH_REPLACE]'));
    });

    test('insertTag formats with label and content', () {
      builder.insertTag('test content', 'TARGET');
      final result = builder.toString();
      expect(result, contains('TARGET:'));
      expect(result, contains('test content'));
    });

    test('insertTag skips empty content', () {
      builder.insertTag('', 'TARGET');
      final result = builder.toString();
      expect(result.isEmpty, isTrue);
    });

    test('insertAboutTag formats correctly', () {
      builder.insertAboutTag('Author Name', 'AUTHOR');
      final result = builder.toString();
      expect(result, contains('[AUTHOR]'));
      expect(result, contains('Author Name'));
    });

    test('insertMatchTag without escaping', () {
      builder.insertMatchTag('invoke-virtual {p0}');
      final result = builder.toString();
      expect(result, contains('MATCH:'));
      expect(result, contains('invoke-virtual {p0}'));
    });

    test('insertMatchTag with smali escaping', () {
      builder.insertMatchTag('invoke-virtual {p0}', escapeSmali: true);
      final result = builder.toString();
      expect(result, contains('MATCH:'));
      expect(result, contains('\\{'));
      expect(result, contains('\\}'));
    });

    test('insertReplaceTag adds REPLACE label', () {
      builder.insertReplaceTag('new content');
      final result = builder.toString();
      expect(result, contains('REPLACE:'));
      expect(result, contains('new content'));
    });

    test('insertReplaceTag allows empty content (delete)', () {
      builder.insertReplaceTag('');
      final result = builder.toString();
      expect(result, contains('REPLACE:'));
    });

    test('insertTargetTag formats correctly', () {
      builder.insertTargetTag('smali/com/example/Class.smali');
      final result = builder.toString();
      expect(result, contains('TARGET:'));
      expect(result, contains('smali/com/example/Class.smali'));
    });

    test('regexTrue adds REGEX when enabled', () {
      builder.regexTrue(true);
      final result = builder.toString();
      expect(result, contains('REGEX:'));
      expect(result, contains('true'));
    });

    test('regexTrue skips when disabled', () {
      builder.regexTrue(false);
      final result = builder.toString();
      expect(result.isEmpty, isTrue);
    });

    test('smaliTrue adds SMALI_NEEDED when enabled', () {
      builder.smaliTrue(true);
      final result = builder.toString();
      expect(result, contains('SMALI_NEEDED:'));
      expect(result, contains('true'));
    });

    test('insertName adds NAME tag', () {
      builder.insertName('my_block');
      final result = builder.toString();
      expect(result, contains('NAME:'));
      expect(result, contains('my_block'));
    });

    test('insertGoto adds GOTO tag', () {
      builder.insertGoto('other_block');
      final result = builder.toString();
      expect(result, contains('GOTO:'));
      expect(result, contains('other_block'));
    });

    test('insertSource adds SOURCE tag', () {
      builder.insertSource('script.dex');
      final result = builder.toString();
      expect(result, contains('SOURCE:'));
      expect(result, contains('script.dex'));
    });

    test('insertAssign formats variable assignment', () {
      builder.insertAssign('VERSION', '1');
      final result = builder.toString();
      expect(result, contains('ASSIGN:'));
      expect(result, contains('VERSION=1'));
    });

    test('insertAssignments handles multiple assignments', () {
      builder.insertAssignments({'VAR1': '1', 'VAR2': '2'});
      final result = builder.toString();
      expect(result, contains('ASSIGN:'));
      expect(result, contains('VAR1=1'));
      expect(result, contains('VAR2=2'));
    });

    test('insertScript adds SCRIPT tag', () {
      builder.insertScript('my_script.dex');
      final result = builder.toString();
      expect(result, contains('SCRIPT:'));
      expect(result, contains('my_script.dex'));
    });

    test('insertMainClass adds MAIN_CLASS tag', () {
      builder.insertMainClass('com.example.Main');
      final result = builder.toString();
      expect(result, contains('MAIN_CLASS:'));
      expect(result, contains('com.example.Main'));
    });

    test('insertEntrance adds ENTRANCE tag', () {
      builder.insertEntrance('run');
      final result = builder.toString();
      expect(result, contains('ENTRANCE:'));
      expect(result, contains('run'));
    });

    test('insertParam adds PARAM tag', () {
      builder.insertParam('param1');
      final result = builder.toString();
      expect(result, contains('PARAM:'));
      expect(result, contains('param1'));
    });

    test('escapeComment adds # prefix', () {
      builder.escapeComment('This is a comment');
      final result = builder.toString();
      expect(result, startsWith('# This is a comment'));
    });

    test('escapeComment handles multiline', () {
      builder.escapeComment('Line 1\nLine 2');
      final result = builder.toString();
      expect(result, contains('# Line 1'));
      expect(result, contains('# Line 2'));
    });

    test('clear empties the builder', () {
      builder.insertStartTag('TEST');
      expect(builder.isNotEmpty, isTrue);
      builder.clear();
      expect(builder.isEmpty, isTrue);
    });

    test('escapeFind escapes braces', () {
      final escaped = builder.escapeFind('{p0, p1}');
      expect(escaped, contains('\\{'));
      expect(escaped, contains('\\}'));
    });

    test('escapeFind escapes smali directives', () {
      final escaped = builder.escapeFind('.method public test()V');
      expect(escaped, contains('\\.method'));
    });

    test('complete MATCH_REPLACE block builds correctly', () {
      builder
          .escapeComment('Test block')
          .insertStartTag('MATCH_REPLACE')
          .insertName('test_block')
          .insertTargetTag('smali/Test.smali')
          .insertMatchTag('old_text')
          .insertReplaceTag('new_text')
          .regexTrue(true)
          .insertEndTag('MATCH_REPLACE');

      final result = builder.toString();
      expect(result, contains('# Test block'));
      expect(result, contains('[MATCH_REPLACE]'));
      expect(result, contains('NAME:'));
      expect(result, contains('test_block'));
      expect(result, contains('TARGET:'));
      expect(result, contains('MATCH:'));
      expect(result, contains('REPLACE:'));
      expect(result, contains('REGEX:'));
      expect(result, contains('[/MATCH_REPLACE]'));
    });

    test('complete EXECUTE_DEX block builds correctly', () {
      builder
          .insertStartTag('EXECUTE_DEX')
          .insertScript('script.dex')
          .smaliTrue(true)
          .insertMainClass('com.example.Main')
          .insertEntrance('run')
          .insertParam('test_param')
          .insertEndTag('EXECUTE_DEX');

      final result = builder.toString();
      expect(result, contains('[EXECUTE_DEX]'));
      expect(result, contains('SCRIPT:'));
      expect(result, contains('SMALI_NEEDED:'));
      expect(result, contains('MAIN_CLASS:'));
      expect(result, contains('ENTRANCE:'));
      expect(result, contains('PARAM:'));
      expect(result, contains('[/EXECUTE_DEX]'));
    });
  });
}
