import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/plot/interactive_plot_view.dart';
import '../../core/plot/mixed_plot.dart';
import '../../core/plot/plot_point.dart';
import '../../core/plot/plot_viewport.dart';
import '../../core/ui/dial.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';

class MixedPlotPanel extends StatefulWidget {
  const MixedPlotPanel({super.key, required this.session});
  final MixedPlotSession session;
  @override
  State<MixedPlotPanel> createState() => _MixedPlotPanelState();
}

class _LayerInput {
  _LayerInput(String initial) : text = TextEditingController(text: initial);
  final TextEditingController text;
  MixedKind kind = MixedKind.auto;
  bool shown = true;
  MixedLayer? result;
  String? error;
  (String, MixedKind, PlotViewport?)? lastSample;
}

/// Drafts outlive the active mode without leaving a hidden input subtree
/// attached to the desktop accessibility tree.
class MixedPlotSession {
  static const examples = [
    'y = sin(x)',
    'x^2 + y^2 = 9',
    'x^2/16 + y^2/4 = 1',
    'y = x^2/4 - 2',
    'x^2/4 - y^2/9 = 1',
    '(3*cos(t), 2*sin(t))',
    'r = 2*cos(3*theta)',
    '(2, 1)',
    'z = sin(x)*cos(y)',
    'vector(-y, x)',
    'slope(x-y)',
  ];
  final _layers = examples.take(3).map(_LayerInput.new).toList();
  PlotViewport viewport = PlotViewport.initial;

  void dispose() {
    for (final layer in _layers) {
      layer.text.dispose();
    }
  }
}

class _MixedPlotPanelState extends State<MixedPlotPanel> {
  List<_LayerInput> get _layers => widget.session._layers;
  final _view = GlobalKey<InteractivePlotViewState>();
  PlotViewport get _range => widget.session.viewport;
  set _range(PlotViewport value) => widget.session.viewport = value;
  Timer? _pending;
  List<PlotPoint> _curves = const [];
  List<PlotPoint> _points = const [];

  @override
  void initState() {
    super.initState();
    _sample();
  }

  @override
  void dispose() {
    _pending?.cancel();
    _fullRefresh.dispose();
    super.dispose();
  }

  void _schedule() {
    _pending?.cancel();
    _pending = Timer(const Duration(milliseconds: 190), () {
      if (mounted) _sample();
    });
  }

  void _sample() {
    _pending?.cancel();
    setState(() {
      for (final layer in _layers) {
        final source = layer.text.text.trim();
        final kind = layer.result?.kind;
        final dependsOnViewport =
            kind == null ||
            kind == MixedKind.function ||
            kind == MixedKind.implicit ||
            kind == MixedKind.contour ||
            kind == MixedKind.direction ||
            kind == MixedKind.vector;
        final key = (source, layer.kind, dependsOnViewport ? _range : null);
        if (layer.lastSample == key) continue;
        layer.lastSample = key;
        layer.result = null;
        layer.error = null;
        if (source.isEmpty) continue;
        try {
          layer.result = sampleMixedLayer(source, _range, forced: layer.kind);
        } on FormatException catch (error) {
          layer.error = error.message;
        }
      }
      _merge();
    });
  }

  void _merge() {
    final curves = <PlotPoint>[];
    final points = <PlotPoint>[];
    for (final layer in _layers) {
      final result = layer.result;
      if (layer.shown && result != null) {
        if (result.kind == MixedKind.point) {
          points.addAll(result.points);
        } else {
          curves.addAll(result.points);
        }
      }
      // Always preserve the layer color when another layer is hidden.
      curves.add(const PlotPoint(double.infinity, double.infinity));
    }
    _curves = curves;
    _points = points;
  }

  String _label(MixedKind kind) => switch (kind) {
    MixedKind.auto => nextEraText(context, 'Auto', '自动识别'),
    MixedKind.function => nextEraText(context, 'Explicit', '显函数'),
    MixedKind.implicit => nextEraText(context, 'Implicit', '隐式方程'),
    MixedKind.parametric => nextEraText(context, 'Parametric', '参数方程'),
    MixedKind.polar => nextEraText(context, 'Polar', '极坐标'),
    MixedKind.point => nextEraText(context, 'Point', '坐标点'),
    MixedKind.contour => nextEraText(context, 'Contour', '等高线'),
    MixedKind.direction => nextEraText(context, 'Direction', '方向场'),
    MixedKind.vector => nextEraText(context, 'Vector', '向量场'),
  };

  Widget _chart({
    required bool full,
    GlobalKey<InteractivePlotViewState>? key,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return InteractivePlotView(
      key: key,
      points: _curves,
      markedPoints: _points,
      mode: 'mixed',
      scheme: scheme,
      reduceMotion: MediaQuery.disableAnimationsOf(context),
      animateDraw: false,
      haptics: false,
      tapToMark: false,
      lockAspect: true,
      scrollZoom: full,
      initialViewport: _range,
      onViewportChanged: (range) {
        if (!range.isValid || range == _range) return;
        _range = range;
        _schedule();
      },
    );
  }

  Future<void> _fullscreen() async {
    final fullView = GlobalKey<InteractivePlotViewState>();
    final current = _view.currentState?.viewport;
    if (current != null) _range = current;
    await showDialog<void>(
      context: context,
      useSafeArea: false,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: true,
            title: Text(nextEraText(context, 'Mixed plot', '大杂烩绘图')),
            actions: [
              p.IconButton(
                icon: const DialIcon(Dial.centerFocusStrong),
                tooltip: nextEraText(context, 'Reset view', '重置视图'),
                onPressed: () => fullView.currentState?.resetView(),
              ),
              p.IconButton(
                icon: const DialIcon(Dial.close),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: ListenableBuilder(
              listenable: _fullRefresh,
              builder: (_, _) => _chart(full: true, key: fullView),
            ),
          ),
        ),
      ),
    );
    if (!mounted) return;
    _view.currentState?.setViewport(_range);
  }

