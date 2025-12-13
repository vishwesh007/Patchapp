/// Patch Tab Configuration Model
/// Port of PCompiler's TabConfiguration
library;

import 'package:flutter/material.dart';

/// Types of patch blocks that can be created
enum PatchTabType {
  about,
  addFiles,
  removeFiles,
  matchReplace,
  matchAssign,
  matchGoto,
  goto,
  executeDex,
  merge,
  signatureRevise,
}

/// Extension methods for PatchTabType
extension PatchTabTypeExt on PatchTabType {
  /// Get display name
  String get displayName {
    switch (this) {
      case PatchTabType.about:
        return 'About';
      case PatchTabType.addFiles:
        return 'Add Files';
      case PatchTabType.removeFiles:
        return 'Remove Files';
      case PatchTabType.matchReplace:
        return 'Match Replace';
      case PatchTabType.matchAssign:
        return 'Match Assign';
      case PatchTabType.matchGoto:
        return 'Match Goto';
      case PatchTabType.goto:
        return 'Goto';
      case PatchTabType.executeDex:
        return 'Execute DEX';
      case PatchTabType.merge:
        return 'Merge';
      case PatchTabType.signatureRevise:
        return 'Signature';
    }
  }

  /// Get short name for tabs
  String get shortName {
    switch (this) {
      case PatchTabType.about:
        return 'About';
      case PatchTabType.addFiles:
        return 'Add';
      case PatchTabType.removeFiles:
        return 'Remove';
      case PatchTabType.matchReplace:
        return 'Replace';
      case PatchTabType.matchAssign:
        return 'Assign';
      case PatchTabType.matchGoto:
        return 'M.Goto';
      case PatchTabType.goto:
        return 'Goto';
      case PatchTabType.executeDex:
        return 'DEX';
      case PatchTabType.merge:
        return 'Merge';
      case PatchTabType.signatureRevise:
        return 'Sign';
    }
  }

  /// Get patch block type string
  String get blockType {
    switch (this) {
      case PatchTabType.about:
        return 'ABOUT';
      case PatchTabType.addFiles:
        return 'ADD_FILES';
      case PatchTabType.removeFiles:
        return 'REMOVE_FILES';
      case PatchTabType.matchReplace:
        return 'MATCH_REPLACE';
      case PatchTabType.matchAssign:
        return 'MATCH_ASSIGN';
      case PatchTabType.matchGoto:
        return 'MATCH_GOTO';
      case PatchTabType.goto:
        return 'GOTO';
      case PatchTabType.executeDex:
        return 'EXECUTE_DEX';
      case PatchTabType.merge:
        return 'MERGE';
      case PatchTabType.signatureRevise:
        return 'SIGNATURE_REVISE';
    }
  }

  /// Get icon for tab
  IconData get icon {
    switch (this) {
      case PatchTabType.about:
        return Icons.info_outline;
      case PatchTabType.addFiles:
        return Icons.add_circle_outline;
      case PatchTabType.removeFiles:
        return Icons.remove_circle_outline;
      case PatchTabType.matchReplace:
        return Icons.find_replace;
      case PatchTabType.matchAssign:
        return Icons.assignment_outlined;
      case PatchTabType.matchGoto:
        return Icons.call_split;
      case PatchTabType.goto:
        return Icons.arrow_forward;
      case PatchTabType.executeDex:
        return Icons.play_circle_outline;
      case PatchTabType.merge:
        return Icons.merge_type;
      case PatchTabType.signatureRevise:
        return Icons.verified_outlined;
    }
  }

  /// Get accent color for block type
  Color get color {
    switch (this) {
      case PatchTabType.about:
        return const Color(0xFF9D9D9D);
      case PatchTabType.addFiles:
        return const Color(0xFF6A9955);
      case PatchTabType.removeFiles:
        return const Color(0xFFF14C4C);
      case PatchTabType.matchReplace:
        return const Color(0xFF569CD6);
      case PatchTabType.matchAssign:
        return const Color(0xFF4EC9B0);
      case PatchTabType.matchGoto:
        return const Color(0xFFDCDCAA);
      case PatchTabType.goto:
        return const Color(0xFFCE9178);
      case PatchTabType.executeDex:
        return const Color(0xFFC586C0);
      case PatchTabType.merge:
        return const Color(0xFF7C4DFF);
      case PatchTabType.signatureRevise:
        return const Color(0xFFD7BA7D);
    }
  }

  /// Get description
  String get description {
    switch (this) {
      case PatchTabType.about:
        return 'Patch metadata like name, author, description';
      case PatchTabType.addFiles:
        return 'Add files to the APK';
      case PatchTabType.removeFiles:
        return 'Remove files from the APK';
      case PatchTabType.matchReplace:
        return 'Find and replace text in files';
      case PatchTabType.matchAssign:
        return 'Assign matched groups to variables';
      case PatchTabType.matchGoto:
        return 'Conditionally jump to another block';
      case PatchTabType.goto:
        return 'Unconditionally jump to another block';
      case PatchTabType.executeDex:
        return 'Execute DEX script during patching';
      case PatchTabType.merge:
        return 'Merge resources into target';
      case PatchTabType.signatureRevise:
        return 'Revise APK signature';
    }
  }
}

/// Configuration for a patch tab
class PatchTabConfig {
  final String id;
  final PatchTabType type;
  final String? customTitle;
  final bool isMenu;
  final DateTime createdAt;

  const PatchTabConfig({
    required this.id,
    required this.type,
    this.customTitle,
    this.isMenu = false,
    required this.createdAt,
  });

  /// Create with auto-generated ID
  factory PatchTabConfig.create(PatchTabType type, {String? customTitle}) {
    return PatchTabConfig(
      id: '${type.blockType}_${DateTime.now().millisecondsSinceEpoch}',
      type: type,
      customTitle: customTitle,
      createdAt: DateTime.now(),
    );
  }

  /// Get display title
  String get title => customTitle ?? type.displayName;

  /// Get short title for tab bar
  String get shortTitle => customTitle ?? type.shortName;

  /// Get icon
  IconData get icon => type.icon;

  /// Get accent color
  Color get color => type.color;

  /// Copy with modifications
  PatchTabConfig copyWith({
    String? id,
    PatchTabType? type,
    String? customTitle,
    bool? isMenu,
    DateTime? createdAt,
  }) {
    return PatchTabConfig(
      id: id ?? this.id,
      type: type ?? this.type,
      customTitle: customTitle ?? this.customTitle,
      isMenu: isMenu ?? this.isMenu,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchTabConfig &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
