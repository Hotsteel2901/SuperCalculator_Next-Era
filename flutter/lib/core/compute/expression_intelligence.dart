import 'dart:math' as math;

import 'computation.dart';

/// Diagnostic severity for real-time expression analysis.
enum DiagnosticSeverity { info, warning, error }

/// A single actionable fix suggestion that can be applied with one tap.
class ExpressionFixSuggestion {
  const ExpressionFixSuggestion({
    required this.titleZh,
    required this.titleEn,
    required this.fixedExpression,
    required this.reasonZh,
    required this.reasonEn,
    this.severity = DiagnosticSeverity.warning,
  });

  final String titleZh;
  final String titleEn;
  final String fixedExpression;
  final String reasonZh;
  final String reasonEn;
  final DiagnosticSeverity severity;

  String title(bool isZh) => isZh ? titleZh : titleEn;
  String reason(bool isZh) => isZh ? reasonZh : reasonEn;
}

/// Context-aware completion candidate at the current cursor position.
class SmartCompletionItem {
  const SmartCompletionItem({
    required this.label,
    required this.insertText,
    required this.descriptionZh,
    required this.descriptionEn,
    this.replaceLength = 0,
    this.caretBack = 0,
    this.isHighlight = false,
  });

  final String label;
  final String insertText;
  final String descriptionZh;
  final String descriptionEn;
  final int replaceLength;
  final int caretBack;
  final bool isHighlight;

  String description(bool isZh) => isZh ? descriptionZh : descriptionEn;
}

/// Full real-time analysis result for an expression.
class ExpressionAnalysis {
  const ExpressionAnalysis({
    required this.raw,
    required this.normalized,
    required this.isEmpty,
    required this.isValid,
    required this.isBalanced,
    required this.unclosedBrackets,
    required this.hasTrailingOperator,
    required this.suggestions,
    this.errorMessageZh,
    this.errorMessageEn,
    this.previewValue,
    this.exactSymbolicPreview,
  });

  final String raw;
  final String normalized;
  final bool isEmpty;
  final bool isValid;
  final bool isBalanced;
  final int unclosedBrackets;
  final bool hasTrailingOperator;
  final List<ExpressionFixSuggestion> suggestions;
  final String? errorMessageZh;
  final String? errorMessageEn;
  final double? previewValue;
  final String? exactSymbolicPreview;

  String? errorMessage(bool isZh) => isZh ? errorMessageZh : errorMessageEn;
}

/// Intelligent expression normalization, real-time error diagnostics,
/// one-tap correction suggestions, context-aware completion, and exact
/// fraction / symbolic constant recognition.
abstract final class ExpressionIntelligence {
  /// All built-in function names supported by the upgraded [ExpressionEngine].
  static const Set<String> knownFunctions = <String>{
    'sin',
    'cos',
    'tan',
    'cot',
    'sec',
    'csc',
    'asin',
    'acos',
    'atan',
    'atan2',
    'acot',
    'sinh',
    'cosh',
    'tanh',
    'asinh',
    'acosh',
    'atanh',
    'sqrt',
    'cbrt',
    'root',
    'exp',
    'exp2',
    'expm1',
    'ln',
    'log',
    'log10',
    'log2',
    'log1p',
    'abs',
    'sign',
    'floor',
    'ceil',
    'round',
    'trunc',
    'frac',
    'deg',
    'rad',
    'min',
    'max',
    'clamp',
    'pow',
    'hypot',
    'mod',
    'gcd',
    'lcm',
    'ncr',
    'npr',
    'gamma',
    'lgamma',
    'erf',
    'erfc',
    'sinc',
    'sigmoid',
    'step',
  };

  static const Set<String> knownConstants = <String>{
    'pi',
    'e',
    'tau',
    'phi',
    'ln2',
    'ln10',
    'sqrt2',
    'inf',
  };

  static const Set<String> knownVariables = <String>{'x', 'y', 't', 'theta'};

  static const Map<String, (int minArgs, int maxArgs)> functionArity =
      <String, (int, int)>{
        'atan2': (2, 2),
        'pow': (2, 2),
        'root': (2, 2),
        'hypot': (2, 2),
        'mod': (2, 2),
        'gcd': (2, 2),
        'lcm': (2, 2),
        'ncr': (2, 2),
        'npr': (2, 2),
        'log': (1, 2),
        'min': (2, 16),
        'max': (2, 16),
        'clamp': (3, 3),
      };

  static const Map<String, String> _fullWidthMap = <String, String>{
    '（': '(',
    '）': ')',
    '【': '[',
    '】': ']',
    '［': '[',
    '］': ']',
    '｛': '{',
    '｝': '}',
    '，': ',',
    '、': ',',
    '；': ';',
    '＋': '+',
    '－': '-',
    '−': '-',
    '–': '-',
    '—': '-',
    '×': '*',
    '·': '*',
    '•': '*',
    '＊': '*',
    '÷': '/',
    '／': '/',
    '＾': '^',
    '＝': '=',
    '＜': '<',
    '＞': '>',
    '≤': '<=',
    '≥': '>=',
    '≠': '!=',
    '！': '!',
    '。': '.',
    '．': '.',
    '％': '%',
    '：': ':',
    '∕': '/',
    '∙': '*',
    '⋅': '*',
    '✕': '*',
    '⁻': '-',
    'π': 'pi',
    'Π': 'pi',
    'τ': 'tau',
    'φ': 'phi',
    '∞': 'inf',
    '²': '^2',
    '³': '^3',
    '⁴': '^4',
    '⁰': '^0',
    '¹': '^1',
  };

