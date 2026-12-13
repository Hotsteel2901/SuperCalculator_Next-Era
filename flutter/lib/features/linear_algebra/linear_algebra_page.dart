import '../../l10n/math_strings.dart';
import '../../core/ui/dial.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

import '../../core/backend/providers.dart';
import '../../core/history/history_repository.dart';
import '../../core/ui/feature_widgets.dart';
import '../../core/ui/prism_field.dart';
import '../../l10n/generated/app_localizations.dart';

class LinearAlgebraPage extends ConsumerStatefulWidget {
  const LinearAlgebraPage({super.key});

  @override
  ConsumerState<LinearAlgebraPage> createState() => _LinearAlgebraPageState();
}

class _LinearAlgebraPageState extends ConsumerState<LinearAlgebraPage> {
  final _left = TextEditingController(text: '1,2;3,4');
  final _right = TextEditingController(text: '5,6;7,8');
  final _sparseRows = TextEditingController(text: '3');
  final _sparseColumns = TextEditingController(text: '3');
  final _sparseEntries = TextEditingController(text: '0,0,4;1,1,5;2,2,6');
  final _sparseVector = TextEditingController(text: '4,10,18');
  final _sparseInitial = TextEditingController(text: '0,0,0');
  String _operation = 'determinant';
  String _sparseOperation = 'spmv';
  String? _result;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _left.dispose();
    _right.dispose();
    _sparseRows.dispose();
    _sparseColumns.dispose();
    _sparseEntries.dispose();
    _sparseVector.dispose();
    _sparseInitial.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final operations = <String, String>{
      'determinant': AppLocalizations.of(context).uiDeterminantA,
      'inverse': AppLocalizations.of(context).uiInverseA,
      'transpose': AppLocalizations.of(context).uiTransposeA,
      'add': AppLocalizations.of(context).uiAB,
      'subtract': AppLocalizations.of(context).uiAB1,
      'multiply': AppLocalizations.of(context).uiAB2,
      'rref': AppLocalizations.of(context).uiRrefA,
      'rank': AppLocalizations.of(context).uiRankA,
      'eigenvalues': AppLocalizations.of(context).uiEigenvaluesA22,
    };
    return FeaturePageFrame(
      title: AppLocalizations.of(context).linearAlgebra,
      icon: Dial.grid4x4,
      subtitle: AppLocalizations.of(context)
          .uiDenseMatrixOperationsWithPivotingAndDimension,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FeatureCard(
            title: AppLocalizations.of(context).uiMatrixWorkspace,
            icon: Dial.tableView,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                WorkbenchField(
                  controller: _left,
                  minLines: 2,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiMatrixA,
                    helperText: AppLocalizations.of(context)
                        .uiRowsUseAndCellsUseCommas1,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                WorkbenchField(
                  controller: _right,
                  minLines: 2,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiMatrixB,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    WorkbenchChoice<String>(
                      initialValue: _operation,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiOperation,
                      ),
                      items: operations.entries
                          .map(
                            (entry) => WorkbenchOption<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            ),
                          )
                          .toList(growable: false),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _operation = value);
                        }
                      },
                    ),
                    p.FilledButton.icon(
                      onPressed: _busy ? null : _calculate,
                      icon: const DialIcon(Dial.playArrow),
                      label: Text(AppLocalizations.of(context).uiRun),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_busy) const p.LinearProgressIndicator(),
          if (_error != null) ...<Widget>[
            ResultCard(value: '', error: _error),
            const SizedBox(height: 16),
          ],
          if (_result != null)
            FeatureCard(
              title: AppLocalizations.of(context).result,
              icon: Dial.functions,
              child: SelectableText(
                _result!,
                style: const TextStyle(fontFamily: 'monospace'),
              ),
            ),
          const SizedBox(height: 16),
          FeatureCard(
            title: AppLocalizations.of(context).uiSparseMatrixTools,
            icon: Dial.grain,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  AppLocalizations.of(context)
                      .uiCooEntriesUseRowColumnValueSeparate,
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    _field(_sparseRows, AppLocalizations.of(context).inputRows),
                    _field(
                      _sparseColumns,
                      AppLocalizations.of(context).inputColumns,
                    ),
                    WorkbenchChoice<String>(
                      initialValue: _sparseOperation,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context).uiOperation,
                      ),
                      items: <String>['spmv', 'conjugate-gradient']
                          .map(
                            (value) => WorkbenchOption<String>(
                              value: value,
                              child: Text(
                                AppLocalizations.of(context).mathTerm(value),
                              ),
                            ),
                          )
                          .toList(growable: false),
                      onChanged: (value) =>
                          setState(() => _sparseOperation = value ?? 'spmv'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                WorkbenchField(
                  controller: _sparseEntries,
                  decoration: InputDecoration(
                    labelText: AppLocalizations.of(context).uiCooEntries,
                  ),
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 12),
                FormRow(
                  children: <Widget>[
                    _field(
                      _sparseVector,
                      AppLocalizations.of(context).inputVectorB,
                    ),
                    _field(
                      _sparseInitial,
                      AppLocalizations.of(context).inputInitialX,
                    ),
                    p.OutlinedButton.icon(
                      onPressed: _busy ? null : _calculateSparse,
                      icon: const DialIcon(Dial.functions),
                      label: Text(AppLocalizations.of(context).uiRunSparse),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController controller, String label) {
    return WorkbenchField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      keyboardType: const TextInputType.numberWithOptions(signed: true),
    );
  }

  Future<void> _calculateSparse() async {
    final rows = int.tryParse(_sparseRows.text.trim());
    final columns = int.tryParse(_sparseColumns.text.trim());
    final vector = _parseVector(_sparseVector.text);
    final initial = _parseVector(_sparseInitial.text);
    if (rows == null || columns == null || vector == null || initial == null) {
      return _showSparseError('Enter valid sparse dimensions and vectors.');
    }
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      final matrix = await backend.parseSparseMatrix(
        rows,
        columns,
        _sparseEntries.text,
      );
      final values = _sparseOperation == 'spmv'
          ? await backend.sparseMatVec(matrix, vector)
          : await backend.conjugateGradient(matrix, vector, initial);
      if (!mounted) return;
      final sparseResult = values
          ?.map((value) => value.toStringAsPrecision(12))
          .join(', ');
      setState(() {
        _busy = false;
        _result = sparseResult;
        _error = values == null
            ? AppLocalizations.of(context).uiConjugateGradientDidNotConverge
            : null;
      });
      if (sparseResult != null) {
        recordCalculationHistory(
          ref,
          expression: '$_sparseOperation sparse matrix',
          result: sparseResult,
          backend: backend.name,
        );
      }
    } on FormatException catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      _showSparseError(AppLocalizations.of(context).uiSparseOperationFailed);
    }
  }

  List<double>? _parseVector(String input) {
    final values = input
        .split(RegExp(r'[,;\s]+'))
        .where((value) => value.trim().isNotEmpty)
        .map(double.tryParse)
        .toList(growable: false);
    return values.any((value) => value == null) ? null : values.cast<double>();
  }

  void _showSparseError(String message) {
    if (mounted) {
      setState(() {
        _busy = false;
        _error = message;
      });
    }
  }

  Future<void> _calculate() async {
    setState(() {
      _busy = true;
      _error = null;
      _result = null;
    });
    try {
      final backend = ref.read(calcBackendProvider);
      if (_operation == 'determinant') {
        final value = await backend.determinant(_left.text);
        _setResult(value.toStringAsPrecision(12));
      } else if (_operation == 'inverse') {
        final matrix = await backend.inverseMatrix(_left.text);
        _setResult(matrix.format());
      } else if (_operation == 'transpose') {
        final matrix = await backend.parseMatrix(_left.text);
        _setResult(matrix.transpose.format());
      } else if (_operation == 'add' || _operation == 'subtract') {
        final matrix = await backend.addMatrices(
          _left.text,
          _right.text,
          subtract: _operation == 'subtract',
        );
        _setResult(matrix.format());
      } else if (_operation == 'rref') {
        final matrix = await backend.rrefMatrix(_left.text);
        _setResult(matrix.format());
      } else if (_operation == 'rank') {
        _setResult('${await backend.matrixRank(_left.text)}');
      } else if (_operation == 'eigenvalues') {
        final values = await backend.eigenvalues2x2(_left.text);
        _setResult(
          values.map((value) => value.toStringAsPrecision(12)).join(', '),
        );
      } else {
        final matrix = await backend.multiplyMatrices(_left.text, _right.text);
        _setResult(matrix.format());
      }
    } on FormatException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _busy = false;
        _error = error.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _busy = false;
        _error = AppLocalizations.of(context).uiTheMatrixOperationFailed;
      });
    }
  }

  void _setResult(String value) {
    if (!mounted) {
      return;
    }
    setState(() {
      _busy = false;
      _result = value;
    });
    recordCalculationHistory(
      ref,
      expression: '$_operation: ${_left.text}',
      result: value,
      backend: ref.read(calcBackendProvider).name,
    );
  }
}
