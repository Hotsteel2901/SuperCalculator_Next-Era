import '../dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../../app/theme/design_tokens.dart';
import '../../../core/settings/app_settings.dart';
import 'motion.dart';

/// Wraps [child] in a tooltip unless the user disabled tooltips.
class AppTooltip extends ConsumerWidget {
  const AppTooltip({required this.message, required this.child, super.key});

  final String message;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var enabled = true;
    try {
      enabled = ref.watch(
        appSettingsProvider.select(
          (AppSettings settings) => settings.showTooltips,
        ),
      );
    } catch (_) {
      // Widgets reused outside the app's ProviderScope (previews, isolated
      // widget tests) keep the default tooltip behaviour.
    }
    if (!enabled || message.isEmpty) return child;
    return p.Tooltip(message: message, child: child);
  }
}

/// The primary expressive surface used for grouped content.
///
/// Cards use a soft squircle/rounded shape, a tonal container color and an
/// optional accent wash. Tapping triggers a spring press instead of a ripple.
class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.gradient,
    this.onTap,
    this.onLongPress,
    this.border = true,
    this.clipBehavior = Clip.antiAlias,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final List<Color>? gradient;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool border;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    final shape = tokens.cornerStyle == CornerStyle.rounded
        ? RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.cornerLarge),
          )
        : p.AppShape.all(tokens.cornerLarge);
    final decorated = p.Card(
      inert: true,
      shape: shape,
      fill: color ?? scheme.surfaceContainerLow,
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        clipBehavior: clipBehavior,
        child: Container(
          padding: padding,
          decoration: ShapeDecoration(
            shape: border
                ? shape.copyWith(
                    side: BorderSide(
                      width: .7,
                      color: scheme.outlineVariant.withValues(alpha: .58),
                    ),
                  )
                : shape,
            gradient: gradient == null
                ? null
                : LinearGradient(
                    colors: gradient!,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
          ),
          // Keep a host for the framework's selectable text and ink overlays.
          child: Material(type: MaterialType.transparency, child: child),
        ),
      ),
    );
    if (onTap == null && onLongPress == null) return decorated;
    return PressableScale(
      onTap: onTap,
      onLongPress: onLongPress,
      pressedScale: .955,
      child: decorated,
    );
  }
}

/// A section header with an optional leading icon, description and trailing
/// action, used across the settings and dashboard pages.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    this.padding = const EdgeInsets.only(bottom: 10, top: 4),
    super.key,
  });

  final String title;
  final String? subtitle;
  final DialSymbol? icon;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(8),
              decoration: ShapeDecoration(
                color: scheme.secondaryContainer,
                shape: const CircleBorder(),
              ),
              child: DialIcon(
                icon,
                size: 18,
                color: scheme.onSecondaryContainer,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      subtitle!,
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// A rounded status pill used for backend, bracket and hint status.
class StatusPill extends StatelessWidget {
  const StatusPill({
    required this.label,
    this.icon,
    this.color,
    this.compact = false,
    super.key,
  });

  final String label;
  final DialSymbol? icon;
  final Color? color;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tone = color ?? scheme.secondary;
    return p.Surface(
      color: tone.withValues(alpha: .12),
      shape: const StadiumBorder(),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 9 : 12,
          vertical: compact ? 4 : 6,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (icon != null) ...<Widget>[
              DialIcon(icon, size: compact ? 13 : 15, color: tone),
              const SizedBox(width: 5),
            ],
            // Pills live in tight spots (hero corners, plot toolbars); a long
            // label must shrink instead of overflowing its stadium.
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    (compact
                            ? Theme.of(context).textTheme.labelSmall
                            : Theme.of(context).textTheme.labelMedium)
                        ?.copyWith(color: tone, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A single settings row with a leading icon, title/subtitle and trailing
/// control. Rows animate their container tint when enabled.
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    this.onTap,
    this.enabled = true,
    this.controlGroup = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
    super.key,
  });

  final String title;
  final String? subtitle;
  final DialSymbol? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool enabled;

  /// Only multi-button groups may flow below the label. Switches and
  /// navigation indicators always occupy the ListRow's centered end slot.
  final bool controlGroup;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final content = LayoutBuilder(
      builder: (context, bounds) {
        final em = MediaQuery.textScalerOf(context).scale(16);
        final insets = padding.resolve(Directionality.of(context));
        final available = bounds.maxWidth - insets.horizontal;
        final showLeading = icon != null && available >= 120 + 4 * em;
        // Prism caps a trailing item's width at half of the shared space.
        // Reserve that end slot for the control, never for a wrapped caption.
        final stacked =
            controlGroup &&
            trailing != null &&
            available <
                (showLeading ? 48 : 12) + 300 + (em - 16).clamp(0, 100) * 3;
        final end = trailing == null
            ? null
            : ConstrainedBox(
                key: ValueKey('trailing:$title'),
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                child: Center(widthFactor: 1, heightFactor: 1, child: trailing),
              );
        final row = p.ListRow(
          key: ValueKey('setting:$title'),
          minHeight: 48,
          minVerticalPadding: 4,
          padding: insets,
          leading: !showLeading
              ? null
              : DialIcon(
                  icon,
                  size: 22,
                  color: enabled ? scheme.primary : scheme.outline,
                ),
          horizontalTitleGap: 12,
          title: Text(
            title,
            style: textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: enabled ? scheme.onSurface : scheme.outline,
            ),
          ),
          subtitle: subtitle == null
              ? null
              : Text(
                  subtitle!,
                  style: textTheme.bodySmall?.copyWith(
                    color: enabled ? scheme.onSurfaceVariant : scheme.outline,
                  ),
                ),
          trailing: stacked ? null : end,
        );
        if (!stacked) return row;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            row,
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(end: 12, bottom: 6),
                child: end,
              ),
            ),
          ],
        );
      },
    );
    if (onTap == null || !enabled) return content;
    return Semantics(
      container: true,
      button: true,
      label: title,
      hint: subtitle,
      onTap: onTap,
      excludeSemantics: true,
      child: PressableScale(onTap: onTap, pressedScale: .972, child: content),
    );
  }
}

