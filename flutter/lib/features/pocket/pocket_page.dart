import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;
import 'package:share_plus/share_plus.dart';

import '../../core/compute/computation.dart';
import '../../core/compute/local_assistant.dart';
import '../../core/history/history_repository.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/dial.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/flight.dart';
import '../../core/ui/repair_strip.dart';
import '../../l10n/generated/app_localizations.dart';
import '../plotting/quick_input_panel.dart';
import 'pocket_session.dart';
import 'pocket_tools.dart';

enum _Layer { none, tape, tools }

class PocketPage extends ConsumerStatefulWidget {
  const PocketPage({super.key});
  @override
  ConsumerState<PocketPage> createState() => _PocketPageState();
}

class _PocketPageState extends ConsumerState<PocketPage> {
  _Layer _layer = _Layer.none;
  int _bank = 0;
  final _focus = FocusNode(debugLabel: 'calculator keyboard');
  final _field = FocusNode(debugLabel: 'expression caret');
  PocketSession get desk => ref.read(pocketSessionProvider);
  AppLocalizations get l => AppLocalizations.of(context);
  ColorScheme get s => Theme.of(context).colorScheme;
  @override
  void dispose() {
    _focus.dispose();
    _field.dispose();
    super.dispose();
  }

  void _close() {
    setState(() => _layer = _Layer.none);
    _focus.requestFocus();
  }

  void _toggle(_Layer layer) {
    setState(() => _layer = _layer == layer ? _Layer.none : layer);
  }

  void _press(String key) {
    if (key == '=') {
      final row = desk.evaluate();
      if (row != null) {
        recordCalculationHistory(
          ref,
          expression: row.expression,
          result: row.result,
          backend: row.backend,
        );
      }
    } else {
      desk.key(key);
    }
  }

  Future<void> _assist() async {
    final finish = desk.startPanelEdit();
    try {
      await QuickInputPanel.show(
        context: context,
        target: desk.editor,
        onChanged: (_) {},
        onSubmit: () {
          finish();
          if (mounted) _press('=');
        },
        layout: ref.read(appSettingsProvider).quickPanelLayout,
        mode: desk.expressionMode,
      );
    } finally {
      finish();
    }
    if (mounted) _focus.requestFocus();
  }