  final _fullRefresh = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    // Repaint any open chart with the same samples without recreating its camera.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _fullRefresh.value++;
    });
    final height = (MediaQuery.sizeOf(context).height * .45)
        .clamp(210.0, 620.0)
        .toDouble();
    return FeatureCard(
      title: nextEraText(context, 'Unified graphing workbench', '大杂烩绘图工作台'),
      icon: Dial.multilineChart,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            nextEraText(
              context,
              'Overlay y=f(x), implicit equations, pairs in t, r in theta, points, z contours, vector(P,Q) and slope(F). Ctrl/Cmd + wheel zooms this chart.',
              '同图叠加显函数、隐式方程、参数曲线、极坐标、点、z 等高线、向量场及方向场。按住 Ctrl 或 Cmd 滚轮缩放。',
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: height,
            child: _chart(full: false, key: _view),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              p.FilledButton(
                onPressed: _layers.length >= 12
                    ? null
                    : () => setState(() => _layers.add(_LayerInput(''))),
                child: Text(nextEraText(context, 'Add layer', '添加图层')),
              ),
              p.OutlinedButton(
                onPressed: () => setState(() {
                  for (final layer in _layers) {
                    layer.shown = true;
                  }
                  _merge();
                }),
                child: Text(nextEraText(context, 'Show all', '全部显示')),
              ),
              p.OutlinedButton(
                onPressed: _fullscreen,
                child: Text(nextEraText(context, 'Fullscreen', '全屏')),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final entry
                  in MixedPlotSession.examples.skip(1).toList().asMap().entries)
                p.OutlinedButton(
                  onPressed: _layers.length >= 12
                      ? null
                      : () {
                          _layers.add(_LayerInput(entry.value));
                          _sample();
                        },
                  child: Text(
                    [
                      nextEraText(context, 'Circle', '圆'),
                      nextEraText(context, 'Ellipse', '椭圆'),
                      nextEraText(context, 'Parabola', '抛物线'),
                      nextEraText(context, 'Hyperbola', '双曲线'),
                      nextEraText(context, 'Parametric', '参数方程'),
                      nextEraText(context, 'Polar', '极坐标'),
                      nextEraText(context, 'Point', '点'),
                      nextEraText(context, 'Contour', '等高线'),
                      nextEraText(context, 'Vector', '向量场'),
                      nextEraText(context, 'Direction', '方向场'),
                    ][entry.key],
                  ),
                ),
            ],
          ),
          for (final entry in _layers.asMap().entries)
            Padding(
              key: ObjectKey(entry.value),
              padding: const EdgeInsets.only(top: 12),
              child: _editor(entry.key, entry.value),
            ),
        ],
      ),
    );
  }

  Widget _editor(int index, _LayerInput layer) {
    final label = nextEraText(context, 'Layer ${index + 1}', '图层 ${index + 1}');
    final status = layer.result;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WorkbenchField(
          controller: layer.text,
          onChanged: (_) => _schedule(),
          decoration: InputDecoration(
            labelText: label,
            hintText: 'x^2 + y^2 = 9',
            errorText: layer.error == null
                ? null
                : nextEraText(
                    context,
                    'Check the expression or selected type: ${layer.error}',
                    '检查表达式或所选类型：${layer.error}',
                  ),
            helperText: status == null
                ? null
                : status.points.isEmpty
                ? nextEraText(context, 'No curve in view', '当前视域内没有曲线')
                : _label(status.kind),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 154,
              child: WorkbenchChoice<MixedKind>(
                initialValue: layer.kind,
                decoration: InputDecoration(
                  labelText: nextEraText(context, 'Type', '图形类型'),
                ),
                items: [
                  for (final kind in MixedKind.values)
                    WorkbenchOption(value: kind, child: Text(_label(kind))),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  layer.kind = value;
                  _sample();
                },
              ),
            ),
            p.OutlinedButton(
              onPressed: () => setState(() {
                layer.shown = !layer.shown;
                _merge();
              }),
              child: Text(
                layer.shown
                    ? nextEraText(context, 'Hide', '隐藏')
                    : nextEraText(context, 'Show', '显示'),
              ),
            ),
            p.IconButton(
              tooltip: nextEraText(context, 'Remove layer', '删除图层'),
              icon: const DialIcon(Dial.close),
              onPressed: () {
                _layers.remove(layer);
                WidgetsBinding.instance.addPostFrameCallback(
                  (_) => layer.text.dispose(),
                );
                _sample();
              },
            ),
          ],
        ),
      ],
    );
  }
}
