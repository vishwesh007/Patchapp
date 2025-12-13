/// Patch Builder - Constructs patch.txt content
/// Port of PCompiler's ReactiveBuilder with fluent API
library;

/// Regex patterns for smali escaping
class RegexPatterns {
  /// Matches Smali register references (p0, v1, etc.)
  static final registers = RegExp(r'[pv]\d+');

  /// Matches 8 consecutive spaces
  static final eightSpaces = RegExp(r' {8}');

  /// Matches multiple blank lines
  static final multipleBlankLines = RegExp(r'[\t ]*\r?\n[\t ]*');
}

/// Fluent builder for constructing patch blocks
class PatchBuilder {
  final StringBuffer _buffer = StringBuffer();

  /// Create empty builder
  PatchBuilder();

  /// Insert [TAG] start block
  PatchBuilder insertStartTag(String tag) {
    _buffer
      ..writeln()
      ..writeln('[${tag.toUpperCase()}]');
    return this;
  }

  /// Insert [/TAG] end block
  PatchBuilder insertEndTag(String tag) {
    _buffer.writeln('[/${tag.toUpperCase()}]');
    return this;
  }

  /// Insert TAG: followed by content
  PatchBuilder insertTag(String content, String tag) {
    if (content.isNotEmpty) {
      _buffer
        ..writeln('${tag.toUpperCase()}:')
        ..writeln(content);
    }
    return this;
  }

  /// Insert about section with [TAG] wrapper
  PatchBuilder insertAboutTag(String content, String tag) {
    if (content.isNotEmpty) {
      _buffer
        ..writeln('[${tag.toUpperCase()}]')
        ..writeln(content)
        ..writeln('[/${tag.toUpperCase()}]');
    }
    return this;
  }

  /// Insert MATCH: tag with optional escaping
  PatchBuilder insertMatchTag(String content, {bool escapeSmali = false}) {
    if (content.isNotEmpty) {
      final processedContent = escapeSmali ? escapeFind(content) : content;
      _buffer
        ..writeln('MATCH:')
        ..writeln(processedContent);
    }
    return this;
  }

  /// Insert REPLACE: tag (can be empty for deletion)
  PatchBuilder insertReplaceTag(String content) {
    _buffer.writeln('REPLACE:');
    if (content.isNotEmpty) {
      _buffer.writeln(content);
    }
    return this;
  }

  /// Insert TARGET: tag
  PatchBuilder insertTargetTag(String content) {
    if (content.isNotEmpty) {
      _buffer
        ..writeln('TARGET:')
        ..writeln(content);
    }
    return this;
  }

  /// Insert REGEX: true if enabled
  PatchBuilder regexTrue(bool enabled) {
    if (enabled) {
      _buffer
        ..writeln('REGEX:')
        ..writeln('true');
    }
    return this;
  }

  /// Insert EXTRACT: true if enabled
  PatchBuilder extractTrue(bool enabled) {
    if (enabled) {
      _buffer
        ..writeln('EXTRACT:')
        ..writeln('true');
    }
    return this;
  }

  /// Insert SMALI_NEEDED: true if enabled
  PatchBuilder smaliTrue(bool enabled) {
    if (enabled) {
      _buffer
        ..writeln('SMALI_NEEDED:')
        ..writeln('true');
    }
    return this;
  }

  /// Insert NAME: for named blocks
  PatchBuilder insertName(String name) {
    if (name.isNotEmpty) {
      _buffer
        ..writeln('NAME:')
        ..writeln(name);
    }
    return this;
  }

  /// Insert GOTO: target
  PatchBuilder insertGoto(String target) {
    if (target.isNotEmpty) {
      _buffer
        ..writeln('GOTO:')
        ..writeln(target);
    }
    return this;
  }

  /// Insert SOURCE: path
  PatchBuilder insertSource(String source) {
    if (source.isNotEmpty) {
      _buffer
        ..writeln('SOURCE:')
        ..writeln(source);
    }
    return this;
  }