  /// Presentational equivalents are safe on paste; contradictory grouping is
  /// not. Retain a mismatched pair until the editor confirms one correction.
  static int? conflictingBracket(String text) {
    const pairs = {
      '(': ')',
      '[': ']',
      '{': '}',
      '（': '）',
      '【': '】',
      '［': '］',
      '｛': '｝',
    };
    final opens = <String>[];
    for (var i = 0; i < text.length; i++) {
      final c = text[i];
      if (pairs.containsKey(c)) {
        opens.add(c);
      } else if (pairs.containsValue(c)) {
        if (opens.isEmpty || pairs[opens.removeLast()] != c) return i;
      }
    }
    return null;
  }

  static String normalizePaste(String text) {
    if (conflictingBracket(text) != null) return text;
    return normalizeUnicode(text);
  }

  static final _indices = RegExp(r'[⁻⁺]?[⁰¹²³⁴⁵⁶⁷⁸⁹]+');
  static final _wide = RegExp(r'[０-９Ａ-Ｚａ-ｚ]');
  static final _radicand = RegExp(
    r'(?:[0-9]+(?:\.[0-9]+)?|[A-Za-z_][A-Za-z0-9_]*)',
  );

  /// Converts full-width Chinese punctuation, Unicode math operators,
  /// superscripts, square root signs, and `**` into clean canonical ASCII
  /// math syntax without breaking valid expressions.
  static String normalizeUnicode(String raw) {
    if (raw.isEmpty) return raw;
    raw = raw.replaceAllMapped(
      _wide,
      (m) => String.fromCharCode(m[0]!.codeUnitAt(0) - 0xfee0),
    );
    raw = raw.replaceAllMapped(_indices, (m) {
      const digits = '⁰¹²³⁴⁵⁶⁷⁸⁹';
      final index = m[0]!;
      final value = index
          .split('')
          .map(
            (c) => c == '⁻'
                ? '-'
                : c == '⁺'
                ? '+'
                : digits.indexOf(c).toString(),
          )
          .join();
      return value.startsWith('-') || value.startsWith('+')
          ? '^($value)'
          : '^$value';
    });
    final buffer = StringBuffer();
    for (var i = 0; i < raw.length; i++) {
      final ch = raw[i];
      if (ch == '√') {
        // Handle √(expr) or √x or √2
        if (i + 1 < raw.length && (raw[i + 1] == '(' || raw[i + 1] == '（')) {
          buffer.write('sqrt');
        } else {
          final match = _radicand.matchAsPrefix(raw, i + 1);
          if (match != null) {
            buffer.write('sqrt(${match.group(0)})');
            i += match.group(0)!.length;
          } else {
            buffer.write('sqrt(');
          }
        }
        continue;
      }
      final mapped = _fullWidthMap[ch];
      if (mapped != null) {
        buffer.write(mapped);
      } else {
        buffer.write(ch);
      }
    }
    var result = buffer.toString();
    // Convert Python-style ** to ^
    result = result.replaceAll('**', '^');
    // Normalize [ ] and { } to ( ) for arithmetic evaluation
    result = result
        .replaceAll('[', '(')
        .replaceAll(']', ')')
        .replaceAll('{', '(')
        .replaceAll('}', ')');
    return result;
  }

  /// Inserts implicit multiplication signs where mathematically unambiguous:
  /// e.g. `2x` -> `2*x`, `2(x+1)` -> `2*(x+1)`, `(x+1)(x-1)` -> `(x+1)*(x-1)`,
  /// `2sin(x)` -> `2*sin(x)`, `x(x+1)` -> `x*(x+1)`, `pi x` -> `pi*x`.
  static String insertImplicitMultiplication(
    String source, {
    Set<String> customFunctions = const <String>{},
  }) {
    if (source.isEmpty) return source;
    final tokens = _tokenizeForImplicitMul(source);
    if (tokens.length < 2) return source;
    final out = StringBuffer();
    for (var i = 0; i < tokens.length; i++) {
      final current = tokens[i];
      if (i > 0) {
        final prev = tokens[i - 1];
        if (_needsImplicitMul(prev, current, customFunctions)) {
          out.write('*');
        } else if ((prev.kind == _TokKind.number &&
                current.kind == _TokKind.number) ||
            prev.text.toLowerCase() == 'mod' ||
            current.text.toLowerCase() == 'mod') {
          // Preserve malformed adjacent numbers so the parser rejects them.
          out.write(' ');
        }
      }
      out.write(current.text);
    }
    return out.toString();
  }

  static bool _needsImplicitMul(
    _SimpleToken prev,
    _SimpleToken next,
    Set<String> customFunctions,
  ) {
    bool isFunction(String name) =>
        knownFunctions.contains(name.toLowerCase()) ||
        customFunctions.contains(name.toLowerCase());
    // Never insert * before '(' if prev is a known function name
    if (prev.kind == _TokKind.ident &&
        next.kind == _TokKind.lparen &&
        isFunction(prev.text)) {
      return false;
    }
    // Never insert * around keyword operator `mod`
    if (prev.text.toLowerCase() == 'mod' || next.text.toLowerCase() == 'mod') {
      return false;
    }
    final prevCanEndFactor =
        prev.kind == _TokKind.number ||
        prev.kind == _TokKind.rparen ||
        prev.kind == _TokKind.factorial ||
        (prev.kind == _TokKind.ident && !isFunction(prev.text));
    final nextCanStartFactor =
        next.kind == _TokKind.lparen ||
        next.kind == _TokKind.ident ||
        (next.kind == _TokKind.number &&
            (prev.kind == _TokKind.rparen || prev.kind == _TokKind.factorial));
    return prevCanEndFactor && nextCanStartFactor;
  }

