class ExpressionEvaluator {
  // Evaluates a condition string against current variables
  // Supported: "key > val", "key < val", "key == val", "key >= val", "key <= val", "key != val"
  // Also supports boolean literals "true", "false"
  bool evaluateCondition(String condition, Map<String, dynamic> variables) {
    condition = condition.trim();
    if (condition == 'true') return true;
    if (condition == 'false') return false;
    if (condition.isEmpty) return true;

    // Define operators
    final operators = ['>=', '<=', '==', '!=', '>', '<'];

    for (final op in operators) {
      if (condition.contains(op)) {
        final parts = condition.split(op);
        if (parts.length != 2) continue; // Malformed

        final key = parts[0].trim();
        final valStr = parts[1].trim();

        final dynamic varValue = variables[key] ?? 0; // Default to 0 if missing
        final dynamic checkValue = _parseValue(valStr);

        return _compare(varValue, checkValue, op);
      }
    }

    // Check if it's just a boolean variable name
    if (variables.containsKey(condition)) {
      return variables[condition] == true;
    }

    return false; // Default fail
  }

  // Evaluates and applies an action to variables
  // Supported: "key = val", "key += val", "key -= val"
  // Returns the updated variables map (in-place modification)
  void evaluateAction(String action, Map<String, dynamic> variables) {
    action = action.trim();
    if (action.isEmpty) return;

    if (action.contains('+=')) {
      final parts = action.split('+=');
      final key = parts[0].trim();
      final val = _parseValue(parts[1].trim());
      final current = variables[key] ?? 0;
      if (current is num && val is num) {
        variables[key] = current + val;
      }
    } else if (action.contains('-=')) {
      final parts = action.split('-=');
      final key = parts[0].trim();
      final val = _parseValue(parts[1].trim());
      final current = variables[key] ?? 0;
      if (current is num && val is num) {
        variables[key] = current - val;
      }
    } else if (action.contains('=')) {
      final parts = action.split('=');
      final key = parts[0].trim();
      final val = _parseValue(parts[1].trim());
      variables[key] = val;
    }
  }

  dynamic _parseValue(String valStr) {
    valStr = valStr.trim();
    if (valStr == 'true') return true;
    if (valStr == 'false') return false;
    // Remove quotes for strings
    if ((valStr.startsWith('"') && valStr.endsWith('"')) ||
        (valStr.startsWith("'") && valStr.endsWith("'"))) {
      return valStr.substring(1, valStr.length - 1);
    }
    // Try parse number
    return num.tryParse(valStr) ?? valStr;
  }

  bool _compare(dynamic a, dynamic b, String op) {
    // Basic type safety checks
    if (a is num && b is num) {
      switch (op) {
        case '>':
          return a > b;
        case '<':
          return a < b;
        case '>=':
          return a >= b;
        case '<=':
          return a <= b;
        case '==':
          return a == b;
        case '!=':
          return a != b;
      }
    }
    // String/Bool equality
    if (op == '==') return a == b;
    if (op == '!=') return a != b;

    return false;
  }
}
