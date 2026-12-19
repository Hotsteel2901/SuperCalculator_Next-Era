import 'dial.dart';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import 'back_layers.dart';
import 'expressive/motion.dart';

/// Prism has no floating labels. Keep each mathematical label visible, include
/// it in the accessible name, and leave IME, selection and editing to Prism.
class WorkbenchField extends StatefulWidget {
  const WorkbenchField({
    super.key,
    required this.controller,
    this.decoration = const InputDecoration(),
    this.onChanged,
    this.onSubmitted,
    this.style,
    this.keyboardType,
    this.textInputAction,
    this.autofocus = false,
    this.autocorrect = false,
    this.enableSuggestions = true,
    this.smartDashesType = SmartDashesType.disabled,
    this.smartQuotesType = SmartQuotesType.disabled,
    this.focusNode,
    this.minLines,
    this.maxLines = 1,
  });

  final TextEditingController? controller;
  final InputDecoration decoration;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextStyle? style;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool autofocus, autocorrect, enableSuggestions;
  final SmartDashesType smartDashesType;
  final SmartQuotesType smartQuotesType;
  final FocusNode? focusNode;
  final int? minLines, maxLines;

  @override
  State<WorkbenchField> createState() => _WorkbenchFieldState();
}

class _WorkbenchFieldState extends State<WorkbenchField> {
  late String _original;

  @override
  void initState() {
    super.initState();
    // Read now, not lazily inside the first onChanged after the edit.
    _original = widget.controller?.text ?? '';
  }

  @override
  void didUpdateWidget(WorkbenchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _original = widget.controller?.text ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final decoration = widget.decoration;
    final colors = Theme.of(context).colorScheme;
    final label = decoration.labelText;
    final field = p.TextField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      onSubmitted: widget.onSubmitted,
      onChanged: (text) {
        DraftBoundary.mark(
          context,
          widget.controller ?? this,
          text != _original,
        );
        widget.onChanged?.call(text);
      },
      style:
          widget.style ??
          Theme.of(context).textTheme.bodyLarge
              ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autocorrect: widget.autocorrect,
      autofocus: widget.autofocus,
      smartQuotesType: widget.smartQuotesType,
      smartDashesType: widget.smartDashesType,
      enableSuggestions: widget.enableSuggestions,
      minLines: widget.minLines,
      maxLines: widget.maxLines,
      decoration: p.InputDecoration(
        hintText: decoration.hintText,
        hintMaxLines: 1,
        hintStyle: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: colors.onSurfaceVariant),
        prefixIcon: decoration.prefixIcon,
        suffixIcon: decoration.suffixIcon,
        isDense: decoration.isDense,
        contentPadding: decoration.contentPadding,
        filled: true,
        fillColor:
            decoration.fillColor ??
            colors.surfaceContainerHighest.withValues(alpha: .48),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(3, 2, 3, 6),
            child: ExcludeSemantics(
              child: Text(label, style: Theme.of(context).textTheme.labelLarge),
            ),
          ),
        Semantics(label: label, child: field),
        if (decoration.errorText case final error?)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(3, 5, 3, 3),
            child: Semantics(
              liveRegion: true,
              child: Text(
                error,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: colors.error),
              ),
            ),
          )
        else if (decoration.helperText case final help?)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(3, 5, 3, 3),
            child: Text(
              help,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
      ],
    );
  }
}

/// Only data crosses from the original calculator controls; the visible field,
/// menu, keyboard selection and focus ring use the same Prism surface system.
class WorkbenchOption<T> {
  const WorkbenchOption({required this.value, required this.child});
  final T value;
  final Widget child;
}

class WorkbenchChoice<T extends Object> extends StatefulWidget {
  const WorkbenchChoice({
    super.key,
    required this.initialValue,
    required this.decoration,
    required this.items,
    required this.onChanged,
  });

  final T initialValue;
  final InputDecoration decoration;
  final List<WorkbenchOption<T>> items;
  final ValueChanged<T?>? onChanged;

  @override
  State<WorkbenchChoice<T>> createState() => _WorkbenchChoiceState<T>();
}