  static List<_SimpleToken> _tokenizeForImplicitMul(String source) {
    final result = <_SimpleToken>[];
    var i = 0;
    while (i < source.length) {
      final ch = source[i];
      if (ch.trim().isEmpty) {
        i++;
        continue;
      }
      if (_isDigit(ch) ||
          (ch == '.' && i + 1 < source.length && _isDigit(source[i + 1]))) {
        final start = i;
        while (i < source.length && _isDigit(source[i])) {
          i++;
        }
        if (i < source.length && source[i] == '.') {
          i++;
          while (i < source.length && _isDigit(source[i])) {
            i++;
          }
        }
        // Scientific notation: e.g. 1e-5, 2.5E+3 (only when followed by digits or +/- digits)
        if (i < source.length && (source[i] == 'e' || source[i] == 'E')) {
          var probe = i + 1;
          if (probe < source.length &&
              (source[probe] == '+' || source[probe] == '-')) {
            probe++;
          }
          if (probe < source.length && _isDigit(source[probe])) {
            i = probe;
            while (i < source.length && _isDigit(source[i])) {
              i++;
            }
          }
        }
        result.add(_SimpleToken(_TokKind.number, source.substring(start, i)));
        continue;
      }
      if (_isIdentStart(ch)) {
        final start = i;
        while (i < source.length && _isIdentPart(source[i])) {
          i++;
        }
        result.add(_SimpleToken(_TokKind.ident, source.substring(start, i)));
        continue;
      }
      if (ch == '(') {
        result.add(const _SimpleToken(_TokKind.lparen, '('));
        i++;
        continue;
      }
      if (ch == ')') {
        result.add(const _SimpleToken(_TokKind.rparen, ')'));
        i++;
        continue;
      }
      if (ch == '!' && !(i + 1 < source.length && source[i + 1] == '=')) {
        result.add(const _SimpleToken(_TokKind.factorial, '!'));
        i++;
        continue;
      }
      // Two-char comparison operators
      if (i + 1 < source.length) {
        final two = source.substring(i, i + 2);
        if (two == '<=' || two == '>=' || two == '==' || two == '!=') {
          result.add(_SimpleToken(_TokKind.other, two));
          i += 2;
          continue;
        }
      }
      result.add(_SimpleToken(_TokKind.other, ch));
      i++;
    }
    return result;
  }

  /// Full normalization pipeline used by the parser and diagnostics.
  static String normalize(
    String raw, {
    Set<String> customFunctions = const <String>{},
  }) {
    final ascii = normalizeUnicode(raw.trim());
    return insertImplicitMultiplication(
      ascii,
      customFunctions: customFunctions,
    );
  }

  /// Performs comprehensive real-time diagnostics on [raw], returning balanced
  /// status, error messages, one-tap correction suggestions, and instant
  /// preview evaluation at [sampleX].
  static ExpressionAnalysis analyze(
    String raw, {
    String mode = 'function',
    double sampleX = 0,
    double sampleY = 0,
  }) {
    if (raw.length > 2048) {
      return ExpressionAnalysis(
        raw: raw,
        normalized: '',
        isEmpty: false,
        isValid: false,
        isBalanced: false,
        unclosedBrackets: 0,
        hasTrailingOperator: false,
        suggestions: const [],
        errorMessageZh: '表达式最多 2048 个字符。',
        errorMessageEn: 'Maximum length: 2048 characters.',
      );
    }
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return const ExpressionAnalysis(
        raw: '',
        normalized: '',
        isEmpty: true,
        isValid: false,
        isBalanced: true,
        unclosedBrackets: 0,
        hasTrailingOperator: false,
        suggestions: <ExpressionFixSuggestion>[],
      );
    }

    final suggestions = <ExpressionFixSuggestion>[];
    final seenFixes = <String>{trimmed};

    void addFix({
      required String titleZh,
      required String titleEn,
      required String fixed,
      required String reasonZh,
      required String reasonEn,
      DiagnosticSeverity severity = DiagnosticSeverity.warning,
    }) {
      final candidate = fixed.trim();
      if (candidate.isEmpty || !seenFixes.add(candidate)) return;
      suggestions.add(
        ExpressionFixSuggestion(
          titleZh: titleZh,
          titleEn: titleEn,
          fixedExpression: candidate,
          reasonZh: reasonZh,
          reasonEn: reasonEn,
          severity: severity,
        ),
      );
    }

    // 1. Detect full-width or Unicode symbols
    final asciiOnly = normalizeUnicode(trimmed);
    if (asciiOnly != trimmed) {
      addFix(
        titleZh: '转为标准符号：$asciiOnly',
        titleEn: 'Normalize symbols: $asciiOnly',
        fixed: asciiOnly,
        reasonZh: '检测到中文全角或特殊数学符号，可一键规范化。',
        reasonEn: 'Detected full-width or Unicode math symbols.',
        severity: DiagnosticSeverity.info,
      );
    }

