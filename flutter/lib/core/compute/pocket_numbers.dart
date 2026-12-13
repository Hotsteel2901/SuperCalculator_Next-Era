part of 'computation.dart';

/// On sampled curves and surfaces, axis products are common in polynomials,
/// norms and distances. Avoid per-point child dispatch and string comparisons.
/// No algebraic simplification or reordering: (x/y)*y must remain invalid at 0.
final class _AxisProduct extends _ExpressionNode {
  const _AxisProduct(this.firstY, this.secondY);
  final bool firstY, secondY;

  @override
  double evaluate(double x, double y) => (firstY ? y : x) * (secondY ? y : x);
}

/// Fold literal subtrees only. Never reassociate, eliminate x/x, or mask
/// invalid intermediates with multiplication by zero. Keep the source tree
/// for exact arithmetic, using one tokenizer, one precedence and one grammar.
_ExpressionNode _prepare(
  _ExpressionNode node, {
  int depth = 0,
  bool degrees = false,
  bool calculator = false,
}) {
  if (depth > 256) throw const FormatException('表达式运算层数过多。');
  _ExpressionNode prepare(_ExpressionNode child) => _prepare(
    child,
    depth: depth + 1,
    degrees: degrees,
    calculator: calculator,
  );
  _ExpressionNode fold(_ExpressionNode op) {
    final value = op.evaluate(0, 0);
    return value.isFinite ? _NumberNode(value) : op;
  }

  if (node is _VariableNode && calculator) {
    throw const _InputFault(NumberProblem.variable);
  }
  if (node is _UnaryNode) {
    final a = prepare(node.operand), op = _UnaryNode(node.operator, a);
    return a is _NumberNode ? fold(op) : op;
  }
  if (node is _FactorialNode) {
    final a = prepare(node.operand), op = _FactorialNode(a);
    return a is _NumberNode ? fold(op) : op;
  }
  if (node is _BinaryNode) {
    final a = prepare(node.left),
        b = prepare(node.right),
        op = _BinaryNode(node.operator, a, b);
    if (a is _VariableNode) {
      if (node.operator == '*' && b is _VariableNode) {
        return _AxisProduct(a.name == 'y', b.name == 'y');
      }
      if (node.operator == '^' && b is _NumberNode && b.value == 2) {
        return _AxisProduct(a.name == 'y', a.name == 'y');
      }
    }
    return a is _NumberNode && b is _NumberNode ? fold(op) : op;
  }
  if (node is _FunctionNode) {
    final args = node.arguments.map(prepare).toList(growable: false);
    final literal = args.every((a) => a is _NumberNode);
    if (degrees &&
        const {'sin', 'cos', 'tan', 'cot', 'sec', 'csc'}.contains(node.name)) {
      final a = args.first;
      // At exact quadrants, do not turn a pole into a huge finite
      // reciprocal or a mathematical zero into a stray 10^-16.
      if (a is _NumberNode && a.value.isFinite && a.value.remainder(90) == 0) {
        final quarter = (a.value.remainder(360) ~/ 90) % 4;
        final sine = const [0.0, 1.0, 0.0, -1.0][quarter];
        final cosine = const [1.0, 0.0, -1.0, 0.0][quarter];
        final value = switch (node.name) {
          'sin' => sine,
          'cos' => cosine,
          'tan' => sine / cosine,
          'cot' => cosine / sine,
          'sec' => 1 / cosine,
          _ => 1 / sine,
        };
        if (value.isFinite) return _NumberNode(value);
        throw const _InputFault(NumberProblem.anglePole);
      }
      args[0] = a is _NumberNode
          ? _NumberNode(a.value.remainder(360) * (math.pi / 180))
          : _FunctionNode('rad', [a]);
    }
    _ExpressionNode op = _FunctionNode(node.name, args);
    if (degrees &&
        const {'asin', 'acos', 'atan', 'acot', 'atan2'}.contains(node.name)) {
      op = _FunctionNode('deg', [op]);
    }
    return literal ? fold(op) : op;
  }
  if (node is _CustomFunctionNode) {
    // Bodies are already optimized in the compiler's per-definition memo.
    return _CustomFunctionNode(node.name, prepare(node.argument), node.body);
  }
  return node;
}

enum NumberProblem {
  empty,
  length,
  syntax,
  incompleteExponent,
  variable,
  divisionByZero,
  domain,
  overflow,
  anglePole,
  memoryEmpty,
  integerRequired,
  limit,
}

class _InputFault implements Exception {
  const _InputFault(this.issue);
  final NumberProblem issue;
}

/// A bounded rational. Only represent identities proved by integer arithmetic;
/// general functions and constants such as π stay approximate.
final class ExactRatio {
  ExactRatio._(this.numerator, this.denominator);
  final BigInt numerator, denominator;
  static final _ten = BigInt.from(10), _five = BigInt.from(5);
  static const _bits = 1536;
  static final _literal = RegExp(r'^(\d*)(?:\.(\d*))?(?:[eE]([+-]?\d+))?$');
  static ExactRatio? _make(BigInt n, BigInt d) {
    if (d == BigInt.zero) return null;
    if (n == BigInt.zero) return ExactRatio._(BigInt.zero, BigInt.one);
    final div = n.gcd(d) * (d.isNegative ? -BigInt.one : BigInt.one);
    n ~/= div;
    d ~/= div;
    return n.bitLength > _bits || d.bitLength > _bits
        ? null
        : ExactRatio._(n, d);
  }

