import '../../l10n/math_strings.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../core/history/history_repository.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/expressive/motion.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';

/// Local, offline calculation history.
///
/// The retention limit and the record-on-evaluate switch both come from the
/// settings, so the page header can state exactly what is stored instead of
/// hard-coding a count that no longer matches the repository.
class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(calculationHistoryProvider);
    final controller = ref.read(calculationHistoryProvider.notifier);
    final settings = ref.watch(appSettingsProvider);
    final tokens = SuperCalcDesignTokens.of(context);
    final scheme = Theme.of(context).colorScheme;

    return FeaturePageFrame(
      title: AppLocalizations.of(context).uiHistory,
      icon: Dial.history,
      subtitle: settings.autoSaveHistory
          ? AppLocalizations.of(context).historyLimitText(settings.historyLimit)
          : AppLocalizations.of(context).uiRecordingIsOffNothingNewIsStored,
      actions: <Widget>[
        AppTooltip(
          message: AppLocalizations.of(context).uiCopyJson,
          child: p.IconButton(
            onPressed: entries.isEmpty
                ? null
                : () => copyToClipboard(context, controller.exportJson()),
            icon: const DialIcon(Dial.dataObject),
          ),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (!settings.autoSaveHistory) ...<Widget>[
            AppCard(
              color: scheme.tertiaryContainer.withValues(alpha: 0.55),
              child: Row(
                children: <Widget>[
                  DialIcon(Dial.pauseCircle, color: scheme.onTertiaryContainer),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context)
                          .uiAutomaticRecordingIsDisabledInSettingsInput,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: scheme.onTertiaryContainer),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: tokens.cardGap),
          ],
          FeatureCard(
            title: AppLocalizations.of(context).uiRecentCalculations,
            icon: Dial.listAlt,
            child: entries.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Column(
                      children: <Widget>[
                        DialIcon(
                          Dial.historyToggleOff,
                          size: 44,
                          color: scheme.outline,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          AppLocalizations.of(context).uiNoCalculationsYet,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppLocalizations.of(context)
                              .uiEvaluateAPlotOrAnExpressionTo,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: <Widget>[
                      for (final entry in entries.asMap().entries) ...<Widget>[
                        StaggeredEntry(
                          key: ObjectKey(entry.value),
                          index: entry.key,
                          child: _HistoryRow(
                            entry: entry.value,
                            onRemove: () => controller.removeAt(entry.key),
                          ),
                        ),
                        if (entry.key != entries.length - 1)
                          const SoftDivider(),
                      ],
                    ],
                  ),
          ),
          SizedBox(height: tokens.cardGap),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              p.OutlinedButton.icon(
                onPressed: entries.isEmpty
                    ? null
                    : () => copyToClipboard(context, controller.exportCsv()),
                icon: const DialIcon(Dial.gridOn),
                label: Text(AppLocalizations.of(context).uiCopyCsv),
              ),
              p.OutlinedButton.icon(
                onPressed: entries.isEmpty
                    ? null
                    : () => copyToClipboard(context, controller.exportJson()),
                icon: const DialIcon(Dial.dataObject),
                label: Text(AppLocalizations.of(context).uiCopyJson),
              ),
              p.TextButton.icon(
                onPressed: entries.isEmpty ? null : controller.clear,
                icon: const DialIcon(Dial.deleteSweep),
                label: Text(AppLocalizations.of(context).uiClearHistory),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.of(context).uiStorageIsBestEffortPrivateBrowsingOr,
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  static String _formatTimestamp(DateTime value) {
    String two(int number) => number.toString().padLeft(2, '0');
    return '${value.year}-${two(value.month)}-${two(value.day)} '
        '${two(value.hour)}:${two(value.minute)}';
  }
}

/// An identity, not a display string: identical expressions may have different
/// timestamps, precision or backends. The full text stays out of browser URLs.
class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry, required this.onRemove});

  final HistoryEntry entry;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final stamp = HistoryPage._formatTimestamp(entry.createdAt);
    return FlightAnchor(
      identity: entry,
      builder: (source) => Row(
        children: [
          Expanded(
            child: PressableScale(
              onTap: () => openWorkbench(
                source,
                '/history/result',
                fullscreen: (_) => _HistoryDetail(entry: entry),
              ),
              child: p.ListRow(
                padding: EdgeInsets.zero,
                minHeight: 76,
                title: Text(
                  AppLocalizations.of(context).historyTitle(entry.expression),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).mathOutput(entry.result),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        color: colors.primary,
                      ),
                    ),
                    Text(
                      '${AppLocalizations.of(context).backendTitle(entry.backend)} · $stamp',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                trailing: const DialIcon(Dial.chevronRight, size: 18),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              p.IconButton(
                tooltip: AppLocalizations.of(context).pocketCopy,
                onPressed: () => copyToClipboard(
                  context,
                  '${entry.expression} = ${entry.result}',
                ),
                icon: const DialIcon(Dial.contentCopy, size: 18),
              ),
              p.IconButton(
                tooltip: AppLocalizations.of(context).uiDeleteEntry,
                onPressed: onRemove,
                icon: const DialIcon(Dial.close, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HistoryDetail extends StatelessWidget {
  const _HistoryDetail({required this.entry});
  final HistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).uiCalculation,
      subtitle:
          '${AppLocalizations.of(context).backendTitle(entry.backend)} · ${HistoryPage._formatTimestamp(entry.createdAt)}',
      icon: Dial.history,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final data in [
            (
              AppLocalizations.of(context).expression,
              AppLocalizations.of(context).historyTitle(entry.expression),
            ),
            (
              AppLocalizations.of(context).result,
              AppLocalizations.of(context).mathOutput(entry.result),
            ),
          ]) ...[
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          data.$1,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      p.IconButton(
                        tooltip: MaterialLocalizations.of(context)
                            .copyButtonLabel,
                        onPressed: () => copyToClipboard(context, data.$2),
                        icon: const DialIcon(Dial.contentCopy),
                      ),
                    ],
                  ),
                  SelectableText(
                    data.$2,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}