    // 2. Detect "y = ..." or "f(x) = ..." prefix in function mode
    if (mode == 'function' || mode == 'multi') {
      final eqPrefix = RegExp(
        r'^(?:y|f\s*\(\s*x\s*\))\s*=\s*(.+)$',
        caseSensitive: false,
      ).firstMatch(asciiOnly);
      if (eqPrefix != null) {
        final rhs = eqPrefix.group(1)!.trim();
        addFix(
          titleZh: '去除等号前缀：$rhs',
          titleEn: 'Strip prefix: $rhs',
          fixed: rhs,
          reasonZh: '函数模式只需输入右侧表达式，无需写 "y =" 或 "f(x) ="。',
          reasonEn: 'Function mode expects only the right-hand side.',
          severity: DiagnosticSeverity.error,
        );
      }
    }

    // 3. Detect "lhs = rhs" in implicit mode -> "(lhs) - (rhs)"
    if (mode == 'implicit' &&
        asciiOnly.contains('=') &&
        !asciiOnly.contains('==') &&
        !asciiOnly.contains('<=') &&
        !asciiOnly.contains('>=') &&
        !asciiOnly.contains('!=')) {
      final parts = asciiOnly.split('=');
      if (parts.length == 2 &&
          parts[0].trim().isNotEmpty &&
          parts[1].trim().isNotEmpty) {
        final converted = '(${parts[0].trim()}) - (${parts[1].trim()})';
        addFix(
          titleZh: '转为隐式方程：$converted',
          titleEn: 'Convert to f(x,y)=0: $converted',
          fixed: converted,
          reasonZh: '隐式模式绘制 f(x,y) = 0，已自动移项。',
          reasonEn: 'Implicit mode plots f(x,y) = 0.',
          severity: DiagnosticSeverity.info,
        );
      }
    }

    // 4. Duplicate operators like `++`, `//`, `^^`, `+-*`
    final dupOp = RegExp(r'([+\-*/^])\s*\1+').firstMatch(asciiOnly);
    if (dupOp != null) {
      final fixed = asciiOnly.replaceAllMapped(
        RegExp(r'([+\-*/^])\s*\1+'),
        (m) => m.group(1)!,
      );
      addFix(
        titleZh: '合并重复运算符：$fixed',
        titleEn: 'Fix duplicate operator: $fixed',
        fixed: fixed,
        reasonZh: '检测到连续重复的运算符 "${dupOp.group(0)}"。',
        reasonEn: 'Found repeated operator "${dupOp.group(0)}".',
        severity: DiagnosticSeverity.error,
      );
    }

    // 5. Missing parentheses after function name: e.g., "sin x", "sqrt 2", "sinx"
    for (final fn in knownFunctions) {
      final spacedCall = RegExp(
        r'\b' + fn + r'\s+([0-9]+(?:\.[0-9]+)?|[a-zA-Z_][a-zA-Z0-9_]*)',
        caseSensitive: false,
      ).firstMatch(asciiOnly);
      if (spacedCall != null) {
        final arg = spacedCall.group(1)!;
        final fixed = asciiOnly.replaceFirst(spacedCall.group(0)!, '$fn($arg)');
        addFix(
          titleZh: '补全函数括号：$fn($arg)',
          titleEn: 'Add parentheses: $fn($arg)',
          fixed: fixed,
          reasonZh: '函数 "$fn" 需要用括号包裹参数。',
          reasonEn: 'Function "$fn" requires parentheses around its argument.',
          severity: DiagnosticSeverity.error,
        );
        break;
      }
    }

    // 6. Empty parentheses `fn()` -> `fn(x)`
    final emptyCall = RegExp(r'([A-Za-z_][A-Za-z0-9_]*)\(\s*\)')
        .firstMatch(asciiOnly);
    if (emptyCall != null) {
      final fn = emptyCall.group(1)!;
      final defaultArg = mode == 'parametric' || mode == 'polar' ? 't' : 'x';
      final fixed = asciiOnly.replaceFirst(
        emptyCall.group(0)!,
        '$fn($defaultArg)',
      );
      addFix(
        titleZh: '补全参数：$fn($defaultArg)',
        titleEn: 'Fill argument: $fn($defaultArg)',
        fixed: fixed,
        reasonZh: '函数 "$fn()" 缺少参数。',
        reasonEn: 'Function "$fn()" is missing an argument.',
        severity: DiagnosticSeverity.error,
      );
    }