  void _toast(String value) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(value), duration: const Duration(seconds: 2)),
      );
  }

  Future<void> _paste() async {
    final labels = l;
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      if (!mounted) return;
      final t = data?.text;
      if (t == null || t.trim().isEmpty) {
        _toast(labels.pocketEmptyClipboard);
        return;
      }
      desk.paste(t);
    } on Object {
      _toast(labels.pocketEmptyClipboard);
    }
  }

  Future<void> _copy({bool share = false}) async {
    final labels = l;
    final selected = desk.editor.selection;
    final content = !share && selected.isValid && !selected.isCollapsed
        ? selected.textInside(desk.text)
        : desk.preview.ok
        ? desk.display
        : desk.text;
    if (content.isEmpty) return;
    final text = share
        ? '${desk.line ?? desk.text} = $content  (${desk.degrees ? 'DEG' : 'RAD'})'
        : content;
    if (share) {
      final box = context.findRenderObject() as RenderBox?;
      try {
        final result = await SharePlus.instance.share(
          ShareParams(
            text: text,
            downloadFallbackEnabled: false,
            sharePositionOrigin: box == null
                ? null
                : box.localToGlobal(Offset.zero) & box.size,
          ),
        );
        if (result.status != ShareResultStatus.unavailable) return;
      } on Object {
        /* Desktop without a native share sheet: explicit fallback. */
      }
    }
    try {
      await Clipboard.setData(ClipboardData(text: text));
      _toast(share ? labels.pocketShareUnavailable : labels.pocketCopied);
    } on Object {
      _toast(labels.pocketCopyIssue);
    }
  }

  KeyEventResult _key(FocusNode node, KeyEvent e) {
    if (!ref.read(appSettingsProvider).keyboardShortcuts ||
        _layer != _Layer.none ||
        e is KeyUpEvent ||
        MathEdit.composing(desk.editor.value)) {
      return KeyEventResult.ignored;
    }
    final k = e.logicalKey, h = HardwareKeyboard.instance;
    final ctrl = h.isControlPressed || h.isMetaPressed;
    if (ctrl) {
      if (k == LogicalKeyboardKey.keyC) {
        _copy();
      } else if (k == LogicalKeyboardKey.keyV) {
        _paste();
      } else if (k == LogicalKeyboardKey.keyI) {
        _assist();
      } else if (k == LogicalKeyboardKey.keyY || k == LogicalKeyboardKey.keyZ) {
        _press(
          k == LogicalKeyboardKey.keyY || h.isShiftPressed ? 'redo' : 'undo',
        );
      } else if (k == LogicalKeyboardKey.keyA) {
        desk.editor.selection = TextSelection(
          baseOffset: 0,
          extentOffset: desk.text.length,
        );
      } else {
        return KeyEventResult.ignored;
      }
    } else if (h.isAltPressed) {
      final n = int.tryParse(k.keyLabel);
      final issue = _diagnose();
      if (n == null || n < 1 || issue == null || n > issue.options.length) {
        return KeyEventResult.ignored;
      }
      desk.apply(issue.options[n - 1]);
    } else if (k == LogicalKeyboardKey.enter ||
        k == LogicalKeyboardKey.numpadEnter ||
        k == LogicalKeyboardKey.equal && !h.isShiftPressed) {
      _press('=');
    } else if (k == LogicalKeyboardKey.escape) {
      _press('AC');
    } else if (k == LogicalKeyboardKey.backspace) {
      _press('⌫');
    } else if (k == LogicalKeyboardKey.delete) {
      _press('CE');
    } else if (k == LogicalKeyboardKey.f9) {
      _press('±');
    } else if (k == LogicalKeyboardKey.tab &&
        desk.editor.selection.isValid &&
        desk.editor.selection.end < desk.text.length &&
        !h.isShiftPressed) {
      final v = MathEdit.advance(desk.editor.value);
      if (v == desk.editor.value) return KeyEventResult.ignored;
      desk.apply(v);
    } else {
      final value = e.character ?? k.keyLabel;
      if (value.length != 1 ||
          !RegExp(r'^[0-9a-zA-Z()+\-\*/^!.%,=]$').hasMatch(value)) {
        return KeyEventResult.ignored;
      }
      _press(value);
    }
    return KeyEventResult.handled;
  }

  EditorIssue? _diagnose() => desk.answer != null
      ? null
      : LocalAssistant.diagnose(
          desk.editor.value,
          mode: desk.expressionMode,
          degrees: desk.degrees,
        );

  @override
  Widget build(BuildContext context) {
    final d = ref.watch(pocketSessionProvider);
    final history = ref.watch(calculationHistoryProvider);
    final large = ref.watch(
      appSettingsProvider.select((v) => v.largeTouchTargets),
    );
    return AnimatedBuilder(
      animation: d,
      builder: (context, _) => InlineBack(
        active: _layer != _Layer.none,
        dismiss: _close,
        builder: (context, progress) => Focus(
          autofocus: true,
          focusNode: _focus,
          onKeyEvent: _key,
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, box) {
                final wide = box.maxWidth >= 850;
                final landscape = box.maxWidth >= 540 && box.maxHeight < 520;
                final side = math.min(360.0, box.maxWidth * .34);
                final height = MediaQuery.textScalerOf(context)
                    .scale(48)
                    .clamp(large ? 56.0 : 48.0, 72.0);
                final content = Column(
                  children: [
                    _bar(),
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1180),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: _workspace(height, landscape)),
                              if (wide && _layer == _Layer.none)
                                SizedBox(width: side, child: _tape(history)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                );
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    ExcludeFocus(
                      excluding: _layer != _Layer.none,
                      child: ExcludeSemantics(
                        excluding: _layer != _Layer.none,
                        child: content,
                      ),
                    ),
                    if (_layer != _Layer.none)
                      Positioned.fill(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _close,
                          child: ColoredBox(
                            color: Colors.black.withValues(
                              alpha: .22 * (1 - progress),
                            ),
                          ),
                        ),
                      ),
                    if (_layer != _Layer.none)
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Transform.translate(
                          offset: Offset(70 * progress, 0),
                          child: Opacity(
                            opacity: 1 - progress * .65,
                            child: SizedBox(
                              width: math.min(470.0, box.maxWidth),
                              child: p.Surface(
                                color: s.surface,
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        p.IconButton(
                                          onPressed: _close,
                                          tooltip: MaterialLocalizations.of(
                                            context,
                                          ).closeButtonTooltip,
                                          icon: const DialIcon(Dial.close),
                                        ),
                                        Expanded(
                                          child: Text(
                                            _layer == _Layer.tape
                                                ? l.pocketHistory
                                                : l.pocketMore,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Expanded(
                                      child: _layer == _Layer.tape
                                          ? _tape(history)
                                          : PocketTools(
                                              onUse: (value) {
                                                desk.recall(value);
                                                _close();
                                              },
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar() {
    return SizedBox(
      height: 54,
      child: Row(
        children: [
          p.IconButton(
            key: const ValueKey('desk-back'),
            icon: const DialIcon(Dial.arrowBack),
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () {
              if (context.canPop()) {
                Navigator.of(context).maybePop();
              } else {
                context.go('/home');
              }
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final mode in DeskMode.values)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 4),
                      child: _chip(
                        mode == DeskMode.standard
                            ? l.standardMode
                            : l.scienceMode,
                        () => desk.configure(newMode: mode),
                        active: desk.mode == mode,
                        id: 'mode-${mode.name}',
                      ),
                    ),
                ],
              ),
            ),
          ),
          p.IconButton(
            key: const ValueKey('desk-tools'),
            tooltip: l.pocketMore,
            icon: const DialIcon(Dial.gridView),
            onPressed: () => _toggle(_Layer.tools),
          ),
          p.IconButton(
            key: const ValueKey('desk-tape'),
            tooltip: l.pocketHistory,
            icon: const DialIcon(Dial.history),
            onPressed: () => _toggle(_Layer.tape),
          ),
        ],
      ),
    );
  }

  Widget _chip(
    String title,
    VoidCallback action, {
    bool active = false,
    String? id,
  }) {
    return Semantics(
      selected: active,
      child: WorkbenchChip(
        key: id == null ? null : ValueKey(id),
        backgroundColor: active ? s.primaryContainer : s.surfaceContainerHigh,
        label: Text(
          title,
          maxLines: 1,
          style: TextStyle(
            color: active ? s.onPrimaryContainer : s.onSurface,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        onPressed: action,
      ),
    );
  }

  Widget _scroll(Widget child) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(12, 3, 12, 15),
    child: child,
  );
  Widget _workspace(double height, bool split) {
    final d = desk;
    final window = MediaQuery.sizeOf(context);
    final short = !split && window.height < (d.scientific ? 672 : 582);
    // Honor 48/56 dp minima. Spend spare portrait space on number targets
    // and move surplus scientific functions to a swipeable shelf on phones.
    final reserve = d.scientific ? 824.0 : 627.0;
    final padHeight = split
        ? height
        : math.max(
            height,
            (48 + (window.height - reserve) / 5).clamp(48.0, 74.0),
          );
    final tools = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _readout(),
        const SizedBox(height: 6),
        _keys(['MC', 'MR', 'M+', 'M-', 'MS'], height, muted: true),
        const SizedBox(height: 6),
        if (d.scientific) _mathBank(height),
      ],
    );
    final caret = MathEdit.safe(d.editor.value).selection.end;
    final close = caret < d.text.length && d.text[caret] == ')';
    final common = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _keys([
          'AC',
          'CE',
          '⌫',
          '%',
          '/',
          '7',
          '8',
          '9',
          '√',
          '*',
          '4',
          '5',
          '6',
          'x²',
          '-',
          '1',
          '2',
          '3',
          '1/x',
          '+',
          '±',
          '0',
          '.',
          close ? ')' : '(',
          '=',
        ], padHeight),
        const SizedBox(height: 8),
        _rail([
          _chip(
            l.pocketFraction,
            () {
              if (d.fraction || d.preview.exact != null) {
                d.toggleFormat(asFraction: true);
              } else {
                _toast(l.pocketTruncated);
              }
            },
            active: d.fraction,
            id: 'fraction-toggle',
          ),
          _chip(
            'SCI',
            () => d.toggleFormat(),
            active: d.scientificDisplay,
            id: 'notation-toggle',
          ),
          _chip('Ans', () => _press('Ans')),
          _chip('E', () => _press('E')),
          _chip(l.assistSlot, () => _press('next')),
          _chip(l.pocketKeys, () => _toggle(_Layer.tools)),
        ]),
      ],
    );
    if (split) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _scroll(tools)),
          Expanded(child: _scroll(common)),
        ],
      );
    }
    return LayoutBuilder(
      builder: (context, box) {
        final canPin =
            box.maxHeight >= 445 &&
            MediaQuery.textScalerOf(context).scale(1) < 1.45;
        if (!canPin) return _scroll(Column(children: [tools, common]));
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: _readout(),
            ),
            Expanded(
              child: _scroll(
                Column(
                  children: [
                    if (!short) ...[
                      _keys(
                        ['MC', 'MR', 'M+', 'M-', 'MS'],
                        height,
                        muted: true,
                      ),
                      const SizedBox(height: 6),
                    ],
                    if (d.scientific) _mathBank(height),
                    common,
                    if (short) ...[
                      const SizedBox(height: 6),
                      _keys(
                        ['MC', 'MR', 'M+', 'M-', 'MS'],
                        height,
                        muted: true,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _keys(List<String> keys, double height, {bool muted = false}) {
    return Column(
      children: [
        for (var row = 0; row < keys.length; row += 5)
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Row(
              children: [
                for (final key in keys.skip(row).take(5))
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.5),
                      child: MathKey(
                        key: ValueKey('key:$key'),
                        name: key,
                        height: height,
                        muted: muted,
                        science: desk.scientific,
                        onPressed:
                            desk.memory == null && (key == 'MR' || key == 'MC')
                            ? null
                            : () => _press(key),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _rail(List<Widget> items) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 5),
            child: item,
          ),
      ],
    ),
  );
  Widget _mathBank(double height) {
    const banks = [
      [
        'sin',
        'cos',
        'tan',
        'ln',
        'log',
        'x³',
        '^',
        '∛',
        'root',
        'x!',
        'pi',
        'e',
        'E',
        'exp',
        'abs',
      ],
      [
        'asin',
        'acos',
        'atan',
        'atan2',
        'acot',
        'sinh',
        'cosh',
        'tanh',
        'cot',
        'sec',
        'asinh',
        'acosh',
        'atanh',
        'csc',
        'hypot',
      ],
      [
        'ncr',
        'npr',
        'gcd',
        'lcm',
        'mod',
        'tau',
        'phi',
        'sqrt2',
        '10ˣ',
        'eˣ',
        'log2',
        'log10',
        'log1p',
        'exp2',
        'expm1',
      ],
    ];
    return Column(
      children: [
        _rail([
          _chip(
            desk.degrees ? 'DEG' : 'RAD',
            () => desk.configure(useDegrees: !desk.degrees),
            active: true,
            id: 'angle-toggle',
          ),
          for (final (i, name) in [
            l.pocketFn,
            l.pocketAlt,
            l.pocketExtras,
          ].indexed)
            _chip(
              name,
              () => setState(() => _bank = i),
              active: i == _bank,
              id: 'bank-$i',
            ),
        ]),
        const SizedBox(height: 5),
        LayoutBuilder(
          builder: (context, box) {
            final h = MediaQuery.sizeOf(context).height;
            final compact =
                h < 794 || MediaQuery.textScalerOf(context).scale(1) > 1.12;
            if (!compact) return _keys(banks[_bank], height, muted: true);
            // Keep the five most common keys visible. A sliver of the next
            // group provides the swipe cue. Every item stays keyboard reachable.
            final rows = h < 740 ? 1 : 2;
            final keys = banks[_bank];
            final columns = (keys.length / rows).ceil();
            final width = math.max(54.0, box.maxWidth / 5.2);
            return SingleChildScrollView(
              key: ValueKey('shelf-$_bank-$rows'),
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var row = 0; row < rows; row++)
                    Row(
                      children: [
                        for (final key
                            in keys.skip(row * columns).take(columns))
                          SizedBox(
                            width: width,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                2.5,
                                0,
                                2.5,
                                5,
                              ),
                              child: MathKey(
                                key: ValueKey('key:$key'),
                                name: key,
                                height: height,
                                muted: true,
                                science: true,
                                onPressed: () => _press(key),
                              ),
                            ),
                          ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _readout() {
    final d = desk;
    final error = d.failure;
    final issue = _diagnose();
    final answer = d.preview;
    final show = error == null ? d.display : l.problemName(error);
    return AppCard(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      color: s.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (d.line != null)
            SizedBox(
              height: 56,
              child: AppCard(
                key: const ValueKey('edit-original'),
                onTap: () => d.recall(d.line!),
                color: s.surfaceContainerHigh,
                border: false,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                child: Row(
                  children: [
                    DialIcon(
                      Dial.edit,
                      semanticLabel: l.pocketEditOriginal,
                      size: 19,
                      color: s.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${d.line} =',
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            p.TextField(
              key: const ValueKey('pocket-expression'),
              controller: d.editor,
              focusNode: _field,
              keyboardType: TextInputType.none,
              readOnly: true,
              showCursor: true,
              autocorrect: false,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              decoration: p.InputDecoration(hintText: l.pocketInput),
            ),
          const SizedBox(height: 6),
          Semantics(
            label: l.pocketAnswer,
            liveRegion: d.answer != null || error != null,
            child: Align(
              alignment: Alignment.centerRight,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Text(
                  show,
                  key: const ValueKey('desk-result'),
                  maxLines: 1,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: error == null ? s.onSurface : s.error,
                    fontWeight: FontWeight.w600,
                    fontSize: error != null
                        ? 16
                        : show.length > 15
                        ? 24
                        : 36,
                  ),
                ),
              ),
            ),
          ),
          _rail([
            if (d.memory != null)
              WorkbenchChip(
                label: Text(
                  'M · ${PocketEngine.evaluate(d.memory!).display()}',
                  maxLines: 1,
                ),
                onPressed: () => _press('MR'),
              ),
            if (answer.ok && answer.exact == null)
              Text('≈', semanticsLabel: l.pocketApprox),
            p.IconButton(
              key: const ValueKey('desk-assist'),
              onPressed: _assist,
              tooltip: l.pocketQuick,
              icon: const DialIcon(Dial.dialpad),
            ),
            p.IconButton(
              onPressed: d.canUndo ? () => _press('undo') : null,
              tooltip: l.pocketUndo,
              icon: const DialIcon(Dial.undo),
            ),
            p.IconButton(
              onPressed: d.canRedo ? () => _press('redo') : null,
              tooltip: l.pocketRedo,
              icon: const DialIcon(Dial.redo),
            ),
            p.IconButton(
              key: const ValueKey('desk-paste'),
              onPressed: _paste,
              tooltip: l.pocketPaste,
              icon: const DialIcon(Dial.paste),
            ),
            p.IconButton(
              key: const ValueKey('desk-copy'),
              onPressed: answer.ok ? _copy : null,
              tooltip: l.pocketCopy,
              icon: const DialIcon(Dial.copy),
            ),
            p.IconButton(
              key: const ValueKey('desk-share'),
              onPressed: answer.ok ? () => _copy(share: true) : null,
              tooltip: l.pocketShare,
              icon: const DialIcon(Dial.share),
            ),
          ]),
          if (issue != null &&
              issue.reason != EditReason.emptySlot &&
              issue.reason != EditReason.missingValue &&
              (issue.reason != EditReason.implicit || error != null))
            RepairStrip(issue: issue, original: d.editor.value, apply: d.apply),
        ],
      ),
    );
  }

  Widget _tape(List<HistoryEntry> all) {
    final rows = all.where((e) => e.backend.startsWith('Dial ·')).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 30),
      children: [
        Text(l.pocketRecents, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        if (!ref.watch(appSettingsProvider).autoSaveHistory)
          Text(l.pocketAutoOff),
        if (rows.isEmpty)
          Text(l.pocketNoHistory)
        else
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(l.pocketTipHistory),
          ),
        for (final (index, item) in rows.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: AppCard(
              padding: const EdgeInsets.all(12),
              onTap: () {
                desk.recall(
                  item.expression,
                  angle: item.backend.endsWith('DEG'),
                );
                if (_layer != _Layer.none) _close();
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    item.expression,
                    key: ValueKey('desk-entry-$index'),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    item.result,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.backend.endsWith('DEG')
                              ? l.pocketDegrees
                              : l.pocketRadians,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ),
                      p.IconButton(
                        key: ValueKey('recall-value-$index'),
                        tooltip: l.pocketRecallValue,
                        icon: const DialIcon(Dial.keyboardReturn),
                        onPressed: () {
                          final angle = item.backend.endsWith('DEG');
                          final val = PocketEngine.evaluate(
                            item.expression,
                            degrees: angle,
                          );
                          desk.recall(
                            val.ok ? val.reusable : item.result,
                            angle: angle,
                          );
                          if (_layer != _Layer.none) _close();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        ModuleLink(
          path: '/history',
          child: AppCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const DialIcon(Dial.history),
                const SizedBox(width: 10),
                Expanded(child: Text(l.pocketOpenHistory)),
                const DialIcon(Dial.chevronRight),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
