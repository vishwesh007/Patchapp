/// Patch Parser Models
/// Defines all types for the patch parsing system
library;

/// Patch file metadata
class PatchMetadata {
  final int minEngineVersion;
  final String author;
  final String packageFilter;

  const PatchMetadata({
    this.minEngineVersion = 1,
    this.author = '',
    this.packageFilter = '*',
  });

  Map<String, dynamic> toJson() => {
        'minEngineVersion': minEngineVersion,
        'author': author,
        'packageFilter': packageFilter,
      };

  factory PatchMetadata.fromJson(Map<String, dynamic> json) => PatchMetadata(
        minEngineVersion: json['minEngineVersion'] ?? 1,
        author: json['author'] ?? '',
        packageFilter: json['packageFilter'] ?? '*',
      );
}

/// Block types
enum BlockType {
  executeDex,
  matchReplace,
  matchAssign,
  matchGoto,
  goto,
  addFiles,
  removeFiles,
  signatureRevise,
}

extension BlockTypeExt on BlockType {
  String get name {
    switch (this) {
      case BlockType.executeDex:
        return 'EXECUTE_DEX';
      case BlockType.matchReplace:
        return 'MATCH_REPLACE';
      case BlockType.matchAssign:
        return 'MATCH_ASSIGN';
      case BlockType.matchGoto:
        return 'MATCH_GOTO';
      case BlockType.goto:
        return 'GOTO';
      case BlockType.addFiles:
        return 'ADD_FILES';
      case BlockType.removeFiles:
        return 'REMOVE_FILES';
      case BlockType.signatureRevise:
        return 'SIGNATURE_REVISE';
    }
  }

  static BlockType? fromString(String s) {
    switch (s.toUpperCase()) {
      case 'EXECUTE_DEX':
        return BlockType.executeDex;
      case 'MATCH_REPLACE':
        return BlockType.matchReplace;
      case 'MATCH_ASSIGN':
        return BlockType.matchAssign;
      case 'MATCH_GOTO':
        return BlockType.matchGoto;
      case 'GOTO':
        return BlockType.goto;
      case 'ADD_FILES':
        return BlockType.addFiles;
      case 'REMOVE_FILES':
        return BlockType.removeFiles;
      case 'SIGNATURE_REVISE':
        return BlockType.signatureRevise;
      default:
        return null;
    }
  }
}

/// Base class for patch blocks
abstract class PatchBlock {
  final BlockType type;
  final String? name;
  final String rawContent;

  const PatchBlock({
    required this.type,
    this.name,
    this.rawContent = '',
  });

  Map<String, dynamic> toJson();
}

/// EXECUTE_DEX block
class ExecuteDexBlock extends PatchBlock {
  final String script;
  final bool smaliNeeded;
  final String mainClass;
  final String entrance;
  final dynamic param;

  const ExecuteDexBlock({
    super.name,
    super.rawContent,
    required this.script,
    this.smaliNeeded = false,
    required this.mainClass,
    required this.entrance,
    this.param,
  }) : super(type: BlockType.executeDex);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'script': script,
        'smaliNeeded': smaliNeeded,
        'mainClass': mainClass,
        'entrance': entrance,
        'param': param,
      };
}

/// MATCH_REPLACE block
class MatchReplaceBlock extends PatchBlock {
  final String target;
  final String match;
  final bool isRegex;
  final String replace;

  const MatchReplaceBlock({
    super.name,
    super.rawContent,
    required this.target,
    required this.match,
    this.isRegex = false,
    this.replace = '',
  }) : super(type: BlockType.matchReplace);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'target': target,
        'match': match,
        'isRegex': isRegex,
        'replace': replace,
      };
}

/// MATCH_ASSIGN block
class MatchAssignBlock extends PatchBlock {
  final String target;
  final String match;
  final bool isRegex;
  final Map<String, String> assignments;

  const MatchAssignBlock({
    super.name,
    super.rawContent,
    required this.target,
    required this.match,
    this.isRegex = false,
    required this.assignments,
  }) : super(type: BlockType.matchAssign);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'target': target,
        'match': match,
        'isRegex': isRegex,
        'assignments': assignments,
      };
}

/// MATCH_GOTO block
class MatchGotoBlock extends PatchBlock {
  final String target;
  final String match;
  final bool isRegex;
  final String gotoTarget;

  const MatchGotoBlock({
    super.name,
    super.rawContent,
    required this.target,
    required this.match,
    this.isRegex = false,
    required this.gotoTarget,
  }) : super(type: BlockType.matchGoto);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'target': target,
        'match': match,
        'isRegex': isRegex,
        'gotoTarget': gotoTarget,
      };
}

/// GOTO block
class GotoBlock extends PatchBlock {
  final String gotoTarget;

  const GotoBlock({
    super.name,
    super.rawContent,
    required this.gotoTarget,
  }) : super(type: BlockType.goto);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'gotoTarget': gotoTarget,
      };
}

/// ADD_FILES block
class AddFilesBlock extends PatchBlock {
  final String source;
  final String target;
  final bool extract;

  const AddFilesBlock({
    super.name,
    super.rawContent,
    required this.source,
    required this.target,
    this.extract = false,
  }) : super(type: BlockType.addFiles);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'source': source,
        'target': target,
        'extract': extract,
      };
}

/// REMOVE_FILES block
class RemoveFilesBlock extends PatchBlock {
  final List<String> targets;

  const RemoveFilesBlock({
    super.name,
    super.rawContent,
    required this.targets,
  }) : super(type: BlockType.removeFiles);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'targets': targets,
      };
}

/// SIGNATURE_REVISE block
class SignatureReviseBlock extends PatchBlock {
  final String target;

  const SignatureReviseBlock({
    super.name,
    super.rawContent,
    required this.target,
  }) : super(type: BlockType.signatureRevise);

  @override
  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'target': target,
      };
}

/// Complete patch file
class PatchFile {
  final String filePath;
  final PatchMetadata metadata;
  final List<PatchBlock> blocks;
  final List<String> comments;

  const PatchFile({
    required this.filePath,
    required this.metadata,
    required this.blocks,
    this.comments = const [],
  });

  int get blockCount => blocks.length;

  Map<String, int> get blockStats {
    final stats = <String, int>{};
    for (final block in blocks) {
      stats[block.type.name] = (stats[block.type.name] ?? 0) + 1;
    }
    return stats;
  }

  Map<String, dynamic> toJson() => {
        'filePath': filePath,
        'metadata': metadata.toJson(),
        'blocks': blocks.map((b) => b.toJson()).toList(),
        'comments': comments,
      };
}

/// Parse result wrapper
class ParseResult<T> {
  final bool success;
  final T? data;
  final String? error;

  const ParseResult.success(this.data)
      : success = true,
        error = null;

  const ParseResult.failure(this.error)
      : success = false,
        data = null;
}

/// Execution summary
class ExecutionSummary {
  final bool success;
  final int blocksExecuted;
  final int blocksSkipped;
  final List<String> filesModified;
  final List<String> filesAdded;
  final List<String> filesRemoved;
  final Map<String, String> variables;
  final List<String> errors;
  final List<String> logs;

  const ExecutionSummary({
    required this.success,
    required this.blocksExecuted,
    required this.blocksSkipped,
    required this.filesModified,
    required this.filesAdded,
    required this.filesRemoved,
    required this.variables,
    required this.errors,
    required this.logs,
  });
}
