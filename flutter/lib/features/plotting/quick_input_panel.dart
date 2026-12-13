import '../../l10n/math_strings.dart';
import '../../core/compute/computation.dart';
import '../../core/compute/local_assistant.dart';
import '../../core/ui/repair_strip.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/ui/dial.dart';

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../app/theme/squircle_border.dart';
import '../../core/compute/expression_intelligence.dart';
import '../../core/history/history_repository.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/expressive/motion.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import 'symbol_catalog.dart';

/// Ultra-responsive, always-editable quick input surface for mathematical
/// expressions.
///
/// Key UX & performance principles:
///  * **Always editable**: opening the panel NEVER blocks typing—an embedded
///    live `TextField` stays bound directly to [target] with caret controls
///    (`←` / `→`), selection wrapping, physical/soft keyboard support, and
///    non-modal docked mode on desktop/tablet;
///  * **All-round real-time error correction**: detects unbalanced brackets,
///    full-width Chinese punctuation, typos (Levenshtein), fused calls like
///    `sinx`, `y=` prefixes, and offers one-tap fix chips;
///  * **Context-aware smart completion & exact preview**: suggests next tokens
///    at the caret and previews both numeric value and exact fraction/π form;
///  * **Zero keystroke grid rebuilds**: only the live editor / diagnostics /
///    completion strip listens to [target] via `ValueListenableBuilder`.
class QuickInputPanel extends ConsumerStatefulWidget {
  const QuickInputPanel({
    required this.target,
    required this.onChanged,
    required this.onSubmit,
    this.onClose,
    this.mode = 'function',
    this.sampleX = 0,
    this.embedded = false,
    super.key,
  });

  final TextEditingController target;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmit;
  final VoidCallback? onClose;
  final String mode;
  final double sampleX;

  /// True when docked non-modally inside the page (e.g. desktop split view).
  final bool embedded;

  static Future<void> show({
    required BuildContext context,
    required TextEditingController target,
    required ValueChanged<String> onChanged,
    required VoidCallback onSubmit,
    QuickPanelLayout layout = QuickPanelLayout.automatic,
    String mode = 'function',
    double sampleX = 0,
  }) async {
    final size = MediaQuery.sizeOf(context);
    final resolved = _resolveLayout(layout, size);
    final reduce = MediaQuery.disableAnimationsOf(context);
    var submitted = false;
    Widget panel(BuildContext host) => p.Surface(
      color: Theme.of(host).colorScheme.surfaceContainerLow,
      child: QuickInputPanel(
        target: target,
        onChanged: onChanged,
        onSubmit: () => submitted = true,
        mode: mode,
        sampleX: sampleX,
        // Close the actual overlay, never the shell page underneath a root
        // dialog. The live editor keeps its controller when dismissed.
        onClose: () {
          if (ModalRoute.isCurrentOf(host) == true) Navigator.of(host).pop();
        },
      ),
    );

    switch (resolved) {
      case QuickPanelLayout.bottomSheet:
        await showModalBottomSheet<void>(
          context: context,
          useRootNavigator: true,
          isScrollControlled: true,
          useSafeArea: true,
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
          showDragHandle: true,
          sheetAnimationStyle: reduce
              ? AnimationStyle.noAnimation
              : const AnimationStyle(
                  duration: Duration(milliseconds: 280),
                  reverseDuration: Duration(milliseconds: 200),
                ),
          builder: (sheetContext) {
            final insets = MediaQuery.viewInsetsOf(sheetContext).bottom;
            final availableHeight = math.max(
              320.0,
              math.min(780.0, size.height * 0.90 - insets * 0.45),
            );
            return AnimatedPadding(
              duration: reduce
                  ? Duration.zero
                  : const Duration(milliseconds: 160),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.only(bottom: insets),
              child: SizedBox(
                height: availableHeight,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                  child: panel(sheetContext),
                ),
              ),
            );
          },
        );
      case QuickPanelLayout.dialog:
        await showDialog<void>(
          context: context,
          animationStyle: reduce ? AnimationStyle.noAnimation : null,
          builder: (dialogContext) => Dialog(
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 780,
                maxHeight: math.min(780, size.height * 0.92),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                child: panel(dialogContext),
              ),
            ),
          ),
        );
      case QuickPanelLayout.sidePanel:
      case QuickPanelLayout.automatic:
        await showGeneralDialog<void>(
          context: context,
          barrierDismissible: true,
          barrierLabel: MaterialLocalizations.of(context)
              .modalBarrierDismissLabel,
          barrierColor: Colors.black.withValues(alpha: 0.24),
          transitionDuration: reduce
              ? Duration.zero
              : const Duration(milliseconds: 260),
          pageBuilder: (dialogContext, _, _) => Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Material(
              color: Theme.of(dialogContext).colorScheme.surfaceContainerLow,
              elevation: 8,
              child: SizedBox(
                width: math.min(480, size.width),
                height: size.height,
                child: SafeArea(
                  left: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                    child: panel(dialogContext),
                  ),
                ),
              ),
            ),
          ),
          transitionBuilder: (context, animation, _, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            );
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.08, 0),
                end: Offset.zero,
              ).animate(curved),
              child: FadeTransition(opacity: curved, child: child),
            );
          },
        );
    }
    if (submitted && context.mounted) onSubmit();
  }

  static QuickPanelLayout _resolveLayout(QuickPanelLayout layout, Size size) {
    if (layout != QuickPanelLayout.automatic) {
      if (layout == QuickPanelLayout.sidePanel && size.width < 720) {
        return QuickPanelLayout.bottomSheet;
      }
      return layout;
    }
    if (size.width >= 980) return QuickPanelLayout.sidePanel;
    if (size.width >= 720) return QuickPanelLayout.dialog;
    return QuickPanelLayout.bottomSheet;
  }

  @override
  ConsumerState<QuickInputPanel> createState() => _QuickInputPanelState();
}

