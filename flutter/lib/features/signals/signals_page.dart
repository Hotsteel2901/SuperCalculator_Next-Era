import '../../core/ui/dial.dart';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/history/history_repository.dart';
import '../../core/plot/plot_point.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class SignalsPage extends ConsumerStatefulWidget {
  const SignalsPage({super.key});

  @override
  ConsumerState<SignalsPage> createState() => _SignalsPageState();
}

class _SignalsPageState extends ConsumerState<SignalsPage> {
  final _expression = TextEditingController(
    text: 'sin(2*pi*5*x) + 0.5*sin(2*pi*12*x)',
  );
  final _start = TextEditingController(text: '0');
  final _end = TextEditingController(text: '1');
  final _samples = TextEditingController(text: '1024');
  final _kernel = TextEditingController(text: '1, 0.5, 0.25');
  List<PlotPoint> _spectrum = const <PlotPoint>[];
  String? _result;
  String? _spectrumCsv;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _expression.dispose();
    _start.dispose();
    _end.dispose();
    _samples.dispose();
    _kernel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FeaturePageFrame(
      title: AppLocalizations.of(context).signals,
      icon: Dial.graphicEq,
      subtitle: AppLocalizations.of(context).uiUseARadix2FftForFast,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiSpectrumAnalyzer,
            icon: Dial.equalizer,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _expression,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiSignalFT,
                    helperText: AppLocalizations.of(context)
                        .uiUseXAsTheTimeVariable,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    _field(_start, AppLocalizations.of(context).uiStart),
                    _field(_end, AppLocalizations.of(context).uiEnd),
                    _field(_samples, AppLocalizations.of(context).uiSamples),
                  ],
                ),
                p.FilledButton.icon(
                  onPressed: _busy ? null : _analyze,
                  icon: const DialIcon(Dial.waves),
                  label: Text(AppLocalizations.of(context).uiAnalyzeSpectrum),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FeatureCard(
            title: AppLocalizations.of(context).uiDiscreteConvolution,
            icon: Dial.mergeType,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _kernel,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiKernelValues,
                    helperText: AppLocalizations.of(context)
                        .uiCommaOrSpaceSeparated,
                  ),
                ),
                const SizedBox(height: 12),
                p.OutlinedButton.icon(
                  onPressed: _busy ? null : _convolve,
                  icon: const DialIcon(Dial.filterAlt),
                  label: Text(
                    AppLocalizations.of(context).uiConvolveSampledSignal,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ResultCard(
            value:
                _result ?? AppLocalizations.of(context).uiNoSpectrumComputedYet,
            error: _error,
          ),
          if (_busy) ...<Widget>[
            const SizedBox(height: 12),
            const p.LinearProgressIndicator(),
          ],
          if (_spectrum.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: p.OutlinedButton.icon(
                onPressed: _spectrumCsv == null
                    ? null
                    : () async {
                        await Clipboard.setData(
                          ClipboardData(text: _spectrumCsv!),
                        );
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                AppLocalizations.of(context).uiCsvCopied,
                              ),
                            ),
                          );
                        }
                      },
                icon: const DialIcon(Dial.copy),
                label: Text(AppLocalizations.of(context).uiCopySpectrumCsv),
              ),
            ),
            const SizedBox(height: 8),
            FeatureCard(
              title: AppLocalizations.of(context).uiAmplitudeSpectrum,
              icon: Dial.showChart,
              child: ExpandableChart(
                title: AppLocalizations.of(context).uiAmplitudeSpectrum,
                semanticsLabel: AppLocalizations.of(context)
                    .spectrumBins(_spectrum.length),
                painter: LineSeriesPainter(
                  series: <List<PlotPoint>>[_spectrum],
                  scheme: Theme.of(context).colorScheme,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return WorkbenchField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
    );
  }

  Future<void> _convolve() async {
    final kernel = _kernel.text
        .split(RegExp(r'[,;\s]+'))
        .where((value) => value.isNotEmpty)
        .map(double.tryParse)
        .toList();
    if (kernel.any((value) => value == null)) {
      setState(
        () => _error = AppLocalizations.of(context).uiKernelValuesMustBeNumeric,
      );
      return;
    }
    final start = parseMathNumber(_start.text);
    final end = parseMathNumber(_end.text);
    final samples = int.tryParse(_samples.text.trim());
    if (start == null ||
        end == null ||
        samples == null ||
        samples < 2 ||
        !start.isFinite ||
        !end.isFinite ||
        end <= start) {
      setState(
        () =>
            _error = AppLocalizations.of(context)
                .uiEnterAValidSignalIntervalFirst,
      );
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final sampleCount = samples.clamp(2, 4096).toInt();
      final backend = ref.read(calcBackendProvider);
      final xs = List<double>.generate(
        sampleCount,
        (index) => start + (end - start) * index / (sampleCount - 1),
      );
      final values = await backend.evaluateArray(_expression.text, xs);
      if (values.length != xs.length || values.any((value) => value == null)) {
        throw const FormatException(
          'The signal contains a non-finite sample; convolution was cancelled.',
        );
      }
      final signal = values.cast<double>().toList(growable: false);
      final kernelValues = kernel.whereType<double>().toList(growable: false);
      if (kernelValues.isEmpty) {
        throw const FormatException('请至少输入一个卷积核数值。');
      }
      final result = await backend.convolution(signal, kernelValues);
      if (!mounted) return;
      final preview = result
          .take(8)
          .map((value) => value.toStringAsPrecision(8))
          .join(', ');
      final convolutionText = AppLocalizations.of(context)
          .convolutionLength(result.length, preview);
      setState(() {
        _busy = false;
        _result = convolutionText;
        _error = null;
      });
      recordCalculationHistory(
        ref,
        expression: 'convolution: ${_expression.text}',
        result: convolutionText,
        backend: backend.name,
      );
    } on FormatException catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    }
  }

  Future<void> _analyze() async {
    final start = parseMathNumber(_start.text);
    final end = parseMathNumber(_end.text);
    final samples = int.tryParse(_samples.text.trim());
    if (start == null ||
        end == null ||
        samples == null ||
        samples < 2 ||
        !start.isFinite ||
        !end.isFinite ||
        end <= start) {
      setState(() {
        _error = AppLocalizations.of(context)
            .uiEnterAValidIntervalAndSampleCount;
      });
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
      _spectrumCsv = null;
      _spectrum = const <PlotPoint>[];
    });
    final backend = ref.read(calcBackendProvider);
    try {
      final spectrum = await backend.spectrum(
        _expression.text,
        a: start,
        b: end,
        samples: samples.clamp(2, 32768).toInt(),
      );
      if (!mounted) {
        return;
      }
      final points = <PlotPoint>[];
      for (var i = 0; i < spectrum.length; i++) {
        if (spectrum.amplitudes[i].isFinite) {
          points.add(
            PlotPoint(spectrum.frequencies[i], spectrum.amplitudes[i]),
          );
        }
      }
      final dominant = spectrum.dominantIndex;
      final csv = StringBuffer('frequency,amplitude,phase\n');
      for (var i = 0; i < spectrum.length; i++) {
        csv
          ..write(spectrum.frequencies[i].toStringAsPrecision(12))
          ..write(',')
          ..write(spectrum.amplitudes[i].toStringAsPrecision(12))
          ..write(',')
          ..writeln(spectrum.phases[i].toStringAsPrecision(12));
      }
      final spectrumResult = dominant < 0
          ? null
          : AppLocalizations.of(context).frequencyResult(
              spectrum.frequencies[dominant].toStringAsPrecision(8),
            );
      setState(() {
        _busy = false;
        _spectrumCsv = csv.toString().trimRight();
        _spectrum = points;
        _result = spectrumResult;
        _error = points.isEmpty
            ? AppLocalizations.of(context).uiTheSignalCouldNotBeEvaluated
            : null;
      });
      if (spectrumResult != null) {
        recordCalculationHistory(
          ref,
          expression: 'FFT: ${_expression.text}',
          result: spectrumResult,
          backend: backend.name,
        );
      }
    } on FormatException catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = error.message;
        });
      }
    }
  }
}