/// A switch row bound to a settings record.
class SettingsSwitchTile extends StatelessWidget {
  const SettingsSwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.icon,
    super.key,
  });

  final String title;
  final String? subtitle;
  final DialSymbol? icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: title,
      hint: subtitle,
      toggled: value,
      enabled: true,
      onTap: () => onChanged(!value),
      child: SettingsTile(
        title: title,
        subtitle: subtitle,
        icon: icon,
        onTap: () => onChanged(!value),
        trailing: ExcludeFocus(
          child: p.Switch(
            value: value,
            onChanged: onChanged,
            semanticLabel: title,
          ),
        ),
      ),
    );
  }
}

/// A row of expressive choice chips. Selection animates the chip shape and
/// tint with the theme's spring-backed duration.
class SettingsChoice<T> extends StatelessWidget {
  const SettingsChoice({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.onSelected,
    this.iconOf,
    super.key,
  });

  final List<T> values;
  final T selected;
  final String Function(T value) labelOf;
  final DialSymbol Function(T value)? iconOf;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final value in values)
          if (iconOf == null)
            p.Chip(
              label: labelOf(value),
              selected: selected == value,
              onPressed: () => onSelected(value),
            )
          else
            p.Card(
              isSelected: selected == value,
              fillsSelection: true,
              shape: p.AppShape.full,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              onPressed: () => onSelected(value),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DialIcon(iconOf!(value), size: 16),
                  const SizedBox(width: 6),
                  Flexible(child: Text(labelOf(value))),
                ],
              ),
            ),
      ],
    );
  }
}

/// A labelled slider row with a live value pill.
class SettingsSlider extends StatelessWidget {
  const SettingsSlider({
    required this.title,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.subtitle,
    this.icon,
    this.divisions,
    this.valueLabel,
    super.key,
  });

  final String title;
  final String? subtitle;
  final DialSymbol? icon;
  final double value;
  final double min;
  final double max;
  final int? divisions;
  final String Function(double value)? valueLabel;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              if (icon != null) ...<Widget>[
                DialIcon(icon, size: 22, color: scheme.onSurfaceVariant),
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              StatusPill(
                label: valueLabel?.call(value) ?? value.toStringAsFixed(1),
                compact: true,
                color: scheme.primary,
              ),
            ],
          ),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(left: 0, top: 2),
              child: Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
          p.Slider(
            value: value.clamp(min, max).toDouble(),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

/// A compact action row that opens a sub-page or dialog.
class SettingsActionTile extends StatelessWidget {
  const SettingsActionTile({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.icon,
    this.trailing,
    super.key,
  });

  final String title;
  final String? subtitle;
  final DialSymbol? icon;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SettingsTile(
      title: title,
      subtitle: subtitle,
      icon: icon,
      onTap: onTap,
      trailing: trailing ?? const DialIcon(Dial.chevronRight, size: 22),
    );
  }
}

/// A soft divider that respects the expressive shape language.
class SoftDivider extends StatelessWidget {
  const SoftDivider({this.indent = 0, this.endIndent = 0, super.key});

  final double indent;
  final double endIndent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent, end: endIndent),
      child: const p.Divider(height: 1),
    );
  }
}

/// A text field with its label *above* the box instead of floating inside it.
///
/// Material's floating label needs room to travel; in a dense form (two fields
/// stacked with a few pixels between them) the floated label ends up sitting on
/// the gap and reads as if it belongs to the field above. A caption keeps the
/// meaning clear and the alignment stable.
class LabeledField extends StatelessWidget {
  const LabeledField({
    required this.label,
    required this.child,
    this.trailing,
    super.key,
  });

  final String label;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
        ),
        child,
      ],
    );
  }
}

/// Rich suggestions and removable markers need more than a plain chip label.
/// In particular, tapping marker text must never delete the marker.
class WorkbenchChip extends StatelessWidget {
  const WorkbenchChip({
    super.key,
    required this.label,
    this.avatar,
    this.tooltip,
    this.backgroundColor,
    this.onPressed,
    this.onDeleted,
  });

  final Widget label;
  final Widget? avatar;
  final String? tooltip;
  final Color? backgroundColor;
  final VoidCallback? onPressed, onDeleted;

  @override
  Widget build(BuildContext context) {
    final chip = p.Card(
      shape: p.AppShape.all(18),
      fill:
          backgroundColor ?? Theme.of(context).colorScheme.surfaceContainerHigh,
      inert: onPressed == null,
      padding: EdgeInsetsDirectional.only(
        start: 12,
        end: onDeleted == null ? 12 : 0,
      ).resolve(Directionality.of(context)),
      onPressed: onPressed,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (avatar != null) ...[avatar!, const SizedBox(width: 8)],
            Flexible(child: label),
            if (onDeleted != null)
              p.IconButton(
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                onPressed: onDeleted,
                icon: const DialIcon(Dial.close, size: 18),
              ),
          ],
        ),
      ),
    );
    return tooltip == null ? chip : AppTooltip(message: tooltip!, child: chip);
  }
}