enum _PanelView { symbols, numbers, history }

class _QuickInputPanelState extends ConsumerState<QuickInputPanel> {
  final List<TextEditingValue> _undo = <TextEditingValue>[];
  final List<TextEditingValue> _redo = <TextEditingValue>[];
  final TextEditingController _search = TextEditingController();
  final FocusNode _editorFocus = FocusNode(debugLabel: 'quick input editor');
  final FocusNode _searchFocus = FocusNode(debugLabel: 'quick input search');
  final FocusNode _gridFocus = FocusNode(debugLabel: 'quick input grid');
  final Map<String, FocusNode> _keyFocus = <String, FocusNode>{};

  QuickSymbolStore? _store;
  SymbolGroup? _group = SymbolGroup.basic;
  bool _favoritesView = false;
  bool _recentsView = false;
  String _query = '';
  int _columns = 4;
  _PanelView _view = _PanelView.symbols;
  Timer? _repeat;
  String? _focusedId;

  @override
  void initState() {
    super.initState();
    _prior = _snapshot();
    widget.target.addListener(_track);
    if (_desk) _view = _PanelView.numbers;
    _loadStore();
    // Never steal focus from an actively edited external field when embedded;
    // when opened as a sheet/dialog, keep the embedded live editor ready so
    // users can immediately type OR tap symbols seamlessly.
  }

  @override
  void dispose() {
    widget.target.removeListener(_track);
    _repeat?.cancel();
    _search.dispose();
    _editorFocus.dispose();
    _searchFocus.dispose();
    _gridFocus.dispose();
    for (final node in _keyFocus.values) {
      node.dispose();
    }
    _store?.dispose();
    super.dispose();
  }

  Future<void> _loadStore() async {
    final store = await QuickSymbolStore.load();
    if (!mounted) {
      store.dispose();
      return;
    }
    setState(() => _store = store);
  }

  // ---------------------------------------------------------------------------
  // Editing model
  // ---------------------------------------------------------------------------

  TextEditingValue _snapshot() {
    final value = widget.target.value;
    final selection = value.selection;
    if (!selection.isValid || selection.start < 0 || selection.end < 0) {
      return value.copyWith(
        selection: TextSelection.collapsed(offset: value.text.length),
      );
    }
    return value.copyWith(
      selection: TextSelection(
        baseOffset: selection.baseOffset.clamp(0, value.text.length).toInt(),
        extentOffset: selection.extentOffset
            .clamp(0, value.text.length)
            .toInt(),
        affinity: selection.affinity,
        isDirectional: selection.isDirectional,
      ),
    );
  }

  void _pushUndo(TextEditingValue value) {
    if (value.text.length > 2048) return;
    _undo.add(value);
    if (_undo.length > 80) _undo.removeAt(0);
    _redo.clear();
  }

  late TextEditingValue _prior;
  bool _internal = false;
  bool get _desk => widget.mode.startsWith('calculator');
  bool get _degrees => widget.mode == 'calculator-deg';
  int get _limit => _desk ? PocketEngine.maxLength : 2048;
  bool get _composing => MathEdit.composing(widget.target.value);
  EditorIssue? _issue(TextEditingValue v) => LocalAssistant.diagnose(
    v,
    mode: widget.mode,
    degrees: _degrees,
    sampleX: widget.sampleX,
  );