  static ExactRatio? _parse(String? literal) {
    if (literal == null || literal.length > 400) return null;
    final m = _literal.firstMatch(literal);
    if (m == null) return null;
    final fraction = m[2] ?? '';
    final exp = int.tryParse(m[3] ?? '0');
    if (exp == null || exp.abs() > 400) return null;
    final p = fraction.length - exp;
    final n = BigInt.tryParse(m[1]! + fraction);
    if (n == null) return null;
    return _make(
      p < 0 ? n * _ten.pow(-p) : n,
      p > 0 ? _ten.pow(p) : BigInt.one,
    );
  }

  static ExactRatio? _from(_ExpressionNode node) {
    if (node is _NumberNode) return _parse(node.literal);
    if (node is _UnaryNode) {
      final a = _from(node.operand);
      if (a == null) return null;
      return node.operator == '-'
          ? ExactRatio._(-a.numerator, a.denominator)
          : a;
    }
    if (node is _FactorialNode) {
      final a = _from(node.operand);
      if (a == null ||
          a.denominator != BigInt.one ||
          a.numerator.isNegative ||
          a.numerator > BigInt.from(170)) {
        return null;
      }
      var product = BigInt.one;
      for (var i = 2; i <= a.numerator.toInt(); i++) {
        product *= BigInt.from(i);
      }
      return ExactRatio._(product, BigInt.one);
    }
    if (node is _FunctionNode && node.arguments.length == 1) {
      final n = _from(node.arguments.first);
      if (n == null) return null;
      if (node.name == 'abs') {
        return ExactRatio._(n.numerator.abs(), n.denominator);
      }
      if (node.name == 'sqrt' || node.name == 'cbrt') {
        final degree = node.name == 'sqrt' ? 2 : 3;
        BigInt? exactRoot(BigInt v) {
          if (v.isNegative && degree == 2) return null;
          final abs = v.abs();
          var low = BigInt.zero,
              high = BigInt.one << ((abs.bitLength + degree - 1) ~/ degree);
          while (low <= high) {
            final mid = (low + high) >> 1;
            final cmp = mid.pow(degree).compareTo(abs);
            if (cmp == 0) return v.isNegative ? -mid : mid;
            if (cmp < 0) {
              low = mid + BigInt.one;
            } else {
              high = mid - BigInt.one;
            }
          }
          return null;
        }

        final a = exactRoot(n.numerator), b = exactRoot(n.denominator);
        return a == null || b == null ? null : ExactRatio._(a, b);
      }
    }
    if (node is _BinaryNode) {
      final a = _from(node.left);
      if (a == null) return null;
      final b = _from(node.right);
      if (b == null) return null;
      final n = a.numerator,
          d = a.denominator,
          p = b.numerator,
          q = b.denominator;
      switch (node.operator) {
        case '+':
          return _make(n * q + p * d, d * q);
        case '-':
          return _make(n * q - p * d, d * q);
        case '*':
          return _make(n * p, d * q);
        case '/':
          return _make(n * q, d * p);
        case '%':
          if (p == BigInt.zero) return null;
          return _make((n * q) % (p * d), d * q);
        case '^':
          if (q != BigInt.one || p.abs() > BigInt.from(512)) return null;
          final k = p.toInt().abs();
          if (k * math.max(n.bitLength, d.bitLength) > _bits * 2) return null;
          return p.isNegative
              ? _make(d.pow(k), n.pow(k))
              : _make(n.pow(k), d.pow(k));
      }
    }
    return null;
  }

  /// A recurring decimal must never be labelled as a terminating one.
  String? get terminating {
    if (denominator == BigInt.one) return numerator.toString();
    var d = denominator, twos = 0, fives = 0;
    while (d.isEven) {
      d >>= 1;
      twos++;
    }
    while (d % _five == BigInt.zero) {
      d ~/= _five;
      fives++;
    }
    if (d != BigInt.one) return null;
    final scale = math.max(twos, fives);
    final text = (numerator.abs() * (_ten.pow(scale) ~/ denominator))
        .toString()
        .padLeft(scale + 1, '0');
    final i = text.length - scale;
    return '${numerator.isNegative ? '-' : ''}${text.substring(0, i)}.${text.substring(i)}';
  }

  String get fraction =>
      denominator == BigInt.one ? '$numerator' : '$numerator/$denominator';
}