class _WorkbenchChoiceState<T extends Object>
    extends State<WorkbenchChoice<T>> {
  late T _initial;
  bool _open = false;

  @override
  void initState() {
    super.initState();
    _initial = widget.initialValue;
  }

  Future<void> _choose() async {
    if (_open || !mounted || BackScope.maybeOf(context)?.busy == true) return;
    _open = true;
    final reduced = MediaQuery.disableAnimationsOf(context);
    final colors = Theme.of(context).colorScheme;
    final label = widget.decoration.labelText ?? '';
    final options = widget.items;
    final prior = widget.initialValue;
    FocusScope.of(context).unfocus();
    try {
      final chosen = await showGeneralDialog<T>(
        context: context,
        useRootNavigator: true,
        barrierDismissible: true,
        routeSettings: const RouteSettings(name: '/choice'),
        barrierLabel: MaterialLocalizations.of(context)
            .modalBarrierDismissLabel,
        transitionDuration: reduced
            ? Duration.zero
            : const Duration(milliseconds: 190),
        pageBuilder: (dialog, _, _) => SafeArea(
          minimum: const EdgeInsets.all(18),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 420,
                maxHeight: MediaQuery.sizeOf(dialog).height * .78,
              ),
              child: p.Card(
                inert: true,
                shape: p.AppShape.all(26),
                padding: const EdgeInsets.all(12),
                fill: colors.surfaceContainerLow,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const SizedBox(width: 12),
                        Expanded(
                          child: Semantics(
                            namesRoute: true,
                            header: true,
                            child: Text(
                              label,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(dialog).textTheme.titleMedium,
                            ),
                          ),
                        ),
                        p.IconButton(
                          onPressed: () => Navigator.maybePop(dialog),
                          tooltip: MaterialLocalizations.of(dialog)
                              .closeButtonTooltip,
                          icon: const DialIcon(Dial.close),
                        ),
                      ],
                    ),
                    Flexible(
                      child: CallbackShortcuts(
                        bindings: {
                          const SingleActivator(
                            LogicalKeyboardKey.arrowDown,
                          ): () => FocusScope.of(dialog)
                              .nextFocus(),
                          const SingleActivator(
                            LogicalKeyboardKey.arrowUp,
                          ): () => FocusScope.of(dialog)
                              .previousFocus(),
                        },
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              for (final option in options)
                                Builder(
                                  builder: (item) {
                                    final selected = option.value == prior;
                                    return Semantics(
                                      selected: selected,
                                      child: PressableScale(
                                        autofocus: selected,
                                        onFocusChange: (focus) {
                                          if (focus && item.mounted) {
                                            Scrollable.ensureVisible(
                                              item,
                                              alignment: .45,
                                            );
                                          }
                                        },
                                        onTap: () {
                                          if (ModalRoute.isCurrentOf(dialog) ==
                                              true) {
                                            Navigator.pop(dialog, option.value);
                                          }
                                        },
                                        child: p.Surface(
                                          shape: p.AppShape.all(14),
                                          color: selected
                                              ? colors.secondaryContainer
                                              : colors.surfaceContainerLow,
                                          child: p.ListRow(
                                            minHeight: 50,
                                            title: option.child,
                                            trailing: selected
                                                ? DialIcon(
                                                    Dial.check,
                                                    color: colors
                                                        .onSecondaryContainer,
                                                  )
                                                : null,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        transitionBuilder: (context, animation, _, child) => reduced
            ? child
            : FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: animation.drive(Tween<double>(begin: .92, end: 1)),
                  child: child,
                ),
              ),
      );
      if (!mounted ||
          chosen == null ||
          chosen == widget.initialValue ||
          !widget.items.any((o) => o.value == chosen)) {
        return;
      }
      DraftBoundary.mark(context, this, chosen != _initial);
      widget.onChanged?.call(chosen);
    } finally {
      _open = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = widget.decoration.labelText;
    final selection = widget.items
        .where((option) => option.value == widget.initialValue)
        .firstOrNull;
    final colors = Theme.of(context).colorScheme;
    return PressableScale(
      onTap: widget.onChanged == null || widget.items.isEmpty ? null : _choose,
      child: p.Surface(
        shape: p.AppShape.all(16),
        color: colors.surfaceContainerHighest.withValues(alpha: .56),
        child: p.ListRow(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          minHeight: 60,
          title: Text(
            label ?? '',
            style: Theme.of(context).textTheme.labelMedium,
          ),
          subtitle: DefaultTextStyle(
            style: Theme.of(context).textTheme.bodyLarge!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            child: selection?.child ?? Text(widget.initialValue.toString()),
          ),
          trailing: const DialIcon(Dial.unfoldMore, size: 20),
        ),
      ),
    );
  }
}