    // 7. Parentheses & bracket balance analysis
    var depth = 0;
    var extraClosing = 0;
    for (var i = 0; i < asciiOnly.length; i++) {
      final ch = asciiOnly[i];
      if (ch == '(') {
        depth++;
      } else if (ch == ')') {
        if (depth > 0) {
          depth--;
        } else {
          extraClosing++;
        }
      }
    }
    final isBalanced = depth == 0 && extraClosing == 0;
    if (depth > 0) {
      final fixed = '$asciiOnly${')' * depth}';
      addFix(
        titleZh: '自动补全 $depth 个右括号',
        titleEn: 'Close $depth missing ")"',
        fixed: fixed,
        reasonZh: '存在 $depth 个未闭合的左括号 "("。',
        reasonEn: '$depth unclosed "(" detected.',
        severity: DiagnosticSeverity.error,
      );
    } else if (extraClosing > 0) {
      var fixed = asciiOnly;
      for (var k = 0; k < extraClosing; k++) {
        final idx = fixed.lastIndexOf(')');
        if (idx >= 0) {
          fixed = fixed.substring(0, idx) + fixed.substring(idx + 1);
        }
      }
      addFix(
        titleZh: '移除多余的 $extraClosing 个右括号',
        titleEn: 'Remove $extraClosing extra ")"',
        fixed: fixed,
        reasonZh: '检测到 $extraClosing 个多余的右括号 ")"。',
        reasonEn: '$extraClosing unmatched ")" detected.',
        severity: DiagnosticSeverity.error,
      );
    }

    // 8. Trailing operator check
    final hasTrailingOperator =
        RegExp(r'[+\-*/^<>=,]$').hasMatch(asciiOnly) ||
        RegExp(r'\bmod$', caseSensitive: false).hasMatch(asciiOnly);
    if (hasTrailingOperator) {
      final stripped = asciiOnly
          .replaceFirst(RegExp(r'(?:[+\-*/^<>=,]|\bmod)$'), '')
          .trim();
      if (stripped.isNotEmpty) {
        addFix(
          titleZh: '移除末尾多余运算符：$stripped',
          titleEn: 'Remove trailing operator: $stripped',
          fixed: stripped,
          reasonZh: '表达式末尾缺少操作数。',
          reasonEn: 'Expression ends with an incomplete operator.',
          severity: DiagnosticSeverity.warning,
        );
      }
    }

    // 9. Function name typo detection via Levenshtein distance
    for (final match in RegExp(
      r'\b([A-Za-z_][A-Za-z0-9_]*)\s*\(',
    ).allMatches(asciiOnly)) {
      final ident = match.group(1)!;
      final lower = ident.toLowerCase();
      if (!knownFunctions.contains(lower)) {
        final closest = _closestFunction(lower);
        if (closest != null) {
          final fixed = asciiOnly.replaceFirst(
            RegExp(r'\b' + RegExp.escape(ident) + r'(?=\s*\()'),
            closest,
          );
          addFix(
            titleZh: '修正函数名 "$ident" → "$closest"',
            titleEn: 'Fix function "$ident" → "$closest"',
            fixed: fixed,
            reasonZh: '未识别函数 "$ident"，您可能想输入 "$closest"。',
            reasonEn: 'Unknown function "$ident"; did you mean "$closest"?',
            severity: DiagnosticSeverity.error,
          );
        }
      }
    }

    // 10. Detect fused function+variable like `sinx`, `cosx`, `tanx`, `lnx`, `sqrtx`
    for (final match in RegExp(r'\b([A-Za-z]{3,10})\b').allMatches(asciiOnly)) {
      final token = match.group(1)!;
      final lower = token.toLowerCase();
      if (knownFunctions.contains(lower) ||
          knownConstants.contains(lower) ||
          knownVariables.contains(lower)) {
        continue;
      }
      for (final fn in const <String>[
        'sin',
        'cos',
        'tan',
        'asin',
        'acos',
        'atan',
        'sinh',
        'cosh',
        'tanh',
        'sqrt',
        'cbrt',
        'ln',
        'log',
        'exp',
        'abs',
      ]) {
        if (lower.startsWith(fn) && lower.length > fn.length) {
          final tail = lower.substring(fn.length);
          if (tail == 'x' || tail == 'y' || tail == 't' || tail == 'pi') {
            final fixed = asciiOnly.replaceFirst(
              RegExp(r'\b' + RegExp.escape(token) + r'\b'),
              '$fn($tail)',
            );
            addFix(
              titleZh: '拆分函数调用："$token" → "$fn($tail)"',
              titleEn: 'Split "$token" → "$fn($tail)"',
              fixed: fixed,
              reasonZh: '检测到连写函数 "$token"，自动补全括号。',
              reasonEn: 'Looks like "$fn($tail)" without parentheses.',
              severity: DiagnosticSeverity.warning,
            );
            break;
          }
        }
      }
    }

    // 11. Detect literal division by zero
    if (RegExp(r'/\s*0(?:\.0+)?(?:\s|$|[+\-*/^)])').hasMatch(asciiOnly)) {
      suggestions.add(
        const ExpressionFixSuggestion(
          titleZh: '存在除以 0',
          titleEn: 'Division by zero',
          fixedExpression: '',
          reasonZh: '分母为 0 会导致结果无定义，请检查除数。',
          reasonEn: 'Dividing by zero produces an undefined value.',
          severity: DiagnosticSeverity.error,
        ),
      );
    }

    // 12. Compile & live evaluate
    final normalized = insertImplicitMultiplication(asciiOnly);
    final evalSource = mode == 'parametric' || mode == 'polar'
        ? normalized.replaceAll(RegExp(r'\b(?:t|theta)\b'), 'x')
        : normalized;

    double? preview;
    String? symbolic;
    bool isValid = false;
    String? errZh;
    String? errEn;

    // Multi-curve mode validates each semicolon-separated curve
    final toCompile = mode == 'multi'
        ? evalSource
              .split(RegExp(r'[;\n]+'))
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList()
        : <String>[evalSource];

    if (toCompile.isNotEmpty) {
      try {
        CompiledExpression? firstCompiled;
        for (final part in toCompile) {
          final compiled = ExpressionEngine.compile(part);
          firstCompiled ??= compiled;
        }
        isValid = isBalanced && !hasTrailingOperator;
        if (firstCompiled != null && isValid) {
          final v = firstCompiled.evaluate(x: sampleX, y: sampleY);
          if (v.isFinite) {
            preview = v;
            symbolic = recognizeExactForm(v);
          }
        }
      } on FormatException catch (e) {
        isValid = false;
        errZh = e.message;
        errEn = e.message;
      } catch (_) {
        isValid = false;
        errZh = '表达式语法有误，请检查括号与运算符。';
        errEn = 'Invalid expression syntax.';
      }
    }

    if (!isBalanced && errZh == null) {
      errZh = depth > 0 ? '缺少 $depth 个右括号 ")"' : '多出 $extraClosing 个右括号 ")"';
      errEn = depth > 0
          ? 'Missing $depth closing ")"'
          : '$extraClosing extra ")"';
    } else if (hasTrailingOperator && errZh == null) {
      errZh = '表达式末尾缺少操作数';
      errEn = 'Expression is incomplete';
    }

    return ExpressionAnalysis(
      raw: raw,
      normalized: normalized,
      isEmpty: false,
      isValid: isValid,
      isBalanced: isBalanced,
      unclosedBrackets: depth,
      hasTrailingOperator: hasTrailingOperator,
      suggestions: suggestions,
      errorMessageZh: errZh,
      errorMessageEn: errEn,
      previewValue: preview,
      exactSymbolicPreview: symbolic,
    );
  }

  /// Generates context-aware smart completion chips for the cursor at [offset].
  static final _prefixCache = <String, List<SmartCompletionItem>>{};
  static List<SmartCompletionItem> completionsFor(
    String text,
    int offset, {
    String mode = 'function',
  }) {
    if (text.length > 2048) return const [];
    final safeOffset = offset.clamp(0, text.length).toInt();
    final before = text.substring(0, safeOffset);
    final items = <SmartCompletionItem>[];

    // Check if user is mid-identifier (e.g. "si", "sq", "lo")
    // Work backward only through the token under the caret. Cache the
    // immutable prefix rows; expression text never leaves this isolate.
    var start = before.length;
    while (start > 0 && _isIdentPart(before[start - 1])) {
      start--;
    }
    while (start < before.length && _isDigit(before[start])) {
      start++;
    }
    if (start < before.length && before.length - start <= 24) {
      final prefix = before.substring(start).toLowerCase();
      final hit = _prefixCache[prefix];
      if (hit != null) return hit;
      if (!knownVariables.contains(prefix)) {
        final fnMatches =
            knownFunctions
                .where((fn) => fn.startsWith(prefix) && fn != prefix)
                .toList()
              ..sort();
        for (final fn in fnMatches.take(5)) {
          final arity = functionArity[fn];
          final commas = ',' * ((arity?.$1 ?? 1) - 1);
          items.add(
            SmartCompletionItem(
              label: '$fn($commas)',
              insertText: '$fn($commas)',
              replaceLength: prefix.length,
              caretBack: commas.length + 1,
              descriptionZh: _fnDescZh[fn] ?? '函数 $fn',
              descriptionEn: 'Function $fn',
              isHighlight: true,
            ),
          );
        }
        final constMatches = knownConstants.where(
          (c) => c.startsWith(prefix) && c != prefix,
        );
        for (final c in constMatches.take(2)) {
          items.add(
            SmartCompletionItem(
              label: c,
              insertText: c,
              replaceLength: prefix.length,
              descriptionZh: '常数 $c',
              descriptionEn: 'Constant $c',
            ),
          );
        }
        if (items.isNotEmpty) {
          if (_prefixCache.length >= 160) {
            _prefixCache.remove(_prefixCache.keys.first);
          }
          return _prefixCache[prefix] = List.unmodifiable(items);
        }
      }
    }

    // Count unclosed '(' before caret
    var openCount = 0;
    for (var i = 0; i < before.length; i++) {
      if (before[i] == '(') openCount++;
      if (before[i] == ')' && openCount > 0) openCount--;
    }

    final trimmedBefore = before.trimRight();
    final lastChar = trimmedBefore.isEmpty
        ? ''
        : trimmedBefore[trimmedBefore.length - 1];

    if (trimmedBefore.isEmpty || RegExp(r'[+\-*/^(,=<>]$').hasMatch(lastChar)) {
      // Expecting an operand / function start
      final primaryVar = mode == 'parametric' || mode == 'polar' ? 't' : 'x';
      items.addAll(<SmartCompletionItem>[
        SmartCompletionItem(
          label: primaryVar,
          insertText: primaryVar,
          descriptionZh: '主变量 $primaryVar',
          descriptionEn: 'Variable $primaryVar',
          isHighlight: true,
        ),
        if (mode == 'implicit' ||
            mode == 'surface' ||
            mode == 'contour' ||
            mode == 'direction' ||
            mode == 'vector')
          const SmartCompletionItem(
            label: 'y',
            insertText: 'y',
            descriptionZh: '变量 y',
            descriptionEn: 'Variable y',
            isHighlight: true,
          ),
        const SmartCompletionItem(
          label: 'sin()',
          insertText: 'sin()',
          caretBack: 1,
          descriptionZh: '正弦函数',
          descriptionEn: 'Sine',
        ),
        const SmartCompletionItem(
          label: 'cos()',
          insertText: 'cos()',
          caretBack: 1,
          descriptionZh: '余弦函数',
          descriptionEn: 'Cosine',
        ),
        const SmartCompletionItem(
          label: 'sqrt()',
          insertText: 'sqrt()',
          caretBack: 1,
          descriptionZh: '平方根',
          descriptionEn: 'Square root',
        ),
        const SmartCompletionItem(
          label: 'ln()',
          insertText: 'ln()',
          caretBack: 1,
          descriptionZh: '自然对数',
          descriptionEn: 'Natural log',
        ),
        const SmartCompletionItem(
          label: 'π',
          insertText: 'pi',
          descriptionZh: '圆周率 π',
          descriptionEn: 'Pi',
        ),
      ]);
      return items;
    }

    // After a value/variable/closing paren: suggest closing paren + operators
    if (openCount > 0) {
      items.add(
        const SmartCompletionItem(
          label: ')',
          insertText: ')',
          descriptionZh: '闭合右括号',
          descriptionEn: 'Close parenthesis',
          isHighlight: true,
        ),
      );
    }
    items.addAll(const <SmartCompletionItem>[
      SmartCompletionItem(
        label: 'x²',
        insertText: '^2',
        descriptionZh: '平方',
        descriptionEn: 'Square',
      ),
      SmartCompletionItem(
        label: '+',
        insertText: ' + ',
        descriptionZh: '加号',
        descriptionEn: 'Plus',
      ),
      SmartCompletionItem(
        label: '−',
        insertText: ' - ',
        descriptionZh: '减号',
        descriptionEn: 'Minus',
      ),
      SmartCompletionItem(
        label: '×',
        insertText: '*',
        descriptionZh: '乘号',
        descriptionEn: 'Multiply',
      ),
      SmartCompletionItem(
        label: '÷',
        insertText: '/',
        descriptionZh: '除号',
        descriptionEn: 'Divide',
      ),
      SmartCompletionItem(
        label: '^',
        insertText: '^',
        descriptionZh: '乘方',
        descriptionEn: 'Power',
      ),
    ]);
    return items;
  }

  /// Recognizes clean rational fractions (e.g. `1/3`, `-7/12`) and exact
  /// multiples of π, √2, √3, or e via continued-fraction approximation.
  static String? recognizeExactForm(double value, {double tolerance = 1e-10}) {
    if (!value.isFinite || value == 0) return null;
    if ((value - value.roundToDouble()).abs() < tolerance) return null;

    final rational = _asFraction(value, maxDenominator: 1000, tol: tolerance);
    if (rational != null) {
      return '${rational.$1}/${rational.$2}';
    }

    const constants = <(String, double)>[
      ('π', math.pi),
      ('√2', math.sqrt2),
      ('√3', 1.7320508075688772),
      ('e', math.e),
    ];
    for (final (symbol, base) in constants) {
      final ratio = value / base;
      if ((ratio - ratio.roundToDouble()).abs() < tolerance &&
          ratio.abs() <= 100) {
        final k = ratio.round();
        if (k == 1) return symbol;
        if (k == -1) return '-$symbol';
        return '$k$symbol';
      }
      final frac = _asFraction(ratio, maxDenominator: 48, tol: tolerance);
      if (frac != null) {
        final (num, den) = frac;
        if (num == 1) return '$symbol/$den';
        if (num == -1) return '-$symbol/$den';
        return '$num$symbol/$den';
      }
    }
    return null;
  }

  static (int, int)? _asFraction(
    double value, {
    required int maxDenominator,
    required double tol,
  }) {
    final sign = value < 0 ? -1 : 1;
    final x = value.abs();
    var h1 = 1;
    var h2 = 0;
    var k1 = 0;
    var k2 = 1;
    var b = x;
    for (var i = 0; i < 20; i++) {
      final a = b.floor();
      final h = a * h1 + h2;
      final k = a * k1 + k2;
      if (k > maxDenominator) break;
      h2 = h1;
      h1 = h;
      k2 = k1;
      k1 = k;
      if ((x - h1 / k1).abs() <= tol * math.max(1.0, x)) {
        if (k1 == 1) return null;
        return (sign * h1, k1);
      }
      final rem = b - a;
      if (rem < 1e-14) break;
      b = 1 / rem;
    }
    return null;
  }

  static String? _closestFunction(String unknown) {
    if (unknown.length < 2) return null;
    String? best;
    var bestDist = 3; // Only suggest within edit distance <= 2
    for (final fn in knownFunctions) {
      final d = _levenshtein(unknown, fn);
      if (d < bestDist) {
        bestDist = d;
        best = fn;
      }
    }
    return best;
  }

  static int _levenshtein(String a, String b) {
    final m = a.length;
    final n = b.length;
    final dp = List<int>.generate(n + 1, (j) => j);
    for (var i = 1; i <= m; i++) {
      var prev = dp[0];
      dp[0] = i;
      for (var j = 1; j <= n; j++) {
        final temp = dp[j];
        final cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
        dp[j] = math.min(math.min(dp[j] + 1, dp[j - 1] + 1), prev + cost);
        prev = temp;
      }
    }
    return dp[n];
  }

  static bool _isDigit(String ch) {
    final c = ch.codeUnitAt(0);
    return c >= 48 && c <= 57;
  }

  static bool _isIdentStart(String ch) {
    final c = ch.codeUnitAt(0);
    return (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || ch == '_';
  }

  static bool _isIdentPart(String ch) => _isIdentStart(ch) || _isDigit(ch);

  static const Map<String, String> _fnDescZh = <String, String>{
    'sin': '正弦函数',
    'cos': '余弦函数',
    'tan': '正切函数',
    'cot': '余切函数',
    'sec': '正割函数',
    'csc': '余割函数',
    'asin': '反正弦',
    'acos': '反余弦',
    'atan': '反正切',
    'atan2': '双参数反正切',
    'sinh': '双曲正弦',
    'cosh': '双曲余弦',
    'tanh': '双曲正切',
    'asinh': '反双曲正弦',
    'acosh': '反双曲余弦',
    'atanh': '反双曲正切',
    'sqrt': '平方根',
    'cbrt': '立方根',
    'root': 'n 次方根 root(x,n)',
    'exp': '自然指数 eˣ',
    'exp2': '2 的幂 2ˣ',
    'ln': '自然对数',
    'log': '常用对数或自定义底 log(x,b)',
    'log10': '以 10 为底对数',
    'log2': '以 2 为底对数',
    'abs': '绝对值',
    'sign': '符号函数',
    'floor': '向下取整',
    'ceil': '向上取整',
    'round': '四舍五入',
    'trunc': '截断小数',
    'min': '最小值 min(a,b)',
    'max': '最大值 max(a,b)',
    'clamp': '区间限幅 clamp(x,lo,hi)',
    'pow': '乘方 pow(a,b)',
    'hypot': '直角斜边 hypot(a,b)',
    'gcd': '最大公约数',
    'lcm': '最小公倍数',
    'ncr': '组合数 C(n,r)',
    'npr': '排列数 P(n,r)',
    'gamma': '伽马函数 Γ(x)',
    'erf': '误差函数 erf(x)',
    'sinc': '辛克函数 sin(x)/x',
    'sigmoid': 'S 型激活函数',
    'step': '阶跃函数',
    'deg': '弧度转角度',
    'rad': '角度转弧度',
  };
}