String conciseNumber(
  double value, {
  int precision = 14,
  bool scientific = false,
}) {
  if (!value.isFinite) return '—';
  if (value == 0) return '0';
  final raw = scientific
      ? value.toStringAsExponential(precision.clamp(1, 16) - 1)
      : value.toStringAsPrecision(precision.clamp(1, 16));
  final pieces = raw.split('e');
  var base = pieces.first;
  if (base.contains('.')) {
    base = base
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
  return pieces.length == 1 ? base : '${base}E${int.parse(pieces.last)}';
}

final class NumberAnswer {
  const NumberAnswer._(this.value, this.exact, this.problem, this.offset);
  const NumberAnswer.failure(NumberProblem error, [int? offset])
    : this._(null, null, error, offset);
  final double? value;
  final ExactRatio? exact;
  final NumberProblem? problem;
  final int? offset;
  bool get ok => value != null;
  String get reusable {
    if (!ok) return '';
    final decimal = exact?.terminating;
    if (decimal != null && decimal.length < 512) return decimal;
    final fraction = exact?.fraction;
    if (fraction != null && fraction.length < 512) return '($fraction)';
    return value == 0 ? '0' : value!.toString();
  }

  String display({bool scientific = false, int precision = 14}) {
    if (!ok) return '';
    final decimal = exact?.terminating;
    if (!scientific && decimal != null && decimal.length <= 32) return decimal;
    return conciseNumber(value!, precision: precision, scientific: scientific);
  }
}

abstract final class PocketEngine {
  static const maxLength = 1024;
  static final _cache = <(String, bool), NumberAnswer>{};
  static final _unfinished = RegExp(r'(\d|\.)(?:[Ee][+-](?!\d)|E(?=$))');
  static NumberAnswer evaluate(String source, {bool degrees = false}) {
    if (source.length > maxLength) {
      return const NumberAnswer.failure(NumberProblem.length);
    }
    if (source.trim().isEmpty) {
      return const NumberAnswer.failure(NumberProblem.empty);
    }
    final key = (source, degrees);
    final result = _cache.remove(key) ?? _evaluate(source, degrees);
    if (_cache.length >= 64) _cache.remove(_cache.keys.first);
    _cache[key] = result;
    return result;
  }

  static NumberAnswer _evaluate(String source, bool degrees) {
    try {
      final dangling = _unfinished.firstMatch(source.trimRight());
      // Lowercase e with a number can mean implicit multiplication; uppercase
      // E on the keypad unambiguously starts a scientific-notation exponent.
      if (dangling != null) {
        return NumberAnswer.failure(
          NumberProblem.incompleteExponent,
          dangling.start + 1,
        );
      }
      final mismatch = ExpressionIntelligence.conflictingBracket(source);
      if (mismatch != null) {
        return NumberAnswer.failure(NumberProblem.syntax, mismatch);
      }
      // In the calculator a percent sign binds to the preceding primary.
      // Plotting retains infix remainder, via the same compiler without this flag.
      final _ExpressionNode tree;
      if (source.contains('%') || source.contains('％')) {
        final normalized = ExpressionIntelligence.normalize(source);
        ExpressionEngine._checkLength(normalized);
        tree = _ExpressionCompiler(normalized, postfixPercent: true).parse();
      } else {
        tree = ExpressionEngine.compile(source)._sourceTree;
      }

      final resolved = _prepare(tree, calculator: true, degrees: degrees);
      final result = resolved.evaluate(0, 0);
      if (!result.isFinite) return NumberAnswer.failure(_problem(resolved));
      final exact = ExactRatio._from(tree);
      final decimal = exact?.terminating;
      final corrected = decimal == null ? null : double.tryParse(decimal);
      return NumberAnswer._(
        corrected != null && corrected.isFinite ? corrected : result,
        exact,
        null,
        null,
      );
    } on FormatException catch (e) {
      return NumberAnswer.failure(
        e.message.contains('过长') ||
                e.message.contains('过深') ||
                e.message.contains('层数')
            ? NumberProblem.limit
            : NumberProblem.syntax,
        e.offset,
      );
    } on _InputFault catch (e) {
      return NumberAnswer.failure(e.issue);
    }
  }

  static NumberProblem _problem(_ExpressionNode n) {
    if (n is _BinaryNode) {
      if (!n.left.evaluate(0, 0).isFinite) return _problem(n.left);
      final b = n.right.evaluate(0, 0);
      if (!b.isFinite) return _problem(n.right);
      if ((n.operator == '/' || n.operator == '%') && b == 0) {
        return NumberProblem.divisionByZero;
      }
      if (n.operator == '^' && n.left.evaluate(0, 0) == 0 && b < 0) {
        return NumberProblem.divisionByZero;
      }
    }
    if (n is _FunctionNode) {
      for (final a in n.arguments) {
        if (!a.evaluate(0, 0).isFinite) return _problem(a);
      }
      if (const {'tan', 'cot', 'sec', 'csc'}.contains(n.name)) {
        return NumberProblem.anglePole;
      }
      if (n.name == 'mod' && n.arguments[1].evaluate(0, 0) == 0) {
        return NumberProblem.divisionByZero;
      }
    }
    if (n is _UnaryNode) return _problem(n.operand);
    if (n is _FactorialNode && n.operand.evaluate(0, 0) > 170) {
      return NumberProblem.overflow;
    }
    return n is _NumberNode || n.evaluate(0, 0).isInfinite
        ? NumberProblem.overflow
        : NumberProblem.domain;
  }
}
