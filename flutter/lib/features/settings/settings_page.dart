import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../app/theme/design_tokens.dart';
import '../../app/theme/monet.dart';
import '../../core/history/history_repository.dart';
import '../../core/settings/app_settings.dart';
import '../../core/ui/back_layers.dart';
import '../../core/ui/expressive/expressive_widgets.dart';
import '../../core/ui/expressive/motion.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/flight.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

/// Appearance, behaviour and accessibility settings for the whole application.
///
/// Every control writes to [appSettingsProvider]; consumers read the exact
/// field they need through `select`, so changing a plot setting never rebuilds
/// the theme and vice versa.
class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  final TextEditingController _search = TextEditingController();
  bool _searching = false;
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _update(AppSettings Function(AppSettings current) transform) {
    ref.read(appSettingsProvider.notifier).update(transform);
  }

  bool _matches(String haystack) =>
      _query.isEmpty || haystack.toLowerCase().contains(_query);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(appSettingsProvider);
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    final seeds = ref.watch(monetSeedsProvider);
    final history = ref.watch(calculationHistoryProvider);
    final strings = _Strings(context);
    final search = _query;
    final showAppearance =
        search.isEmpty ||
        'appearance theme monet palette colour color contrast shape text tools '
                'glass dock 外观 主题 配色 颜色 对比 形状 文字 工具 液态玻璃 底栏'
            .contains(search);
    final showMotion =
        search.isEmpty ||
        'motion animation spring reduced 动效 动画 弹簧 减弱'.contains(search);
    final showPlot =
        search.isEmpty ||
        'plot sampling grid labels curve 3d mesh 绘图 采样 网格 标签 曲线 三维'.contains(
          search,
        );
    final showInput =
        search.isEmpty ||
        'input keyboard haptics history precision start page 输入 键盘 触感 历史 精度 启动'
            .contains(search);
    final showData =
        search.isEmpty || 'data history language 数据 历史 语言'.contains(search);
    final showAbout =
        search.isEmpty || 'about version license 关于 版本 许可'.contains(search);

    return InlineBack(
      active: _searching,
      dismiss: () => setState(() {
        _searching = false;
        _search.clear();
        _query = '';
      }),
      builder: (context, progress) => FeaturePageFrame(
        title: l10n.settings,
        icon: Dial.tune,
        subtitle: AppLocalizations.of(context)
            .uiEveryOptionAppliesImmediatelyAndIsStored,
        actions: <Widget>[
          AppTooltip(
            key: const ValueKey('settings-search'),
            message: strings.search,
            child: p.IconButton(
              onPressed: () => setState(() {
                _searching = !_searching;
                if (!_searching) {
                  _search.clear();
                  _query = '';
                }
              }),
              icon: DialIcon(_searching ? Dial.searchOff : Dial.search),
            ),
          ),
          AppTooltip(
            key: const ValueKey('settings-reset'),
            message: strings.resetAll,
            child: p.IconButton(
              onPressed: () => _confirmReset(context),
              icon: const DialIcon(Dial.restartAlt),
            ),
          ),
          const SizedBox(width: 4),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (_searching) ...<Widget>[
              Align(
                heightFactor: 1 - .75 * progress,
                child: Opacity(
                  opacity: 1 - progress,
                  child: WorkbenchField(
                    controller: _search,
                    autofocus: true,
                    onChanged: (value) =>
                        setState(() => _query = value.trim().toLowerCase()),
                    decoration: InputDecoration(
                      hintText: strings.searchHint,
                      prefixIcon: const DialIcon(Dial.search),
                      suffixIcon: _query.isEmpty
                          ? null
                          : p.IconButton(
                              onPressed: () {
                                _search.clear();
                                setState(() => _query = '');
                              },
                              icon: const DialIcon(Dial.close),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            if (_query.isEmpty) ...<Widget>[
              _PreviewCard(settings: settings),
              const SizedBox(height: 18),
            ],
            if (showAppearance) ...<Widget>[
              SectionHeader(
                title: strings.appearance,
                subtitle: strings.appearanceHint,
                icon: Dial.palette,
              ),
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (_matches(
                      '${strings.themeMode} ${strings.system}',
                    )) ...<Widget>[
                      SettingsTile(
                        icon: Dial.brightness6,
                        title: strings.themeMode,
                        subtitle: strings.themeModeHint,
                        controlGroup: true,
                        trailing: _ThemeModeToggle(
                          mode: settings.themeMode,
                          onChanged: (mode) =>
                              _update((s) => s.copyWith(themeMode: mode)),
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches('monet ${strings.dynamicColor}')) ...<Widget>[
                      SettingsSwitchTile(
                        icon: Dial.wallpaper,
                        title: strings.dynamicColor,
                        subtitle: _monetSubtitle(seeds.asData?.value),
                        value: settings.monetEnabled,
                        onChanged: (value) =>
                            _update((s) => s.copyWith(monetEnabled: value)),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches('${strings.seedPalette} palette')) ...<Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                DialIcon(
                                  Dial.colorLens,
                                  size: 22,
                                  color: scheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    strings.seedPalette,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: SeedPalette.values
                                  .map((palette) {
                                    final selected =
                                        settings.seedPalette == palette;
                                    return AppTooltip(
                                      message: _paletteLabel(palette, strings),
                                      child: PressableScale(
                                        onTap: () => _update(
                                          (s) =>
                                              s.copyWith(seedPalette: palette),
                                        ),
                                        child: AnimatedContainer(
                                          duration: tokens.scaled(
                                            const Duration(milliseconds: 200),
                                          ),
                                          width: 40,
                                          height: 40,
                                          decoration: ShapeDecoration(
                                            color: palette.seedColor,
                                            shape: selected
                                                ? const CircleBorder(
                                                    side: BorderSide(
                                                      color: Colors.white,
                                                      width: 3,
                                                    ),
                                                  )
                                                : CircleBorder(
                                                    side: BorderSide(
                                                      color:
                                                          scheme.outlineVariant,
                                                    ),
                                                  ),
                                            shadows: selected
                                                ? <BoxShadow>[
                                                    BoxShadow(
                                                      color: palette.seedColor
                                                          .withValues(
                                                            alpha: 0.4,
                                                          ),
                                                      blurRadius: 12,
                                                    ),
                                                  ]
                                                : null,
                                          ),
                                          child: selected
                                              ? const DialIcon(
                                                  Dial.check,
                                                  size: 20,
                                                  color: Colors.white,
                                                )
                                              : null,
                                        ),
                                      ),
                                    );
                                  })
                                  .toList(growable: false),
                            ),
                          ],
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches(
                      '${strings.paletteStyle} tonal vibrant',
                    )) ...<Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              strings.paletteStyle,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              strings.paletteStyleHint,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 10),
                            SettingsChoice<MonetStyle>(
                              values: MonetStyle.values,
                              selected: settings.monetStyle,
                              labelOf: (style) => _styleLabel(style, strings),
                              onSelected: (style) =>
                                  _update((s) => s.copyWith(monetStyle: style)),
                            ),
                          ],
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches(strings.contrast)) ...<Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              strings.contrast,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 10),
                            SettingsChoice<MonetContrast>(
                              values: MonetContrast.values,
                              selected: settings.monetContrast,
                              labelOf: (value) =>
                                  _contrastLabel(value, strings),
                              onSelected: (value) => _update(
                                (s) => s.copyWith(monetContrast: value),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches(strings.intensity)) ...<Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              strings.intensity,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _intensityDescription(l10n, settings.intensity),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            const SizedBox(height: 10),
                            SettingsChoice<ExpressiveIntensity>(
                              values: ExpressiveIntensity.values,
                              selected: settings.intensity,
                              labelOf: (value) =>
                                  _intensityLabel(value, strings),
                              onSelected: (value) =>
                                  _update((s) => s.copyWith(intensity: value)),
                            ),
                          ],
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    if (_matches('${strings.shapes} corner')) ...<Widget>[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              strings.shapes,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 10),
                            SettingsChoice<CornerStyle>(
                              values: CornerStyle.values,
                              selected: settings.cornerStyle,
                              labelOf: (value) => value == CornerStyle.rounded
                                  ? strings.rounded
                                  : strings.squircle,
                              iconOf: (value) => value == CornerStyle.rounded
                                  ? Dial.cropSquare
                                  : Dial.blurOn,
                              onSelected: (value) => _update(
                                (s) => s.copyWith(cornerStyle: value),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SoftDivider(indent: 12, endIndent: 12),
                    ],
                    SettingsSlider(
                      icon: Dial.formatSize,
                      title: strings.textScale,
                      subtitle: strings.textScaleHint,
                      value: settings.textScale,
                      min: 0.85,
                      max: 1.45,
                      divisions: 12,
                      valueLabel: (value) => '${(value * 100).round()}%',
                      onChanged: (value) =>
                          _update((s) => s.copyWith(textScale: value)),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    SettingsSwitchTile(
                      icon: Dial.formatBold,
                      title: strings.boldText,
                      value: settings.boldText,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(boldText: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.layers,
                      title: nextEraText(
                        context,
                        'Liquid glass dock',
                        '液态玻璃底栏',
                      ),
                      subtitle: nextEraText(
                        context,
                        'Floating bottom dock only; disabled in high contrast or reduced motion.',
                        '只作用于悬浮底栏；高对比度或减弱动效时使用实色。',
                      ),
                      value: settings.liquidGlassDock,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(liquidGlassDock: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.contrast,
                      title: strings.highContrast,
                      subtitle: strings.highContrastHint,
                      value: settings.highContrast,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(highContrast: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.touchApp,
                      title: strings.largeTargets,
                      value: settings.largeTouchTargets,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(largeTouchTargets: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.info,
                      title: strings.tooltips,
                      value: settings.showTooltips,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(showTooltips: value)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            if (showMotion) ...<Widget>[
              SectionHeader(
                title: strings.motion,
                subtitle: strings.motionHint,
                icon: Dial.animation,
              ),
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.motionSpeed,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<MotionSpeed>(
                            values: MotionSpeed.values,
                            selected: settings.motionSpeed,
                            labelOf: (value) => switch (value) {
                              MotionSpeed.calm => strings.calm,
                              MotionSpeed.standard => strings.standard,
                              MotionSpeed.brisk => strings.brisk,
                              MotionSpeed.lively => strings.lively,
                            },
                            onSelected: (value) =>
                                _update((s) => s.copyWith(motionSpeed: value)),
                          ),
                        ],
                      ),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.reduceMotion,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            strings.reduceMotionHint,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<ReduceMotionPreference>(
                            values: ReduceMotionPreference.values,
                            selected: settings.reduceMotion,
                            labelOf: (value) => switch (value) {
                              ReduceMotionPreference.system =>
                                strings.followSystem,
                              ReduceMotionPreference.reduce =>
                                strings.alwaysReduce,
                              ReduceMotionPreference.allow =>
                                strings.alwaysAllow,
                            },
                            onSelected: (value) =>
                                _update((s) => s.copyWith(reduceMotion: value)),
                          ),
                        ],
                      ),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    SettingsSwitchTile(
                      icon: Dial.draw,
                      title: strings.animatePlot,
                      subtitle: strings.animatePlotHint,
                      value: settings.animatePlotDraw,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(animatePlotDraw: value)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            if (showPlot) ...<Widget>[
              SectionHeader(
                title: strings.plot,
                subtitle: strings.plotHint,
                icon: Dial.showChart,
              ),
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.resolution,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            strings.resolutionHint,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<PlotResolution>(
                            values: PlotResolution.values,
                            selected: settings.plotResolution,
                            labelOf: (value) => switch (value) {
                              PlotResolution.adaptive => strings.adaptive,
                              PlotResolution.balanced => '2.4k',
                              PlotResolution.high => '4.8k',
                              PlotResolution.ultra => '8k',
                            },
                            onSelected: (value) => _update(
                              (s) => s.copyWith(plotResolution: value),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    SettingsSwitchTile(
                      icon: Dial.autoGraph,
                      title: strings.adaptiveSampling,
                      subtitle: strings.adaptiveSamplingHint,
                      value: settings.adaptiveSampling,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(adaptiveSampling: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.sync,
                      title: strings.autoResample,
                      subtitle: strings.autoResampleHint,
                      value: settings.autoResample,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(autoResample: value)),
                    ),
                    SettingsSlider(
                      icon: Dial.lineWeight,
                      title: strings.curveThickness,
                      value: settings.curveThickness,
                      min: 1,
                      max: 5,
                      divisions: 20,
                      valueLabel: (value) => '${value.toStringAsFixed(1)} px',
                      onChanged: (value) =>
                          _update((s) => s.copyWith(curveThickness: value)),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    SettingsSwitchTile(
                      icon: Dial.gridOn,
                      title: strings.grid,
                      value: settings.showGrid,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(showGrid: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.numbers,
                      title: strings.axisLabels,
                      value: settings.showAxisLabels,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(showAxisLabels: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.adsClick,
                      title: strings.tapToMark,
                      value: settings.tapToMark,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(tapToMark: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.zoomInMap,
                      title: strings.doubleTapZoom,
                      value: settings.doubleTapZoom,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(doubleTapZoom: value)),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.plotBackground,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<PlotBackgroundStyle>(
                            values: PlotBackgroundStyle.values,
                            selected: settings.plotBackground,
                            labelOf: (value) => switch (value) {
                              PlotBackgroundStyle.surface => strings.surface,
                              PlotBackgroundStyle.container =>
                                strings.container,
                              PlotBackgroundStyle.contrast =>
                                strings.contrastOption,
                            },
                            onSelected: (value) => _update(
                              (s) => s.copyWith(plotBackground: value),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.meshDensity,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<MeshDensity>(
                            values: MeshDensity.values,
                            selected: settings.meshDensity,
                            labelOf: (value) => switch (value) {
                              MeshDensity.low => strings.low,
                              MeshDensity.medium => strings.medium,
                              MeshDensity.high => strings.high,
                            },
                            onSelected: (value) =>
                                _update((s) => s.copyWith(meshDensity: value)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            if (showInput) ...<Widget>[
              SectionHeader(
                title: strings.input,
                subtitle: strings.inputHint,
                icon: Dial.tune,
              ),
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.quickPanel,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            strings.quickPanelHint,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<QuickPanelLayout>(
                            values: QuickPanelLayout.values,
                            selected: settings.quickPanelLayout,
                            labelOf: (value) => switch (value) {
                              QuickPanelLayout.automatic => strings.automatic,
                              QuickPanelLayout.bottomSheet => strings.sheet,
                              QuickPanelLayout.sidePanel => strings.sidePanel,
                              QuickPanelLayout.dialog => strings.dialog,
                            },
                            onSelected: (value) => _update(
                              (s) => s.copyWith(quickPanelLayout: value),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    SettingsSwitchTile(
                      icon: Dial.vibration,
                      title: strings.haptics,
                      value: settings.haptics,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(haptics: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.keyboardReturn,
                      title: strings.autoEvaluate,
                      subtitle: strings.autoEvaluateHint,
                      value: settings.autoEvaluate,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(autoEvaluate: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.keyboardCommandKey,
                      title: strings.shortcuts,
                      value: settings.keyboardShortcuts,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(keyboardShortcuts: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.cleaningServices,
                      title: strings.confirmReset,
                      value: settings.confirmReset,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(confirmReset: value)),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.functions,
                      title: strings.precision,
                      subtitle: strings.precisionHint,
                      value: settings.numberPrecision != NumberPrecision.auto,
                      onChanged: (value) => _update(
                        (s) => s.copyWith(
                          numberPrecision: value
                              ? NumberPrecision.ten
                              : NumberPrecision.auto,
                        ),
                      ),
                    ),
                    if (settings.numberPrecision != NumberPrecision.auto)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                        child: SettingsChoice<NumberPrecision>(
                          values: <NumberPrecision>[
                            NumberPrecision.six,
                            NumberPrecision.eight,
                            NumberPrecision.ten,
                            NumberPrecision.twelve,
                          ],
                          selected: settings.numberPrecision,
                          labelOf: (value) =>
                              '${value.digits} ${strings.digits}',
                          onSelected: (value) => _update(
                            (s) => s.copyWith(numberPrecision: value),
                          ),
                        ),
                      ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.startPage,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<StartPage>(
                            values: StartPage.values,
                            selected: settings.startPage,
                            labelOf: (value) => switch (value) {
                              StartPage.home => strings.home,
                              StartPage.plotting => strings.plotting,
                              StartPage.history => strings.history,
                              StartPage.calculator => AppLocalizations.of(
                                context,
                              ).pocket,
                            },
                            onSelected: (value) =>
                                _update((s) => s.copyWith(startPage: value)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            if (showData) ...<Widget>[
              SectionHeader(
                title: strings.data,
                subtitle: strings.dataHint,
                icon: Dial.storage,
              ),
              AppCard(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.historyLimit,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<int>(
                            values: const <int>[25, 50, 100, 200],
                            selected: settings.historyLimit,
                            labelOf: (value) => '$value',
                            onSelected: (value) =>
                                _update((s) => s.copyWith(historyLimit: value)),
                          ),
                        ],
                      ),
                    ),
                    SettingsSwitchTile(
                      icon: Dial.bookmarkAdd,
                      title: strings.autoSaveHistory,
                      value: settings.autoSaveHistory,
                      onChanged: (value) =>
                          _update((s) => s.copyWith(autoSaveHistory: value)),
                    ),
                    SettingsActionTile(
                      icon: Dial.deleteSweep,
                      title: strings.clearHistory,
                      subtitle: strings.historyCount(history.length),
                      onTap: () async {
                        if (history.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.pocketNoHistory)),
                          );
                          return;
                        }
                        final clear =
                            !settings.confirmReset ||
                            await confirmWorkbench(
                              context,
                              title: l10n.tapeClear,
                              message: l10n.historyDeletePrompt(history.length),
                              accept: strings.clearHistory,
                            );
                        if (clear && mounted) {
                          ref.read(calculationHistoryProvider.notifier).clear();
                        }
                      },
                    ),
                    const SoftDivider(indent: 12, endIndent: 12),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            strings.language,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          SettingsChoice<AppLocale>(
                            values: AppLocale.values,
                            selected: settings.locale,
                            labelOf: (value) => switch (value) {
                              AppLocale.system => strings.followSystem,
                              AppLocale.english => 'English',
                              AppLocale.simplifiedChinese => '简体中文',
                            },
                            onSelected: (value) =>
                                _update((s) => s.copyWith(locale: value)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],
            if (showAbout) ...<Widget>[
              SectionHeader(title: strings.about, icon: Dial.info),
              ModuleLink(
                key: const ValueKey('settings-about'),
                path: '/settings/about',
                child: AppCard(
                  padding: const EdgeInsets.all(8),
                  child: SettingsTile(
                    icon: Dial.calculate,
                    title: l10n.appTitle,
                    subtitle: l10n.aboutTagline,
                    trailing: const DialIcon(Dial.chevronRight),
                  ),
                ),
              ),
            ],
            if (_query.isNotEmpty &&
                !showAppearance &&
                !showMotion &&
                !showPlot &&
                !showInput &&
                !showData &&
                !showAbout)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 48),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    DialIcon(
                      Dial.searchOff,
                      size: 48,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    Text(strings.noResults),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _monetSubtitle(MonetSeeds? seeds) {
    final strings = _Strings(context);
    if (!ref.read(appSettingsProvider).monetEnabled) {
      return strings.monetOffHint;
    }
    return switch (seeds?.source) {
      MonetSource.wallpaper => strings.monetWallpaper,
      MonetSource.accent => strings.monetAccent,
      MonetSource.seed => strings.monetFallback,
      null => strings.monetLoading,
    };
  }

  Future<void> _confirmReset(BuildContext context) async {
    final strings = _Strings(context);
    final confirmed = await confirmWorkbench(
      context,
      title: strings.resetAll,
      message: strings.resetConfirm,
      accept: strings.resetAll,
    );
    if (confirmed && mounted) {
      ref.read(appSettingsProvider.notifier).resetToDefaults();
      _search.clear();
      setState(() => _query = '');
    }
  }

  String _paletteLabel(SeedPalette palette, _Strings strings) =>
      switch (palette) {
        SeedPalette.indigo => strings.indigo,
        SeedPalette.teal => strings.teal,
        SeedPalette.green => strings.green,
        SeedPalette.amber => strings.amber,
        SeedPalette.rose => strings.rose,
        SeedPalette.violet => strings.violet,
        SeedPalette.cyan => strings.cyan,
        SeedPalette.slate => strings.slate,
      };

  String _styleLabel(MonetStyle style, _Strings strings) => switch (style) {
    MonetStyle.tonalSpot => strings.tonalSpot,
    MonetStyle.vibrant => strings.vibrant,
    MonetStyle.expressive => strings.expressive,
    MonetStyle.neutral => strings.neutral,
    MonetStyle.monochrome => strings.monochrome,
  };

  String _contrastLabel(MonetContrast contrast, _Strings strings) =>
      switch (contrast) {
        MonetContrast.standard => strings.standard,
        MonetContrast.medium => strings.medium,
        MonetContrast.high => strings.high,
      };

  String _intensityLabel(ExpressiveIntensity value, _Strings strings) =>
      switch (value) {
        ExpressiveIntensity.foundational => strings.foundational,
        ExpressiveIntensity.excellent => strings.excellent,
        ExpressiveIntensity.transformative => strings.transformative,
      };

  String _intensityDescription(
    AppLocalizations l10n,
    ExpressiveIntensity intensity,
  ) {
    return switch (intensity) {
      ExpressiveIntensity.foundational => l10n.intensityFoundationalDescription,
      ExpressiveIntensity.excellent => l10n.intensityExcellentDescription,
      ExpressiveIntensity.transformative =>
        l10n.intensityTransformativeDescription,
    };
  }
}

/// Live preview of the current choices; it updates with the theme so users can
/// judge a palette before leaving the page.
class _PreviewCard extends StatelessWidget {
  const _PreviewCard({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tokens = SuperCalcDesignTokens.of(context);
    final strings = _Strings(context);
    return AppCard(
      padding: const EdgeInsets.all(0),
      gradient: <Color>[scheme.primaryContainer, scheme.tertiaryContainer],
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 48,
                  height: 48,
                  decoration: ShapeDecoration(
                    color: scheme.surface.withValues(alpha: 0.55),
                    shape: tokens.keyShape(),
                  ),
                  child: DialIcon(Dial.calculate, color: scheme.primary),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        strings.previewTitle,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: scheme.onPrimaryContainer,
                            ),
                      ),
                      Text(
                        strings.previewBody,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimaryContainer.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                StatusPill(
                  label: settings.monetEnabled
                      ? strings.dynamicOn
                      : strings.dynamicOff,
                  color: scheme.onPrimaryContainer,
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                p.FilledButton.icon(
                  onPressed: () {},
                  icon: const DialIcon(Dial.showChart),
                  label: Text(strings.sampleAction),
                ),
                p.OutlinedButton(
                  onPressed: () {},
                  child: Text(strings.sampleSecondary),
                ),
                p.Chip(
                  label: strings.sampleChip,
                  selected: true,
                  onPressed: () {},
                ),
                p.Switch(value: true, onChanged: (_) {}),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              strings.motionNote(settings.motionSpeed.scale),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: scheme.onPrimaryContainer.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeModeToggle extends StatelessWidget {
  const _ThemeModeToggle({required this.mode, required this.onChanged});

  final AppThemeMode mode;
  final ValueChanged<AppThemeMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final strings = _Strings(context);
    return Wrap(
      alignment: WrapAlignment.end,
      children: [
        for (final (value, icon, hint) in [
          (AppThemeMode.system, Dial.brightnessAuto, strings.followSystem),
          (AppThemeMode.light, Dial.lightMode, strings.light),
          (AppThemeMode.dark, Dial.darkMode, strings.dark),
        ])
          p.IconButton(
            style: p.ButtonStyle.from(
              backgroundColor: value == mode
                  ? p.ColorScheme.of(context).primaryContainer
                  : null,
            ),
            isSelected: value == mode,
            tooltip: hint,
            icon: DialIcon(icon),
            onPressed: () => onChanged(value),
          ),
      ],
    );
  }
}

/// Bilingual strings for the settings surface. Keeping them next to the widgets
/// avoids a 200-key ARB migration for copy that only this page uses.
class _Strings {
  _Strings(this.context);

  final BuildContext context;

  String get appearance => AppLocalizations.of(context).appearance;
  String get appearanceHint =>
      AppLocalizations.of(context).prefColorShapeAndTypeForTheWhole;
  String get theme => AppLocalizations.of(context).themeMode;
  String get themeMode => AppLocalizations.of(context).prefThemeMode;
  String get themeModeHint =>
      AppLocalizations.of(context).prefFollowTheSystemOrPinLightDark;
  String get system => AppLocalizations.of(context).prefSystem;
  String get light => AppLocalizations.of(context).themeLight;
  String get dark => AppLocalizations.of(context).themeDark;
  String get dynamicColor =>
      AppLocalizations.of(context).prefMaterialYouDynamicColor;
  String get monetOffHint =>
      AppLocalizations.of(context).prefOffUsingTheSeedPalette;
  String get monetWallpaper =>
      AppLocalizations.of(context).prefWallpaperPaletteDetectedAndroid12;
  String get monetAccent =>
      AppLocalizations.of(context).prefUsingTheSystemAccentColor;
  String get monetFallback =>
      AppLocalizations.of(context).prefNoSystemPaletteHereUsingTheSeed;
  String get monetLoading =>
      AppLocalizations.of(context).prefReadingSystemColors;
  String get seedPalette => AppLocalizations.of(context).prefSeedPalette;
  String get paletteStyle => AppLocalizations.of(context).prefPaletteStyle;
  String get paletteStyleHint =>
      AppLocalizations.of(context).prefAffectsHueSpreadAndContainerChroma;
  String get contrast => AppLocalizations.of(context).prefTonalContrast;
  String get intensity => AppLocalizations.of(context).prefExpressiveIntensity;
  String get shapes => AppLocalizations.of(context).prefCornerShape;
  String get rounded => AppLocalizations.of(context).prefRounded;
  String get squircle => AppLocalizations.of(context).prefSquircle;
  String get textScale => AppLocalizations.of(context).prefTextSize;
  String get textScaleHint =>
      AppLocalizations.of(context).prefScalesOnTopOfTheSystemSetting;
  String get boldText => AppLocalizations.of(context).prefBolderText;
  String get highContrast => AppLocalizations.of(context).prefHighContrast;
  String get highContrastHint =>
      AppLocalizations.of(context).prefUsesTheStrongestAccessiblePalette;
  String get largeTargets =>
      AppLocalizations.of(context).prefLargerTouchTargets;
  String get tooltips => AppLocalizations.of(context).prefTooltips;

  String get motion => AppLocalizations.of(context).prefMotion;
  String get motionHint =>
      AppLocalizations.of(context).prefSpringsPageTransitionsAndPlotAnimation;
  String get motionSpeed => AppLocalizations.of(context).prefMotionSpeed;
  String get calm => AppLocalizations.of(context).prefCalm;
  String get standard => AppLocalizations.of(context).prefStandard;
  String get brisk => AppLocalizations.of(context).prefBrisk;
  String get lively => AppLocalizations.of(context).prefLively;
  String get reduceMotion => AppLocalizations.of(context).prefReduceMotion;
  String get reduceMotionHint =>
      AppLocalizations.of(context).prefOverridesAndroidIosDesktopSettings;
  String get alwaysReduce => AppLocalizations.of(context).prefAlways;
  String get alwaysAllow => AppLocalizations.of(context).prefNever;
  String get followSystem => AppLocalizations.of(context).themeSystem;
  String get animatePlot => AppLocalizations.of(context).prefAnimatePlotDrawing;
  String get animatePlotHint =>
      AppLocalizations.of(context).prefCurvesAreDrawnInWhenAResult;

  String get plot => AppLocalizations.of(context).plotting;
  String get plotHint =>
      AppLocalizations.of(context).prefSamplingCurveStyleAndMeshQuality;
  String get resolution => AppLocalizations.of(context).prefSamplingBudget;
  String get resolutionHint =>
      AppLocalizations.of(context).prefHigherBudgetsResolveFastOscillations;
  String get adaptive => AppLocalizations.of(context).prefAdaptive;
  String get adaptiveSampling =>
      AppLocalizations.of(context).prefCurvatureAwareSampling;
  String get adaptiveSamplingHint =>
      AppLocalizations.of(context).prefAddsSamplesWhereTheCurveBendsOr;
  String get autoResample =>
      AppLocalizations.of(context).prefResampleWhilePanning;
  String get autoResampleHint =>
      AppLocalizations.of(context).prefKeepsTheWholeCurveVisibleAfterZooming;
  String get curveThickness => AppLocalizations.of(context).prefCurveThickness;
  String get grid => AppLocalizations.of(context).prefShowGrid;
  String get axisLabels => AppLocalizations.of(context).prefShowAxisLabels;
  String get tapToMark => AppLocalizations.of(context).prefTapToPlaceAMarker;
  String get doubleTapZoom => AppLocalizations.of(context).prefDoubleTapToZoom;
  String get plotBackground => AppLocalizations.of(context).prefPlotBackground;
  String get surface => AppLocalizations.of(context).prefSurface;
  String get container => AppLocalizations.of(context).prefContainer;
  String get contrastOption => AppLocalizations.of(context).prefHighContrast1;
  String get meshDensity => AppLocalizations.of(context).pref3dMeshDensity;
  String get low => AppLocalizations.of(context).prefLow;
  String get medium => AppLocalizations.of(context).prefMedium;
  String get high => AppLocalizations.of(context).prefHigh;

  String get input => AppLocalizations.of(context).prefInputBehaviour;
  String get inputHint =>
      AppLocalizations.of(context).prefQuickInputKeyboardAndHistory;
  String get quickPanel => AppLocalizations.of(context).prefQuickInputLayout;
  String get quickPanelHint =>
      AppLocalizations.of(context).prefAutomaticAdaptsToTheWindowSize;
  String get automatic => AppLocalizations.of(context).prefAutomatic;
  String get sheet => AppLocalizations.of(context).prefBottomSheet;
  String get sidePanel => AppLocalizations.of(context).prefSidePanel;
  String get dialog => AppLocalizations.of(context).prefDialog;
  String get haptics => AppLocalizations.of(context).prefHapticFeedback;
  String get autoEvaluate =>
      AppLocalizations.of(context).prefEvaluateWhileTyping;
  String get autoEvaluateHint =>
      AppLocalizations.of(context).prefDebouncedCheaperResultsAppearInstantly;
  String get shortcuts => AppLocalizations.of(context).pocketKeys;
  String get confirmReset =>
      AppLocalizations.of(context).prefConfirmDestructiveActions;
  String get precision => AppLocalizations.of(context).prefFixedResultPrecision;
  String get precisionHint =>
      AppLocalizations.of(context).prefOffKeepsAdaptiveSignificantDigits;
  String get digits => AppLocalizations.of(context).prefDigits;
  String get startPage => AppLocalizations.of(context).prefStartPage;
  String get home => AppLocalizations.of(context).prefHome;
  String get plotting => AppLocalizations.of(context).plotting;
  String get history => AppLocalizations.of(context).prefHistory;

  String get data => AppLocalizations.of(context).prefDataLanguage;
  String get dataHint =>
      AppLocalizations.of(context).prefHistorySizeStorageAndLocale;
  String get historyLimit =>
      AppLocalizations.of(context).prefHistoryEntriesKept;
  String get autoSaveHistory =>
      AppLocalizations.of(context).prefSaveCalculationsAutomatically;
  String get clearHistory => AppLocalizations.of(context).uiClearHistory;
  String historyCount(int count) =>
      AppLocalizations.of(context).prefCountText(count);
  String get language => AppLocalizations.of(context).prefLanguage;

  String get about => AppLocalizations.of(context).about;
  String get search => AppLocalizations.of(context).prefSearchSettings;
  String get searchHint => AppLocalizations.of(context).prefSearchSettings1;
  String get resetAll => AppLocalizations.of(context).prefResetAllSettings;
  String get resetConfirm =>
      AppLocalizations.of(context).prefThemePlotMotionAndInputPreferencesReturn;
  String get noResults =>
      AppLocalizations.of(context).prefNoSettingsMatchThatSearch;

  String get previewTitle => AppLocalizations.of(context).prefLivePreview;
  String get previewBody =>
      AppLocalizations.of(context).prefThisCardUsesTheSameComponentsAs;
  String get sampleAction => AppLocalizations.of(context).prefPrimary;
  String get sampleSecondary => AppLocalizations.of(context).prefSecondary;
  String get sampleChip => AppLocalizations.of(context).prefSelectedChip;
  String get dynamicOn => AppLocalizations.of(context).prefDynamic;
  String get dynamicOff => AppLocalizations.of(context).prefSeed;
  String motionNote(double scale) =>
      AppLocalizations.of(context).prefMotionNote(scale.toStringAsFixed(2));

  String get indigo => AppLocalizations.of(context).prefIndigo;
  String get teal => AppLocalizations.of(context).prefTeal;
  String get green => AppLocalizations.of(context).prefGreen;
  String get amber => AppLocalizations.of(context).prefAmber;
  String get rose => AppLocalizations.of(context).prefRose;
  String get violet => AppLocalizations.of(context).prefViolet;
  String get cyan => AppLocalizations.of(context).prefCyan;
  String get slate => AppLocalizations.of(context).prefSlate;
  String get tonalSpot => AppLocalizations.of(context).prefTonalSpot;
  String get vibrant => AppLocalizations.of(context).prefVibrant;
  String get expressive => AppLocalizations.of(context).prefExpressive;
  String get neutral => AppLocalizations.of(context).prefNeutral;
  String get monochrome => AppLocalizations.of(context).prefMonochrome;
  String get foundational => AppLocalizations.of(context).intensityFoundational;
  String get excellent => AppLocalizations.of(context).intensityExcellent;
  String get transformative =>
      AppLocalizations.of(context).intensityTransformative;
}