  /// Insert assignment variable
  PatchBuilder insertAssign(String varName, String groupIndex) {
    if (varName.isNotEmpty && groupIndex.isNotEmpty) {
      _buffer
        ..writeln('ASSIGN:')
        ..writeln('$varName=$groupIndex');
    }
    return this;
  }

  /// Insert multiple assignments
  PatchBuilder insertAssignments(Map<String, String> assignments) {
    if (assignments.isNotEmpty) {
      _buffer.writeln('ASSIGN:');
      for (final entry in assignments.entries) {
        _buffer.writeln('${entry.key}=${entry.value}');
      }
    }
    return this;
  }

  /// Insert SCRIPT: path for EXECUTE_DEX
  PatchBuilder insertScript(String scriptPath) {
    if (scriptPath.isNotEmpty) {
      _buffer
        ..writeln('SCRIPT:')
        ..writeln(scriptPath);
    }
    return this;
  }

  /// Insert MAIN_CLASS: for EXECUTE_DEX
  PatchBuilder insertMainClass(String mainClass) {
    if (mainClass.isNotEmpty) {
      _buffer
        ..writeln('MAIN_CLASS:')
        ..writeln(mainClass);
    }
    return this;
  }

  /// Insert ENTRANCE: method for EXECUTE_DEX
  PatchBuilder insertEntrance(String entrance) {
    if (entrance.isNotEmpty) {
      _buffer
        ..writeln('ENTRANCE:')
        ..writeln(entrance);
    }
    return this;
  }

  /// Insert PARAM: for EXECUTE_DEX
  PatchBuilder insertParam(String param) {
    if (param.isNotEmpty) {
      _buffer
        ..writeln('PARAM:')
        ..writeln(param);
    }
    return this;
  }

  /// Escape comment with # prefix for each line
  PatchBuilder escapeComment(String comment) {
    if (comment.isNotEmpty) {
      final escaped = '# ${comment.replaceAll('\n', '\n# ')}';
      _buffer.writeln(escaped);
    }
    return this;
  }

  /// Insert raw content directly
  PatchBuilder insertRaw(String content) {
    _buffer.write(content);
    return this;
  }

  /// Insert raw content with newline
  PatchBuilder insertRawLine(String content) {
    _buffer.writeln(content);
    return this;
  }

  /// Insert blank line
  PatchBuilder insertBlankLine() {
    _buffer.writeln();
    return this;
  }

  /// Escape smali patterns for regex matching
  /// Port of PCompiler's escapeFind method
  String escapeFind(String find) {
    var result = find
        // Escape dots in instructions
        .replaceAll('    .', '    \\.')
        // Escape registers to regex groups
        .replaceAllMapped(
          RegexPatterns.registers,
          (m) => '([pv]\\\\d+)',
        )
        // Escape braces
        .replaceAll('{', '\\{')
        .replaceAll('}', '\\}')
        // Escape dollar signs
        .replaceAll('\$', '\\\$')
        // Escape common smali directives
        .replaceAll('.method', '\\.method')
        .replaceAll('.end method', '\\.end method')
        .replaceAll('.prologue', '\\.prologue')
        .replaceAll('.line ', '\\.line ')
        // Convert line breaks to regex
        .replaceAll('\n', '\\n    ')
        // Normalize spacing
        .replaceAllMapped(
          RegexPatterns.eightSpaces,
          (m) => '    ',
        );

    return result;
  }

  /// Get the built patch content
  @override
  String toString() => _buffer.toString();

  /// Clear the builder
  void clear() => _buffer.clear();

  /// Check if builder has content
  bool get isEmpty => _buffer.isEmpty;

  /// Check if builder has content
  bool get isNotEmpty => _buffer.isNotEmpty;
}

/// Builder listener callbacks
abstract class PatchBuildListener {
  void onSuccess();
  void onError(String message);
}