enum _TokKind { number, ident, lparen, rparen, factorial, other }

class _SimpleToken {
  const _SimpleToken(this.kind, this.text);
  final _TokKind kind;
  final String text;
}

/// High-precision decimal arithmetic powered by [BigInt] for exact financial
/// and elementary decimal calculations (eliminating IEEE-754 drift such as
/// `0.1 + 0.2 = 0.30000000000000004`).
class HighPrecisionDecimal {
  const HighPrecisionDecimal._(this.unscaled, this.scale);

  final BigInt unscaled;
  final int scale;

  static HighPrecisionDecimal? tryParse(String raw) {
    if (raw.length > 2048) return null;
    final s = raw.trim();
    if (s.isEmpty) return null;
    final match = RegExp(r'^([+-]?)(\d+)(?:\.(\d+))?$').firstMatch(s);
    if (match == null) return null;
    final sign = match.group(1) == '-' ? -BigInt.one : BigInt.one;
    final intPart = match.group(2)!;
    final fracPart = match.group(3) ?? '';
    final digits = BigInt.parse('$intPart$fracPart') * sign;
    return HighPrecisionDecimal._(digits, fracPart.length)._normalized();
  }

  HighPrecisionDecimal _normalized() {
    var u = unscaled;
    var sc = scale;
    if (u == BigInt.zero) return HighPrecisionDecimal._(BigInt.zero, 0);
    while (sc > 0 && u % BigInt.from(10) == BigInt.zero) {
      u ~/= BigInt.from(10);
      sc--;
    }
    return HighPrecisionDecimal._(u, sc);
  }

