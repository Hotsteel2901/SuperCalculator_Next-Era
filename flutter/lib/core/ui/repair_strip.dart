import '../../l10n/math_strings.dart';

import 'package:material_ui/material_ui.dart';

import '../compute/computation.dart';
import '../compute/local_assistant.dart';
import '../../l10n/generated/app_localizations.dart';
import 'dial.dart';
import 'expressive/expressive_widgets.dart';

extension NumberLabels on AppLocalizations {
  String problemName(NumberProblem code) => switch (code) {
    NumberProblem.empty => issueEmpty,
    NumberProblem.length => issueLength,
    NumberProblem.syntax => issueSyntax,
    NumberProblem.incompleteExponent => issueIncompleteExponent,
    NumberProblem.variable => issueVariable,
    NumberProblem.divisionByZero => issueDivisionByZero,
    NumberProblem.domain => issueDomain,
    NumberProblem.overflow => issueOverflow,
    NumberProblem.anglePole => issueAnglePole,
    NumberProblem.memoryEmpty => issueMemoryEmpty,
    NumberProblem.integerRequired => issueIntegerRequired,
    NumberProblem.limit => issueLimit,
  };
  String reasonName(EditReason code) => switch (code) {
    EditReason.symbols => assistFixSymbols,
    EditReason.mismatch => assistFixMismatch,
    EditReason.missingClose => assistFixMissingClose,
    EditReason.extraClose => assistFixExtraClose,
    EditReason.emptySlot => assistFixEmptySlot,
    EditReason.missingComma => assistFixMissingComma,
    EditReason.operators => assistFixOperators,
    EditReason.decimal => assistFixDecimal,
    EditReason.exponent => assistFixExponent,
    EditReason.spelling => assistFixSpelling,
    EditReason.arity => assistFixArity,
    EditReason.implicit => assistFixImplicit,
    EditReason.domain => assistFixDomain,
    EditReason.zero => assistFixZero,
    EditReason.pole => assistFixPole,
    EditReason.limit => assistFixLimit,
    EditReason.syntax => assistFixSyntax,
    EditReason.missingValue => assistFixMissingValue,
    EditReason.ambiguous => assistFixAmbiguous,
    EditReason.assignment => assistFixAssignment,
    EditReason.absolute => assistFixAbsolute,
  };
  String suggestionGroup(SuggestionKind code) => switch (code) {
    SuggestionKind.variable => assistVariable,
    SuggestionKind.function => assistFunction,
    SuggestionKind.constant => assistConstant,
    SuggestionKind.operator => assistOperator,
    SuggestionKind.unit => assistUnit,
    SuggestionKind.recent => assistRecent,
    SuggestionKind.template => assistTemplate,
  };
  String speakKey(String key, {bool science = false}) => switch (key) {
    'AC' => pocketClearAll,
    'CE' => pocketClearEntry,
    '⌫' => pocketBackspace,
    'E' => pocketExponent,
    'MC' => memoryClear,
    'MR' => memoryRecall,
    'MS' => memorySave,
    'M+' => memoryAdd,
    'M-' => memorySubtract,
    '(' => pocketLeft,
    ')' => pocketRight,
    '+' => pocketAdd,
    '-' => pocketSubtract,
    '*' => pocketMultiply,
    '/' => pocketDivide,
    '=' => pocketEquals,
    '±' => pocketSign,
    '.' => pocketDecimal,
    '%' => science ? pocketScientificPercent : pocketPercent,
    '√' => pocketRoot,
    '∛' => pocketCubeRoot,
    '^' => pocketPower,
    'x²' => pocketSquare,
    'x³' => pocketCube,
    '1/x' => pocketReciprocal,
    'x!' => pocketFactorial,
    'Ans' => pocketAnswerKey,
    'ratio' => assistRatio,
    'next' => assistSlot,
    _ => mathTerm(key),
  };
}

String keyLegend(String k) => switch (k) {
  '*' => '×',
  '/' => '÷',
  '-' => '−',
  'M-' => 'M−',
  'pi' => 'π',
  'tau' => 'τ',
  'phi' => 'φ',
  'ratio' => 'a/b',
  'next' => '⇥',
  _ => k,
};

