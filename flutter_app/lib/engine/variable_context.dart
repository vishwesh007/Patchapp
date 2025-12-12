/// Variable Context and Interpolation Engine
/// Handles variable storage and string interpolation
library;

/// Variable context for execution
class VariableContext {
  final Map<String, String> _variables = {};
  final Map<String, String> _captureGroups = {};

  /// Set a variable value
  void setVariable(String name, String value) {
    _variables[name] = value;
  }

  /// Get a variable value
  String? getVariable(String name) => _variables[name];

  /// Check if variable exists
  bool hasVariable(String name) => _variables.containsKey(name);

  /// Get all variables
  Map<String, String> getAllVariables() => Map.from(_variables);

  /// Set capture groups from regex match
  void setCaptureGroups(Match? match) {
    _captureGroups.clear();
    if (match != null) {
      for (int i = 1; i <= match.groupCount; i++) {
        final value = match.group(i);
        if (value != null) {
          _captureGroups['GROUP$i'] = value;
        }
      }
    }
  }

  /// Get capture group value
  String? getCaptureGroup(String name) => _captureGroups[name];

  /// Clear capture groups
  void clearCaptureGroups() => _captureGroups.clear();

  /// Clear all context
  void clear() {
    _variables.clear();
    _captureGroups.clear();
  }

  /// Clone context
  VariableContext clone() {
    final newContext = VariableContext();
    newContext._variables.addAll(_variables);
    newContext._captureGroups.addAll(_captureGroups);
    return newContext;
  }
}

/// Interpolate string with variables and capture groups
String interpolate(String template, VariableContext context, {String? packageName}) {
  var result = template;

  // Replace ${...} patterns
  result = result.replaceAllMapped(
    RegExp(r'\$\{([^}]+)\}'),
    (match) {
      final name = match.group(1)!;

      // Check capture groups first for GROUP* names
      if (name.startsWith('GROUP')) {
        final captureValue = context.getCaptureGroup(name);
        if (captureValue != null) {
          return captureValue;
        }
      }

      // Check variables
      final varValue = context.getVariable(name);
      return varValue ?? match.group(0)!;
    },
  );

  // Replace %PACKAGE_NAME% placeholder
  if (packageName != null) {
    result = result.replaceAll('%PACKAGE_NAME%', packageName);
  }

  return result;
}

/// Check if string contains variable references
bool hasVariables(String text) {
  return RegExp(r'\$\{[^}]+\}').hasMatch(text) || text.contains('%PACKAGE_NAME%');
}

/// Extract variable names from string
List<String> extractVariableNames(String text) {
  final names = <String>[];
  final regex = RegExp(r'\$\{([^}]+)\}');
  for (final match in regex.allMatches(text)) {
    final name = match.group(1)!;
    if (!names.contains(name)) {
      names.add(name);
    }
  }
  return names;
}