  HighPrecisionDecimal operator +(HighPrecisionDecimal other) {
    final targetScale = math.max(scale, other.scale);
    final a = unscaled * BigInt.from(10).pow(targetScale - scale);
    final b = other.unscaled * BigInt.from(10).pow(targetScale - other.scale);
    return HighPrecisionDecimal._(a + b, targetScale)._normalized();
  }

  HighPrecisionDecimal operator -(HighPrecisionDecimal other) {
    final targetScale = math.max(scale, other.scale);
    final a = unscaled * BigInt.from(10).pow(targetScale - scale);
    final b = other.unscaled * BigInt.from(10).pow(targetScale - other.scale);
    return HighPrecisionDecimal._(a - b, targetScale)._normalized();
  }

  HighPrecisionDecimal operator *(HighPrecisionDecimal other) {
    return HighPrecisionDecimal._(
      unscaled * other.unscaled,
      scale + other.scale,
    )._normalized();
  }

  HighPrecisionDecimal divide(
    HighPrecisionDecimal other, {
    int precision = 30,
  }) {
    if (other.unscaled == BigInt.zero) {
      throw const FormatException('除数不能为零。');
    }
    final shift = precision + other.scale - scale;
    final numerator = shift >= 0
        ? unscaled * BigInt.from(10).pow(shift)
        : unscaled ~/ BigInt.from(10).pow(-shift);
    final q = numerator ~/ other.unscaled;
    return HighPrecisionDecimal._(q, precision)._normalized();
  }

  @override
  String toString() {
    if (scale == 0) return unscaled.toString();
    final neg = unscaled.isNegative;
    final digits = unscaled.abs().toString().padLeft(scale + 1, '0');
    final split = digits.length - scale;
    final result = '${digits.substring(0, split)}.${digits.substring(split)}';
    return neg ? '-$result' : result;
  }

  /// Attempts exact high-precision evaluation for pure decimal arithmetic
  /// expressions (supporting `+`, `-`, `*`, `/` and parentheses). Returns null
  /// if the expression contains functions or variables.
  static String? tryEvaluateExact(String source) {
    if (source.length > PocketEngine.maxLength) return null;
    final normalized = ExpressionIntelligence.normalizeUnicode(source.trim());
    if (normalized.isEmpty ||
        !RegExp(r'^[0-9.\s+\-*/()]+$').hasMatch(normalized)) {
      return null;
    }
    return PocketEngine.evaluate(normalized).exact?.terminating;
  }
}
