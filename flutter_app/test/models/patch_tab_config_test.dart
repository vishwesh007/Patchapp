import 'package:flutter_test/flutter_test.dart';
import 'package:patch_parser/models/patch_tab_config.dart';
import 'package:flutter/material.dart';

void main() {
  group('PatchTabType', () {
    test('all types have display names', () {
      for (final type in PatchTabType.values) {
        expect(type.displayName, isNotEmpty);
      }
    });

    test('all types have short names', () {
      for (final type in PatchTabType.values) {
        expect(type.shortName, isNotEmpty);
      }
    });

    test('all types have block type strings', () {
      for (final type in PatchTabType.values) {
        expect(type.blockType, isNotEmpty);
        expect(type.blockType.toUpperCase(), equals(type.blockType));
      }
    });

    test('all types have icons', () {
      for (final type in PatchTabType.values) {
        expect(type.icon, isA<IconData>());
      }
    });

    test('all types have colors', () {
      for (final type in PatchTabType.values) {
        expect(type.color, isA<Color>());
      }
    });

    test('all types have descriptions', () {
      for (final type in PatchTabType.values) {
        expect(type.description, isNotEmpty);
      }
    });

    test('specific type has correct block type', () {
      expect(PatchTabType.matchReplace.blockType, equals('MATCH_REPLACE'));
      expect(PatchTabType.executeDex.blockType, equals('EXECUTE_DEX'));
      expect(PatchTabType.addFiles.blockType, equals('ADD_FILES'));
      expect(PatchTabType.removeFiles.blockType, equals('REMOVE_FILES'));
    });

    test('specific type has expected display name', () {
      expect(PatchTabType.matchReplace.displayName, equals('Match Replace'));
      expect(PatchTabType.executeDex.displayName, equals('Execute DEX'));
    });
  });

  group('PatchTabConfig', () {
    test('creates with required fields', () {
      final config = PatchTabConfig(
        id: 'test_id',
        type: PatchTabType.matchReplace,
        createdAt: DateTime.now(),
      );

      expect(config.id, equals('test_id'));
      expect(config.type, equals(PatchTabType.matchReplace));
      expect(config.customTitle, isNull);
      expect(config.isMenu, isFalse);
    });

    test('factory create generates auto ID', () {
      final config = PatchTabConfig.create(PatchTabType.addFiles);

      expect(config.id, startsWith('ADD_FILES_'));
      expect(config.type, equals(PatchTabType.addFiles));
    });

    test('factory create accepts custom title', () {
      final config = PatchTabConfig.create(
        PatchTabType.matchReplace,
        customTitle: 'Custom Title',
      );

      expect(config.title, equals('Custom Title'));
      expect(config.shortTitle, equals('Custom Title'));
    });

    test('title returns displayName when no customTitle', () {
      final config = PatchTabConfig.create(PatchTabType.goto);
      expect(config.title, equals('Goto'));
    });

    test('icon returns type icon', () {
      final config = PatchTabConfig.create(PatchTabType.executeDex);
      expect(config.icon, equals(PatchTabType.executeDex.icon));
    });

    test('color returns type color', () {
      final config = PatchTabConfig.create(PatchTabType.addFiles);
      expect(config.color, equals(PatchTabType.addFiles.color));
    });

    test('copyWith creates modified copy', () {
      final original = PatchTabConfig.create(PatchTabType.matchReplace);
      final modified = original.copyWith(customTitle: 'New Title');

      expect(modified.id, equals(original.id));
      expect(modified.type, equals(original.type));
      expect(modified.customTitle, equals('New Title'));
    });

    test('equality based on id', () {
      final now = DateTime.now();
      final config1 = PatchTabConfig(
        id: 'same_id',
        type: PatchTabType.about,
        createdAt: now,
      );
      final config2 = PatchTabConfig(
        id: 'same_id',
        type: PatchTabType.matchReplace,
        createdAt: now,
      );

      expect(config1, equals(config2));
    });

    test('different ids are not equal', () {
      final now = DateTime.now();
      final config1 = PatchTabConfig(
        id: 'id_1',
        type: PatchTabType.about,
        createdAt: now,
      );
      final config2 = PatchTabConfig(
        id: 'id_2',
        type: PatchTabType.about,
        createdAt: now,
      );

      expect(config1, isNot(equals(config2)));
    });

    test('hashCode based on id', () {
      final config = PatchTabConfig(
        id: 'test_id',
        type: PatchTabType.about,
        createdAt: DateTime.now(),
      );

      expect(config.hashCode, equals('test_id'.hashCode));
    });
  });
}