/// A local, range-addressable correction. A proposal is never applied by
/// merely displaying it; the complete replacement is one undo transaction.
class RepairStrip extends StatelessWidget {
  const RepairStrip({
    super.key,
    required this.issue,
    required this.apply,
    required this.original,
  });
  final EditorIssue issue;
  final TextEditingValue original;
  final ValueChanged<TextEditingValue> apply;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context),
        scheme = Theme.of(context).colorScheme;
    final range = l.assistRange(
      issue.start + 1,
      issue.end > issue.start ? issue.end : issue.start + 1,
    );
    final explanation = '$range · ${l.reasonName(issue.reason)} ${issue.detail}'
        .trim();
    final tone = issue.blocking
        ? scheme.errorContainer
        : scheme.secondaryContainer;
    final color = issue.blocking
        ? scheme.onErrorContainer
        : scheme.onSecondaryContainer;

    final selection = original.copyWith(
      selection: TextSelection(
        baseOffset: issue.start,
        extentOffset: issue.end,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          label: explanation,
          hint: l.assistHint,
          excludeSemantics: true,
          onTap: () => apply(selection),
          child: AppCard(
            key: const ValueKey('issue-range'),
            color: tone,
            border: false,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            onTap: () => apply(selection),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 30),
              child: Row(
                children: [
                  DialIcon(Dial.autoFixHigh, color: color, size: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      explanation,
                      style: TextStyle(fontSize: 12, color: color),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (issue.options.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (i, edit) in issue.options.indexed)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6, top: 3),
                    child: WorkbenchChip(
                      key: ValueKey('repair-$i'),
                      tooltip: '${l.assistApply} · Alt+${i + 1}\n${edit.text}',
                      label: Text(
                        '${i + 1}  →  ${_changedWindow(edit)}',
                        style: const TextStyle(fontSize: 14),
                      ),
                      onPressed: () => apply(edit),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  // Keep the changed span visible even for a long expression. The complete
  // proposal remains available in the tooltip and as accessibility content.
  String _changedWindow(TextEditingValue value) {
    final text = value.text;
    if (text.length < 40) return text;
    var first = 0;
    while (first < text.length &&
        first < original.text.length &&
        text[first] == original.text[first]) {
      first++;
    }
    final start = (first - 12).clamp(0, text.length - 32);
    final end = (start + 32).clamp(0, text.length);
    return '${start > 0 ? '…' : ''}${text.substring(start, end)}${end < text.length ? '…' : ''}';
  }
}

class MathKey extends StatelessWidget {
  const MathKey({
    super.key,
    required this.name,
    required this.onPressed,
    this.height = 48,
    this.science = false,
    this.muted = false,
    this.label,
  });
  final String name;
  final VoidCallback? onPressed;
  final double height;
  final bool science, muted;
  final String? label;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context), s = Theme.of(context).colorScheme;
    final op = const {'+', '-', '/', '*', '^'}.contains(name);
    final digit = RegExp(r'^[\d.]$').hasMatch(name);
    final clear = name == 'AC' || name == 'CE';
    final bg = name == '='
        ? s.primary
        : op
        ? s.primaryContainer
        : clear
        ? s.errorContainer
        : digit
        ? s.surfaceContainerLowest
        : muted
        ? s.surfaceContainerLow
        : s.surfaceContainerHigh;
    final fg = onPressed == null
        ? s.outline
        : name == '='
        ? s.onPrimary
        : op
        ? s.onPrimaryContainer
        : clear
        ? s.onErrorContainer
        : digit
        ? s.onSurface
        : s.onSurfaceVariant;
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: label ?? l.speakKey(name, science: science),
      onTap: onPressed,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: AppCard(
          border: false,
          color: bg,
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
          onTap: onPressed,
          child: Center(
            child: name == '⌫'
                ? DialIcon(Dial.backspace, color: fg, size: 22)
                : name == 'next'
                ? DialIcon(Dial.nextSlot, color: fg, size: 20)
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      keyLegend(name),
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: digit || op || name == '=' ? 24 : 16,
                        color: fg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

/// Reuse the panel's UTF-16 edits in the lightweight inline forms. A
/// selection-only action must never resample or record a calculation. Undo
/// is conditional on an unchanged replacement, so later input cannot be lost.
Widget? inlineRepair(
  BuildContext context,
  TextEditingController controller, {
  String mode = 'function',
  double sampleX = 0,
  ValueChanged<String>? onChanged,
}) {
  final v = controller.value;
  if (MathEdit.composing(v)) return const SizedBox.shrink();
  final issue = LocalAssistant.diagnose(v, mode: mode, sampleX: sampleX);
  if (issue == null || !issue.blocking) return null;
  return Padding(
    padding: const EdgeInsets.only(top: 8),
    child: RepairStrip(
      issue: issue,
      original: v,
      apply: (next) {
        if (!context.mounted || controller.value != v) return;
        if (next.text == v.text) {
          controller.selection = next.selection;
          return;
        }
        void install(TextEditingValue edit) {
          onChanged?.call(edit.text);
          controller.value = edit;
        }

        install(next);
        final l = AppLocalizations.of(context);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(l.assistApply),
              action: SnackBarAction(
                label: l.pocketUndo,
                onPressed: () {
                  if (context.mounted &&
                      controller.text == next.text &&
                      !MathEdit.composing(controller.value)) {
                    install(v);
                  }
                },
              ),
            ),
          );
      },
    ),
  );
}