  @override
  void didUpdateWidget(covariant QuickInputPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.target != oldWidget.target) {
      oldWidget.target.removeListener(_track);
      _prior = _snapshot();
      _undo.clear();
      _redo.clear();
      widget.target.addListener(_track);
    }
  }

  void _track() {
    if (_composing || _internal) return;
    final now = _snapshot();
    if (_prior.text != now.text) _pushUndo(_prior);
    _prior = now;
  }

  void _setValue(TextEditingValue value) {
    if (_composing) return;
    _internal = true;
    try {
      widget.target.value = value;
      _prior = _snapshot();
      widget.onChanged(value.text);
    } finally {
      _internal = false;
    }
  }

  void _adopt(TextEditingValue value) {
    if (_composing) return;
    final old = _snapshot();
    if (value == old) return;
    if (value.text.length > _limit && value.text.length >= old.text.length) {
      _warn(AppLocalizations.of(context).issueLength);
      return;
    }
    if (old.text != value.text) _pushUndo(old);
    _setValue(value);
    if (_haptics) HapticFeedback.selectionClick();
  }

  void _warn(String text) {
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 2)),
    );
  }

  Future<void> _paste() async {
    if (_composing) return;
    final l = AppLocalizations.of(context), old = _snapshot();
    try {
      final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
      if (!mounted || old != _snapshot() || _composing) return;
      if (text == null || text.trim().isEmpty) {
        _warn(l.pocketEmptyClipboard);
        return;
      }
      if (text.length > _limit) {
        _warn(l.issueLength);
        return;
      }
      final plain = ExpressionIntelligence.normalizePaste(text.trim());
      if (old.text.length -
              old.selection.end +
              old.selection.start +
              plain.length >
          _limit) {
        _warn(l.issueLength);
        return;
      }
      _adopt(MathEdit.splice(old, plain));
    } on Object {
      _warn(l.pocketEmptyClipboard);
    }
  }

  void _type(String k) {
    if (_composing) return;
    final old = _snapshot();
    final result = MathEdit.key(old, k);
    if (result == old && old.text.length >= _limit && k != '⌫') {
      _warn(AppLocalizations.of(context).issueLength);
      return;
    }
    _adopt(result);
  }

  void _offer(EditOffer offer) {
    _adopt(offer.edit);
    final fn = offer.function;
    if (fn != null) {
      for (final item in SymbolCatalog.all) {
        if (item.insertion.startsWith('$fn(')) {
          _store?.recordUsage(item.id);
          break;
        }
      }
    }
  }

  bool get _haptics => ref.read(appSettingsProvider).haptics;

  void _moveCaret(int delta) {
    if (_composing) return;
    final value = _snapshot();
    final next = (value.selection.baseOffset + delta)
        .clamp(0, value.text.length)
        .toInt();
    widget.target.value = value.copyWith(
      selection: TextSelection.collapsed(offset: next),
    );
    if (_haptics) HapticFeedback.selectionClick();
  }

  void _insert(MathSymbol symbol) {
    if (_composing) return;
    final value = _snapshot();
    final selection = value.selection;
    final selectedText = selection.textInside(value.text);
    if (symbol.insertion == '(' ||
        symbol.insertion == ')' ||
        symbol.insertion == ',') {
      _type(symbol.insertion);
      _store?.recordUsage(symbol.id);
      return;
    }
    final name = symbol.insertion.split('(').first;
    if (ExpressionIntelligence.knownFunctions.contains(name) &&
        symbol.insertion.contains('(') &&
        RegExp(r'^\w+\(,*\)$').hasMatch(symbol.insertion)) {
      final slots = symbol.insertion.split(',').length;
      _adopt(LocalAssistant.call(value, name, slots: slots));
      _store?.recordUsage(symbol.id);
      return;
    }

    String replacement;
    int caret;
    if (symbol.wrapsSelection && selectedText.isNotEmpty) {
      final prefix = symbol.caretBack == 0
          ? symbol.insertion
          : symbol.insertion.substring(
              0,
              symbol.insertion.length - symbol.caretBack,
            );
      final suffix = symbol.caretBack == 0
          ? ''
          : symbol.insertion.substring(
              symbol.insertion.length - symbol.caretBack,
            );
      replacement = '$prefix$selectedText$suffix';
      caret = selection.start + replacement.length;
    } else if (symbol.insertion == '(' ||
        symbol.insertion == '[' ||
        symbol.insertion == '{') {
      const closers = <String, String>{'(': ')', '[': ']', '{': '}'};
      final next = selection.end < value.text.length
          ? value.text[selection.end]
          : '';
      replacement = next == closers[symbol.insertion]
          ? symbol.insertion
          : '${symbol.insertion}${closers[symbol.insertion]}';
      caret = selection.start + 1;
    } else {
      replacement = symbol.insertion;
      caret = selection.start + replacement.length - symbol.caretBack;
    }

    final text = value.text.replaceRange(
      selection.start,
      selection.end,
      replacement,
    );
    _adopt(
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(
          offset: caret.clamp(0, text.length).toInt(),
        ),
      ),
    );
    _store?.recordUsage(symbol.id);
  }

  void _backspace() => _type('⌫');
  void _startRepeatBackspace() {
    _backspace();
    _repeat?.cancel();
    _repeat = Timer.periodic(const Duration(milliseconds: 70), (_) {
      if (!mounted) return;
      _backspace();
    });
  }

  void _stopRepeat() {
    _repeat?.cancel();
    _repeat = null;
  }

  void _clear() {
    if (_composing) return;
    if (widget.target.text.isEmpty) return;
    _pushUndo(_snapshot());
    _setValue(
      const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      ),
    );
  }

  void _undoStep() {
    if (_composing) return;
    if (_undo.isEmpty || _composing) return;
    _redo.add(_snapshot());
    _setValue(_undo.removeLast());
  }

  void _redoStep() {
    if (_composing) return;
    if (_redo.isEmpty || _composing) return;
    _undo.add(_snapshot());
    _setValue(_redo.removeLast());
  }

  void _close() {
    if (widget.onClose != null) {
      widget.onClose!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _submit() {
    if (_composing) return;
    final text = widget.target.text.trim();
    if (text.isEmpty || (_issue(_snapshot())?.blocking ?? false)) return;
    if (!widget.embedded) {
      _close();
    }
    widget.onSubmit();
  }

  void _replaceWith(String expression) {
    if (_composing) return;
    _pushUndo(_snapshot());
    _setValue(
      TextEditingValue(
        text: expression,
        selection: TextSelection.collapsed(offset: expression.length),
      ),
    );
    setState(() => _view = _PanelView.symbols);
  }

  // ---------------------------------------------------------------------------
  // Keyboard navigation (active only when neither search nor editor has focus)
  // ---------------------------------------------------------------------------

  List<MathSymbol> _activeSymbols() {
    if (_query.isNotEmpty) return SymbolCatalog.search(_query);
    if (_favoritesView) return _store?.favoriteSymbols ?? const <MathSymbol>[];
    if (_recentsView) return _store?.recentSymbols ?? const <MathSymbol>[];
    return SymbolCatalog.byGroup(_group ?? SymbolGroup.basic);
  }

  FocusNode _nodeFor(MathSymbol symbol) => _keyFocus.putIfAbsent(
    symbol.id,
    () => FocusNode(debugLabel: 'quick key ${symbol.id}'),
  );

  void _dismissInline() => setState(() {
    if (_query.isNotEmpty) {
      _query = '';
      _search.clear();
    } else {
      _view = _PanelView.symbols;
    }
  });

  void _escape() {
    if (_query.isNotEmpty || _view == _PanelView.history) {
      _dismissInline();
    } else {
      _close();
    }
  }

  KeyEventResult _handleKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent ||
        _composing ||
        MathEdit.composing(_search.value)) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey, h = HardwareKeyboard.instance;
    if (key == LogicalKeyboardKey.escape) {
      _escape();
      return KeyEventResult.handled;
    }
    if (_searchFocus.hasFocus) return KeyEventResult.ignored;
    if (h.isControlPressed || h.isMetaPressed) {
      if (key == LogicalKeyboardKey.keyZ && !h.isShiftPressed) {
        _undoStep();
      } else if (key == LogicalKeyboardKey.keyY ||
          key == LogicalKeyboardKey.keyZ && h.isShiftPressed) {
        _redoStep();
      } else if (key == LogicalKeyboardKey.keyV) {
        _paste();
      } else if (key == LogicalKeyboardKey.keyF) {
        _changeView(_PanelView.symbols);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _searchFocus.requestFocus();
        });
      } else {
        return KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if (h.isAltPressed) {
      final n = int.tryParse(key.keyLabel);
      if (n == null || n < 1 || n > 3) return KeyEventResult.ignored;
      final v = _snapshot(), issue = _issue(v);
      if (issue != null && issue.options.length >= n) {
        _adopt(issue.options[n - 1]);
      } else if (issue == null) {
        final options = _offers(v);
        if (n > options.length) return KeyEventResult.ignored;
        _offer(options[n - 1]);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.tab && !h.isShiftPressed) {
      final entry = _snapshot();
      if (entry.selection.end < entry.text.length &&
          RegExp(r'[,)]').hasMatch(entry.text.substring(entry.selection.end))) {
        _type('next');
        return KeyEventResult.handled;
      }
    }
    if (_editorFocus.hasFocus) return KeyEventResult.ignored;
    if (key == LogicalKeyboardKey.backspace) {
      _backspace();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.delete) {
      _clear();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.f9) {
      _type('±');
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.equal && !h.isShiftPressed) {
      if (_view == _PanelView.symbols &&
          _focusedId != null &&
          _keyFocus[_focusedId]?.hasFocus == true) {
        final item = _activeSymbols()
            .where((v) => v.id == _focusedId)
            .firstOrNull;
        if (item != null) _insert(item);
      } else {
        _submit();
      }
      return KeyEventResult.handled;
    }
    final value = event.character ?? key.keyLabel;
    if (RegExp(r'^[0-9a-zA-Z()+\-\*/^.!%,]$').hasMatch(value)) {
      _type(value);
      return KeyEventResult.handled;
    }
    if (_view == _PanelView.numbers) {
      if (key == LogicalKeyboardKey.arrowLeft ||
          key == LogicalKeyboardKey.arrowRight) {
        _moveCaret(key == LogicalKeyboardKey.arrowLeft ? -1 : 1);
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    final symbols = _activeSymbols();
    if (symbols.isEmpty && key != LogicalKeyboardKey.escape) {
      return KeyEventResult.ignored;
    }
    final current = _focusedId == null
        ? -1
        : symbols.indexWhere((symbol) => symbol.id == _focusedId);
    final index = current < 0 ? 0 : current;

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.arrowDown) {
      final next = switch (key) {
        LogicalKeyboardKey.arrowLeft => math.max(0, index - 1),
        LogicalKeyboardKey.arrowRight => math.min(
          symbols.length - 1,
          index + 1,
        ),
        LogicalKeyboardKey.arrowUp => math.max(0, index - _columns),
        _ => math.min(symbols.length - 1, index + _columns),
      };
      _focusSymbol(symbols[next]);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      _insert(symbols[current < 0 ? 0 : current]);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      _escape();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _focusSymbol(MathSymbol symbol) {
    setState(() => _focusedId = symbol.id);
    _nodeFor(symbol).requestFocus();
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final history = ref.watch(calculationHistoryProvider);
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(context),
        const SizedBox(height: 6),
        _buildLiveEditorAndDiagnostics(context),
        const SizedBox(height: 6),
        if (_view == _PanelView.history)
          Expanded(child: _buildHistory(context, history))
        else if (_view == _PanelView.numbers)
          Expanded(child: _numberGrid(context))
        else ...[
          _buildSearch(context),
          const SizedBox(height: 5),
          _buildTabs(context),
          if (_query.isEmpty && !_favoritesView && !_recentsView)
            _buildSuggested(context),
          const SizedBox(height: 5),
          Expanded(child: _buildGrid(context)),
        ],
        const SizedBox(height: 4),
        ValueListenableBuilder(
          valueListenable: widget.target,
          builder: (context, _, child) => _buildActions(context),
        ),
      ],
    );
    return InlineBack(
      active: _query.isNotEmpty || _view == _PanelView.history,
      dismiss: _dismissInline,
      builder: (context, progress) => Focus(
        autofocus: !widget.embedded,
        focusNode: _gridFocus,
        onKeyEvent: _handleKey,
        child: LayoutBuilder(
          builder: (context, limits) {
            // A landscape phone should not force the user to scroll
            // past the editor before they can type a single digit.
            final split =
                _view == _PanelView.numbers &&
                limits.maxWidth >= 570 &&
                limits.maxHeight >= 185 &&
                limits.maxHeight < 500;
            final minHeight =
                (_view == _PanelView.numbers ? 480 : 516) *
                MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0);
            return Opacity(
              opacity: 1 - progress * .65,
              child: Transform.translate(
                offset: Offset(28 * progress, 0),
                child: split
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _buildHeader(context),
                                const SizedBox(height: 5),
                                Expanded(
                                  child: SingleChildScrollView(
                                    child: _buildLiveEditorAndDiagnostics(
                                      context,
                                    ),
                                  ),
                                ),
                                ValueListenableBuilder(
                                  valueListenable: widget.target,
                                  builder: (context, _, child) =>
                                      _buildActions(context),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: _numberGrid(context)),
                        ],
                      )
                    : limits.maxHeight < minHeight
                    ? SingleChildScrollView(
                        child: SizedBox(height: minHeight, child: content),
                      )
                    : content,
              ),
            );
          },
        ),
      ),
    );
  }

  void _changeView(_PanelView view) {
    if (_composing || MathEdit.composing(_search.value)) return;
    if (view == _PanelView.numbers) {
      _search.clear();
      _query = '';
    }
    setState(() => _view = view);
    _gridFocus.requestFocus();
  }

  Widget _buildHeader(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final entry in [
                  (_PanelView.numbers, l.assistNumeric),
                  (_PanelView.symbols, l.assistSymbols),
                ])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 6),
                    child: Semantics(
                      selected: entry.$1 == _view,
                      child: WorkbenchChip(
                        key: ValueKey('assist-${entry.$1.name}'),
                        onPressed: () => _changeView(entry.$1),
                        backgroundColor: _view == entry.$1
                            ? s.primaryContainer
                            : s.surfaceContainerHigh,
                        label: Text(
                          entry.$2,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: entry.$1 == _view
                                ? s.onPrimaryContainer
                                : s.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        p.IconButton(
          key: const ValueKey('assist-history'),
          tooltip: AppLocalizations.of(context).uiRecentExpressions,
          onPressed: () => _changeView(
            _view == _PanelView.history
                ? _PanelView.symbols
                : _PanelView.history,
          ),
          icon: DialIcon(
            _view == _PanelView.history ? Dial.keyboard : Dial.history,
          ),
        ),
        p.IconButton(
          tooltip: l.assistClose,
          icon: const DialIcon(Dial.close),
          onPressed: _close,
        ),
      ],
    );
  }

  Widget _numberGrid(BuildContext context) {
    const keys = [
      '7',
      '8',
      '9',
      '/',
      '(',
      '4',
      '5',
      '6',
      '*',
      ')',
      '1',
      '2',
      '3',
      '-',
      ',',
      '0',
      '.',
      '±',
      '+',
      'E',
      'ratio',
      '^',
      '%',
      'pi',
      'next',
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final count = box.maxWidth < 258 ? 4 : 5;
        final rows = (keys.length / count).ceil();
        final min =
            ref.watch(appSettingsProvider.select((s) => s.largeTouchTargets))
            ? 56.0
            : 48.0;
        final height = ((box.maxHeight - rows * 5) / rows).clamp(min, 68.0);
        return GridView.builder(
          key: const ValueKey('assist-keypad'),
          primary: false,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            mainAxisExtent: height,
            mainAxisSpacing: 5,
            crossAxisSpacing: 5,
          ),
          itemCount: keys.length,
          itemBuilder: (context, index) {
            final k = keys[index];
            return MathKey(
              key: ValueKey('quick:$k'),
              name: k,
              height: height,
              science: _desk,
              onPressed: () => _type(k),
            );
          },
        );
      },
    );
  }

  List<EditOffer> _offers(TextEditingValue v) => LocalAssistant.suggest(
    v,
    mode: widget.mode,
    recent: [
      for (final item in _store?.recentSymbols ?? <MathSymbol>[])
        item.insertion.split('(').first,
    ],
  );
  String _preview(TextEditingValue v, EditorIssue? issue, AppLocalizations l) {
    if (MathEdit.composing(v)) return l.assistIme;
    if (v.text.isEmpty) return l.assistReady;
    if (issue?.blocking == true) return l.reasonName(issue!.reason);
    if (_desk) {
      final n = PocketEngine.evaluate(v.text, degrees: _degrees);
      if (!n.ok) return l.problemName(n.problem!);
      final frac = n.exact?.fraction;
      return '= ${n.display()}${frac != null && frac.contains('/') ? ' · $frac' : ''}  ${_degrees ? 'DEG' : 'RAD'}';
    }
    final result = ExpressionIntelligence.analyze(
      v.text,
      mode: widget.mode,
      sampleX: widget.sampleX,
    );
    final n = result.previewValue;
    final exact = result.exactSymbolicPreview;
    if (n == null || !n.isFinite) {
      return issue == null ? l.issueSyntax : l.reasonName(issue.reason);
    }
    return '= ${formatNumber(n, precision: 9)}${exact == null ? '' : '  ·  $exact'}';
  }

  Widget _buildLiveEditorAndDiagnostics(BuildContext context) {
    final scheme = Theme.of(context).colorScheme,
        l = AppLocalizations.of(context);
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: widget.target,
      builder: (context, value, _) {
        final v = MathEdit.safe(value), issue = _issue(v), offers = _offers(v);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WorkbenchField(
              key: const ValueKey('assistant-editor'),
              controller: widget.target,
              focusNode: _editorFocus,
              onChanged: widget.onChanged,
              onSubmitted: (_) => _submit(),
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              autocorrect: false,
              enableSuggestions: false,
              smartDashesType: SmartDashesType.disabled,
              smartQuotesType: SmartQuotesType.disabled,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                hintText: l.assistEditor,
                isDense: true,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _preview(v, issue, l),
                    key: const ValueKey('quick-preview'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: issue?.blocking == true
                          ? scheme.error
                          : scheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _TinyCaretButton(
                  icon: Dial.chevronLeft,
                  tooltip: l.assistMoveLeft,
                  onTap: () => _moveCaret(-1),
                ),
                _TinyCaretButton(
                  icon: Dial.chevronRight,
                  tooltip: l.assistMoveRight,
                  onTap: () => _moveCaret(1),
                ),
                _TinyCaretButton(
                  icon: Dial.nextSlot,
                  tooltip: l.assistSlot,
                  onTap: () => _type('next'),
                ),
                _TinyCaretButton(
                  icon: Dial.paste,
                  tooltip: l.assistPaste,
                  onTap: _paste,
                ),
              ],
            ),
            if (issue != null &&
                issue.reason != EditReason.emptySlot &&
                issue.reason != EditReason.missingValue)
              RepairStrip(issue: issue, original: v, apply: _adopt),
            if (offers.isNotEmpty &&
                (issue == null ||
                    !issue.blocking ||
                    issue.options.isEmpty ||
                    issue.reason == EditReason.missingValue ||
                    issue.reason == EditReason.emptySlot))
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final (i, offer) in offers.indexed)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 6),
                        child: WorkbenchChip(
                          key: ValueKey('offer-$i'),
                          tooltip:
                              '${l.suggestionGroup(offer.kind)} · ${offer.edit.text}',
                          label: Text(
                            '${i == 0 || offers[i - 1].kind != offer.kind ? '${l.suggestionGroup(offer.kind)}  ' : ''}${keyLegend(offer.label)}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          onPressed: () => _offer(offer),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSearch(BuildContext context) {
    return SizedBox(
      height: math.max(48.0, MediaQuery.textScalerOf(context).scale(28) + 20),
      child: WorkbenchField(
        controller: _search,
        focusNode: _searchFocus,
        textInputAction: TextInputAction.search,
        onChanged: (value) => setState(() {
          _query = value.trim();
          _favoritesView = false;
          _recentsView = false;
        }),
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)
              .uiSearch90SymbolsTemplatesCtrlF,
          prefixIcon: const DialIcon(Dial.search, size: 20),
          suffixIcon: _query.isEmpty
              ? null
              : p.IconButton(
                  onPressed: () {
                    _search.clear();
                    setState(() => _query = '');
                  },
                  icon: const DialIcon(Dial.close, size: 18),
                ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 4,
          ),
          isDense: true,
        ),
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    final favorites = _store?.favoriteSymbols ?? const <MathSymbol>[];
    final recents = _store?.recentSymbols ?? const <MathSymbol>[];

    Widget chip({
      required String label,
      required DialSymbol icon,
      required bool selected,
      required VoidCallback onTap,
      int? count,
    }) {
      return PressableScale(
        onTap: onTap,
        pressedScale: 0.96,
        child: AnimatedContainer(
          duration: tokens.scaled(const Duration(milliseconds: 200)),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: ShapeDecoration(
            color: selected ? scheme.secondaryContainer : Colors.transparent,
            shape: StadiumBorder(
              side: BorderSide(
                color: selected
                    ? Colors.transparent
                    : scheme.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              DialIcon(
                icon,
                size: 15,
                color: selected
                    ? scheme.onSecondaryContainer
                    : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: selected
                      ? scheme.onSecondaryContainer
                      : scheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              if (count != null && count > 0) ...<Widget>[
                const SizedBox(width: 4),
                Text(
                  '$count',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: selected
                        ? scheme.onSecondaryContainer.withValues(alpha: 0.7)
                        : scheme.onSurfaceVariant,
                    fontSize: 10,
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: <Widget>[
          chip(
            label: AppLocalizations.of(context).uiPinned,
            icon: Dial.star,
            selected: _favoritesView,
            count: favorites.length,
            onTap: () => setState(() {
              _favoritesView = true;
              _recentsView = false;
              _query = '';
              _search.clear();
            }),
          ),
          const SizedBox(width: 6),
          chip(
            label: AppLocalizations.of(context).uiRecent,
            icon: Dial.history,
            selected: _recentsView,
            count: recents.length,
            onTap: () => setState(() {
              _recentsView = true;
              _favoritesView = false;
              _query = '';
              _search.clear();
            }),
          ),
          const SizedBox(width: 6),
          for (final group in SymbolGroup.values) ...<Widget>[
            chip(
              label: AppLocalizations.of(context).symbolTitle(group.labelEn),
              icon: group.icon,
              selected:
                  !_favoritesView &&
                  !_recentsView &&
                  _query.isEmpty &&
                  _group == group,
              onTap: () => setState(() {
                _group = group;
                _favoritesView = false;
                _recentsView = false;
                _query = '';
                _search.clear();
              }),
            ),
            const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }

  Widget _buildSuggested(BuildContext context) {
    final suggested = _store?.suggested ?? const <MathSymbol>[];
    if (suggested.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: <Widget>[
          DialIcon(Dial.autoAwesome, size: 15, color: scheme.tertiary),
          const SizedBox(width: 6),
          Text(
            AppLocalizations.of(context).uiFrequent,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 28,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: suggested.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final symbol = suggested[index];
                  return PressableScale(
                    onTap: () => _insert(symbol),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: ShapeDecoration(
                        color: scheme.tertiaryContainer.withValues(alpha: 0.65),
                        shape: const StadiumBorder(),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        symbol.label,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              fontFamily: 'monospace',
                              color: scheme.onTertiaryContainer,
                            ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    final symbols = _activeSymbols();
    final scheme = Theme.of(context).colorScheme;

    if (symbols.isEmpty) {
      final message = _query.isNotEmpty
          ? AppLocalizations.of(context).uiNoSymbolMatchesThatSearch
          : _favoritesView
          ? AppLocalizations.of(context).uiLongPressAKeyToPinIt
          : AppLocalizations.of(context).uiKeysYouUseWillAppearHere;
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            DialIcon(
              _query.isNotEmpty ? Dial.searchOff : Dial.starBorder,
              size: 40,
              color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }

    final palette = <Color>[
      scheme.primary,
      scheme.tertiary,
      scheme.secondary,
      scheme.error,
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTemplates =
            _group == SymbolGroup.templates &&
            _query.isEmpty &&
            !_favoritesView &&
            !_recentsView;
        final minExtent = isTemplates ? 120.0 : 72.0;
        final columns = math.max(
          isTemplates ? 2 : 3,
          (constraints.maxWidth / minExtent).floor(),
        );
        _columns = columns;
        return GridView.builder(
          padding: const EdgeInsets.only(bottom: 4),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: isTemplates ? 54 : 48,
            crossAxisSpacing: 7,
            mainAxisSpacing: 7,
          ),
          itemCount: symbols.length,
          itemBuilder: (context, index) {
            final symbol = symbols[index];
            final accent = palette[symbol.group.index % palette.length];
            return RepaintBoundary(
              child: _SymbolKey(
                symbol: symbol,
                accent: accent,
                pinned: _store?.favorites.contains(symbol.id) ?? false,
                focusNode: _nodeFor(symbol),
                autofocus: false,
                onTap: () => _insert(symbol),
                onLongPress: () {
                  setState(() => _store?.toggleFavorite(symbol.id));
                  HapticFeedback.mediumImpact();
                },
                onFocus: () => _focusedId = symbol.id,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildHistory(BuildContext context, List<HistoryEntry> history) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    if (history.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            DialIcon(
              Dial.historyToggleOff,
              size: 40,
              color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 10),
            Text(
              AppLocalizations.of(context).uiExpressionsYouPlotWillAppearHere,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: history.length,
      separatorBuilder: (_, _) => const SizedBox(height: 6),
      itemBuilder: (context, index) {
        final entry = history[index];
        return AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          color: scheme.surfaceContainer,
          onTap: () => _replaceWith(_expressionFromHistory(entry.expression)),
          child: Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(7),
                decoration: ShapeDecoration(
                  color: scheme.primary.withValues(alpha: 0.1),
                  shape: tokens.keyShape(),
                ),
                child: DialIcon(Dial.addChart, size: 16, color: scheme.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      _expressionFromHistory(entry.expression),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(fontFamily: 'monospace'),
                    ),
                    Text(
                      AppLocalizations.of(context).mathOutput(entry.result),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelSmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const DialIcon(Dial.northWest, size: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActions(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final narrow = constraints.maxWidth < 325;
        return _buildActionRow(context, tokens, scheme, narrow: narrow);
      },
    );
  }

  Widget _buildActionRow(
    BuildContext context,
    SuperCalcDesignTokens tokens,
    ColorScheme scheme, {
    required bool narrow,
  }) {
    return Row(
      children: <Widget>[
        _ActionIcon(
          icon: Dial.undo,
          tooltip: AppLocalizations.of(context).pocketUndo,
          onPressed: _undo.isEmpty ? null : _undoStep,
        ),
        _ActionIcon(
          icon: Dial.redo,
          tooltip: AppLocalizations.of(context).pocketRedo,
          onPressed: _redo.isEmpty ? null : _redoStep,
        ),
        _ActionIcon(
          icon: Dial.backspace,
          tooltip: AppLocalizations.of(context).uiBackspaceHoldToRepeat,
          onPressed: _backspace,
          onLongPress: _startRepeatBackspace,
          onLongPressEnd: _stopRepeat,
        ),
        _ActionIcon(
          icon: Dial.deleteSweep,
          tooltip: AppLocalizations.of(context).clear,
          onPressed: _clear,
        ),

        const SizedBox(width: 4),
        Expanded(
          child: ValueListenableBuilder<TextEditingValue>(
            valueListenable: widget.target,
            builder: (context, value, _) {
              final allow =
                  value.text.trim().isNotEmpty &&
                  !MathEdit.composing(value) &&
                  !(_issue(value)?.blocking ?? false);
              final title = _desk
                  ? AppLocalizations.of(context).pocketEquals
                  : narrow
                  ? AppLocalizations.of(context).uiPlot
                  : AppLocalizations.of(context).uiInsertPlot;
              if (narrow) {
                return Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: DialAction(
                    key: const ValueKey('assist-submit'),
                    icon: _desk ? Dial.calculate : Dial.playArrow,
                    tooltip: title,
                    onPressed: allow ? _submit : null,
                  ),
                );
              }
              return p.FilledButton.icon(
                key: const ValueKey('assist-submit'),
                onPressed: allow ? _submit : null,
                icon: DialIcon(
                  _desk ? Dial.calculate : Dial.playArrow,
                  color: allow ? scheme.onPrimary : scheme.outline,
                ),
                label: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                style: p.ButtonStyle.from(
                  minimumSize: Size(0, tokens.controlMinHeight),
                  backgroundColor: scheme.primary,
                  foregroundColor: scheme.onPrimary,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _expressionFromHistory(String value) {
    final separator = value.indexOf(': ');
    return separator < 0 ? value : value.substring(separator + 2);
  }
}

class _TinyCaretButton extends StatelessWidget {
  const _TinyCaretButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final DialSymbol icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 44,
      child: p.IconButton(
        onPressed: onTap,
        tooltip: tooltip,
        icon: DialIcon(icon, size: 20),
      ),
    );
  }
}

/// One key in the symbol grid.
class _SymbolKey extends StatelessWidget {
  const _SymbolKey({
    required this.symbol,
    required this.accent,
    required this.pinned,
    required this.focusNode,
    required this.autofocus,
    required this.onTap,
    required this.onLongPress,
    required this.onFocus,
  });

  final MathSymbol symbol;
  final Color accent;
  final bool pinned;
  final FocusNode focusNode;
  final bool autofocus;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onFocus;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    return Semantics(
      button: true,
      label:
          '${symbol.label} — ${AppLocalizations.of(context).symbolTitle(symbol.descriptionEn)}',
      child: AppTooltip(
        message:
            '${AppLocalizations.of(context).symbolTitle(symbol.descriptionEn)}\n'
            '${AppLocalizations.of(context).uiLongPressToPin}',
        child: PressableScale(
          focusNode: focusNode,
          autofocus: autofocus,
          onFocusChange: (focused) {
            if (focused) onFocus();
          },
          onTap: onTap,
          onLongPress: onLongPress,
          pressedScale: 0.9,
          haptics: true,
          child: AnimatedContainer(
            duration: tokens.scaled(const Duration(milliseconds: 180)),
            curve: Curves.easeOutCubic,
            decoration: ShapeDecoration(
              color: accent.withValues(alpha: 0.09),
              shape: SquircleBorder(
                radius: tokens.cornerSmall,
                side: BorderSide(
                  color: accent.withValues(alpha: pinned ? 0.75 : 0.22),
                  width: pinned ? 1.6 : 1,
                ),
              ),
            ),
            child: Stack(
              children: <Widget>[
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      symbol.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w700,
                        color: scheme.onSurface,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                ),
                if (pinned)
                  Positioned(
                    top: 3,
                    right: 3,
                    child: DialIcon(Dial.star, size: 10, color: accent),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.onLongPress,
    this.onLongPressEnd,
  });

  final DialSymbol icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final VoidCallback? onLongPressEnd;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final narrow = MediaQuery.sizeOf(context).width < 430;
    return Padding(
      padding: EdgeInsets.only(right: narrow ? 2 : 4),
      child: AppTooltip(
        message: tooltip,
        child: GestureDetector(
          onLongPress: onLongPress,
          onLongPressEnd: (_) => onLongPressEnd?.call(),
          child: p.IconButton.filled(
            onPressed: onPressed,
            icon: DialIcon(
              icon,
              size: 20,
              color: onPressed == null
                  ? scheme.outline
                  : scheme.onSurfaceVariant,
            ),
            style: p.ButtonStyle.from(
              visualDensity: narrow
                  ? const p.VisualDensity(horizontal: -1, vertical: -1)
                  : null,
              backgroundColor: scheme.surfaceContainerHigh,
              foregroundColor: scheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
