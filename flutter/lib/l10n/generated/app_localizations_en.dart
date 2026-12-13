// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'SuperCalculator - Next Era';

  @override
  String get home => 'Home';

  @override
  String get plotting => 'Plotting';

  @override
  String get calculus => 'Calculus';

  @override
  String get equations => 'Equations';

  @override
  String get ode => 'ODE';

  @override
  String get signals => 'Signals';

  @override
  String get dataAnalysis => 'Data';

  @override
  String get statistics => 'Statistics';

  @override
  String get linearAlgebra => 'Linear algebra';

  @override
  String get tools => 'Tools';

  @override
  String get settings => 'Settings';

  @override
  String get about => 'About';

  @override
  String get welcomeTitle => 'One fast workbench for exploring mathematics';

  @override
  String get welcomeBody =>
      'SuperCalculator - Next Era brings function and multi-curve plotting, parameter controls, intersection markers and free coordinate points together with calculus, equations, ODE, data, matrices and finance.';

  @override
  String get openPlotter => 'Open plotting workbench';

  @override
  String get migrationStatus => 'Next Era v8.0.0';

  @override
  String get expression => 'Expression';

  @override
  String get argumentX => 'x value';

  @override
  String get evaluate => 'Evaluate';

  @override
  String get clear => 'Clear';

  @override
  String get quickExamples => 'Quick examples';

  @override
  String get result => 'Result';

  @override
  String get plotPreview => 'Plot preview';

  @override
  String get backend => 'Backend';

  @override
  String get nativeFfi => 'Native FFI';

  @override
  String get wasm => 'WebAssembly';

  @override
  String get dartFallback => 'Dart fallback';

  @override
  String get ready => 'Ready';

  @override
  String get computing => 'Computing…';

  @override
  String get invalidExpression => 'Could not evaluate this expression.';

  @override
  String get noResult => 'Enter an expression and evaluate it.';

  @override
  String get featureComingSoon =>
      'This capability is part of the Next Era feature set and will keep gaining native and replaceable backend implementations.';

  @override
  String get aboutBody =>
      'SuperCalculator - Next Era uses a Flutter application shell with replaceable native and Dart computation backends, while preserving the shared C core and the legacy platform capability set.';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get version => '8.0.0';

  @override
  String plotPoints(Object count) {
    return '$count sampled points';
  }

  @override
  String accessibilityPlotSummary(Object count, Object expression) {
    return 'Function plot for $expression, with $count finite samples.';
  }

  @override
  String get settingsSubtitle =>
      'Theme, Material You dynamic color and expressive intensity.';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeMode => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get monetTitle => 'Material You dynamic color';

  @override
  String get monetDescription =>
      'Derive the palette from your wallpaper and system accent color.';

  @override
  String get monetUnavailable => 'Not available on this device.';

  @override
  String get expressiveIntensity => 'Expressive intensity';

  @override
  String get intensityFoundational => 'Foundational';

  @override
  String get intensityExcellent => 'Excellent';

  @override
  String get intensityTransformative => 'Transformative';

  @override
  String get intensityFoundationalDescription =>
      'Clarity and familiarity first.';

  @override
  String get intensityExcellentDescription =>
      'Stronger color, type and shape while preserving established patterns.';

  @override
  String get intensityTransformativeDescription =>
      'Bold shapes and motion for hero moments, with the same accessibility contract.';

  @override
  String get aboutTagline =>
      'A cross-platform scientific calculator and plotting workbench.';

  @override
  String get aboutAuthor => 'Author';

  @override
  String get aboutSourceCode => 'Source code';

  @override
  String get aboutLicense => 'License';

  @override
  String get licenseName => 'GNU Affero General Public License v3.0 or later';

  @override
  String get licenseView => 'View license';

  @override
  String get aboutBuiltWith =>
      'Built with Flutter, Riverpod and a replaceable C/Dart computation backend.';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied to the clipboard.';

  @override
  String get linkOpenFailed =>
      'Could not open the link; it was copied instead.';

  @override
  String get pocket => 'Calculator';

  @override
  String get pocketHint => 'Standard, scientific & memory';

  @override
  String get standardMode => 'Standard';

  @override
  String get scienceMode => 'Scientific';

  @override
  String get pocketMore => 'More calculator tools';

  @override
  String get pocketInput => 'Expression (or use the keypad)';

  @override
  String get pocketAnswer => 'Current result';

  @override
  String get pocketRecents => 'Calculation tape';

  @override
  String get pocketRecall => 'Recall expression';

  @override
  String get pocketRecallValue => 'Use result';

  @override
  String get pocketNoHistory => 'Press = to add a calculation here.';

  @override
  String get pocketAutoOff => 'History recording is off.';

  @override
  String get pocketCopied => 'Result copied';

  @override
  String get pocketShare => 'Share calculation';

  @override
  String get pocketCopy => 'Copy result';

  @override
  String get pocketPaste => 'Paste into expression';

  @override
  String get pocketEmptyClipboard => 'No readable text on clipboard';

  @override
  String get pocketHistory => 'History & memory';

  @override
  String get pocketShareUnavailable =>
      'Sharing unavailable. Calculation copied.';

  @override
  String get pocketQuick => 'Open smart keypad';

  @override
  String get pocketKeys => 'Keyboard shortcuts';

  @override
  String get pocketKeysDetail =>
      'Enter or = to calculate; Escape to clear; Delete to clear an entry; Backspace to erase a digit; F9 changes sign; Ctrl+C / V / Z / Y copy, paste, undo or redo. Ctrl+I opens smart input.';

  @override
  String get pocketRule =>
      'Standard: keypad operators calculate left to right. 200 + 10% gives 220. Scientific and pasted expressions use precedence. In scientific mode % means divide by 100; mod is remainder. The last arithmetic step repeats with = in standard mode.';

  @override
  String get pocketMemory => 'Memory';

  @override
  String get pocketMemoryOff => 'Memory is empty';

  @override
  String get memoryClear => 'Clear memory';

  @override
  String get memoryRecall => 'Recall memory';

  @override
  String get memoryAdd => 'Add to memory';

  @override
  String get memorySubtract => 'Subtract from memory';

  @override
  String get memorySave => 'Store in memory';

  @override
  String get pocketBackspace => 'Delete last character';

  @override
  String get pocketClearAll => 'Clear expression';

  @override
  String get pocketClearEntry => 'Clear current entry';

  @override
  String get pocketSign => 'Change sign';

  @override
  String get pocketDecimal => 'Decimal point';

  @override
  String get pocketEquals => 'Equals';

  @override
  String get pocketAdd => 'Plus';

  @override
  String get pocketSubtract => 'Minus';

  @override
  String get pocketMultiply => 'Multiply';

  @override
  String get pocketDivide => 'Divide';

  @override
  String get pocketPercent => 'Percent';

  @override
  String get pocketScientificPercent => 'Divide by 100';

  @override
  String get pocketPower => 'Raise to a power';

  @override
  String get pocketSquare => 'Square';

  @override
  String get pocketCube => 'Cube';

  @override
  String get pocketRoot => 'Square root';

  @override
  String get pocketCubeRoot => 'Cube root';

  @override
  String get pocketReciprocal => 'Reciprocal';

  @override
  String get pocketFactorial => 'Factorial';

  @override
  String get pocketLeft => 'Open parenthesis';

  @override
  String get pocketRight => 'Close parenthesis';

  @override
  String get pocketExponent => 'Scientific exponent';

  @override
  String get pocketFraction => 'Fraction';

  @override
  String get pocketNotation => 'Scientific notation';

  @override
  String get pocketAnswerKey => 'Last answer';

  @override
  String get pocketDegrees => 'Degrees';

  @override
  String get pocketRadians => 'Radians';

  @override
  String get pocketExact => 'Exact';

  @override
  String get pocketApprox => 'Approximate';

  @override
  String get pocketAlt => 'Inverse & hyperbolic';

  @override
  String get pocketFn => 'Functions';

  @override
  String get pocketExtras => 'Constants & combinatorics';

  @override
  String get pocketUndo => 'Undo';

  @override
  String get pocketRedo => 'Redo';

  @override
  String get pocketRadix => 'Programmer';

  @override
  String get pocketSummary => 'Statistics';

  @override
  String get pocketDate => 'Date difference';

  @override
  String get pocketConvert => 'Unit conversion';

  @override
  String get pocketDates => 'Choose two dates';

  @override
  String pocketDays(Object days) {
    return '$days days';
  }

  @override
  String get pocketUse => 'Use in calculator';

  @override
  String get pocketNumber => 'Signed integer';

  @override
  String get pocketData => 'Values separated by commas or spaces';

  @override
  String get pocketSum => 'Sum';

  @override
  String get pocketMean => 'Mean';

  @override
  String get pocketCount => 'Count';

  @override
  String get pocketMedian => 'Median';

  @override
  String get pocketStd => 'Population standard deviation';

  @override
  String get pocketSampleStd => 'Sample standard deviation';

  @override
  String get pocketMin => 'Minimum';

  @override
  String get pocketMax => 'Maximum';

  @override
  String get pocketBase2 => 'Binary';

  @override
  String get pocketBase8 => 'Octal';

  @override
  String get pocketBase10 => 'Decimal';

  @override
  String get pocketBase16 => 'Hexadecimal';

  @override
  String get pocketWord => 'Word size';

  @override
  String get pocketNot => 'Bitwise NOT';

  @override
  String get pocketShiftLeft => 'Shift left one bit';

  @override
  String get pocketShiftRight => 'Shift right one bit';

  @override
  String get pocketBitHint =>
      'Signed two’s complement. Shifts wrap to the selected word size.';

  @override
  String get issueEmpty => 'Enter an expression first.';

  @override
  String get issueLength => 'Expression exceeds the input limit.';

  @override
  String get issueSyntax => 'Check the marked expression.';

  @override
  String get issueIncompleteExponent => 'Complete the exponent after E.';

  @override
  String get issueVariable => 'Set a variable value or use Plotting.';

  @override
  String get issueDivisionByZero => 'The divisor must not be zero.';

  @override
  String get issueDomain => 'No real result in this domain.';

  @override
  String get issueOverflow => 'Result too large or not finite.';

  @override
  String get issueAnglePole => 'Undefined at this angle. Check DEG / RAD.';

  @override
  String get issueMemoryEmpty => 'No stored value.';

  @override
  String get issueIntegerRequired =>
      'Enter a valid integer in this base and range.';

  @override
  String get issueLimit => 'Calculation exceeds the safe limit.';

  @override
  String get assistNumeric => 'Numbers';

  @override
  String get assistSymbols => 'Symbols';

  @override
  String get assistRecent => 'Recent';

  @override
  String get assistTemplate => 'Template';

  @override
  String get assistConstant => 'Constant';

  @override
  String get assistVariable => 'Variable';

  @override
  String get assistFunction => 'Function';

  @override
  String get assistOperator => 'Operator';

  @override
  String get assistUnit => 'Conversion';

  @override
  String get assistSlot => 'Next parameter';

  @override
  String get assistPaste => 'Paste and normalize symbols';

  @override
  String get assistApply => 'Apply this edit';

  @override
  String assistRange(Object first, Object last) {
    return 'Characters $first–$last';
  }

  @override
  String get assistHint => 'Alt+1–3 to accept · Tab for next parameter';

  @override
  String get assistIme => 'Finish composing to see suggestions.';

  @override
  String get assistReady => 'Enter a number or pick a function';

  @override
  String get assistMore => 'Show suggestions';

  @override
  String get assistWhy => 'Why this suggestion?';

  @override
  String get assistEditor => 'Edit expression';

  @override
  String get assistEmpty => 'No matches. Try a number, function or unit.';

  @override
  String get assistClose => 'Close panel';

  @override
  String get assistMoveLeft => 'Move cursor left';

  @override
  String get assistMoveRight => 'Move cursor right';

  @override
  String get assistRatio => 'Insert numerator and denominator';

  @override
  String get assistFixSymbols =>
      'Convert full-width or mathematical symbols to plain notation.';

  @override
  String get assistFixMismatch => 'Opening and closing brackets do not match.';

  @override
  String get assistFixMissingClose =>
      'A bracket is open. Close it or remove it.';

  @override
  String get assistFixExtraClose =>
      'Closing bracket without a matching opening bracket.';

  @override
  String get assistFixEmptySlot => 'An argument is missing. Move to its slot.';

  @override
  String get assistFixMissingComma =>
      'Separate arguments with a comma, or choose multiplication.';

  @override
  String get assistFixOperators =>
      'Two operators conflict. Choose which to keep.';

  @override
  String get assistFixDecimal => 'This number contains two decimal points.';

  @override
  String get assistFixExponent =>
      'Complete the exponent, or use Euler’s constant explicitly.';

  @override
  String get assistFixSpelling =>
      'Unknown function. Did you mean one of these?';

  @override
  String get assistFixArity => 'Check the number of parameters.';

  @override
  String get assistFixImplicit =>
      'Implicit multiplication detected. Show the multiplication sign?';

  @override
  String get assistFixDomain =>
      'No finite result for this input. Check the domain.';

  @override
  String get assistFixZero => 'Check the divisor; zero is not allowed.';

  @override
  String get assistFixPole =>
      'No result at this angle. Check DEG / RAD before changing it.';

  @override
  String get assistFixLimit => 'Input too large or too deeply nested.';

  @override
  String get assistFixSyntax => 'Review the marked input before evaluating.';

  @override
  String get assistFixMissingValue => 'An operator needs another operand.';

  @override
  String get assistFixAmbiguous =>
      'Adjacent numbers can mean multiplication or one number.';

  @override
  String get assistFixAssignment =>
      'Use the expression on the right of the equals sign.';

  @override
  String get assistFixAbsolute => 'Use abs(…) to express an absolute value.';

  @override
  String get uiDeterminantA => 'Determinant A';

  @override
  String get uiInverseA => 'Inverse A';

  @override
  String get uiTransposeA => 'Transpose A';

  @override
  String get uiAB => 'A + B';

  @override
  String get uiAB1 => 'A − B';

  @override
  String get uiAB2 => 'A × B';

  @override
  String get uiRrefA => 'RREF A';

  @override
  String get uiRankA => 'Rank A';

  @override
  String get uiEigenvaluesA22 => 'Eigenvalues A (2×2)';

  @override
  String get uiDenseMatrixOperationsWithPivotingAndDimension =>
      'Dense matrix operations with pivoting and dimension checks.';

  @override
  String get uiMatrixWorkspace => 'Matrix workspace';

  @override
  String get uiMatrixA => 'Matrix A';

  @override
  String get uiRowsUseAndCellsUseCommas1 =>
      'Rows use ; and cells use commas: 1,2;3,4';

  @override
  String get uiMatrixB => 'Matrix B';

  @override
  String get uiOperation => 'Operation';

  @override
  String get uiRun => 'Run';

  @override
  String get uiSparseMatrixTools => 'Sparse matrix tools';

  @override
  String get uiCooEntriesUseRowColumnValueSeparate =>
      'COO entries use row,column,value; separate entries with semicolons.';

  @override
  String get uiCooEntries => 'COO entries';

  @override
  String get uiRunSparse => 'Run sparse';

  @override
  String get uiConjugateGradientDidNotConverge =>
      'Conjugate gradient did not converge.';

  @override
  String get uiSparseOperationFailed => 'Sparse operation failed.';

  @override
  String get uiTheMatrixOperationFailed => 'The matrix operation failed.';

  @override
  String get uiHistory => 'History';

  @override
  String get uiRecordingIsOffNothingNewIsStored =>
      'Recording is off — nothing new is stored.';

  @override
  String get uiCopyJson => 'Copy JSON';

  @override
  String get uiAutomaticRecordingIsDisabledInSettingsInput =>
      'Automatic recording is disabled in Settings › Input.';

  @override
  String get uiRecentCalculations => 'Recent calculations';

  @override
  String get uiNoCalculationsYet => 'No calculations yet.';

  @override
  String get uiEvaluateAPlotOrAnExpressionTo =>
      'Evaluate a plot or an expression to fill this list.';

  @override
  String get uiCopyCsv => 'Copy CSV';

  @override
  String get uiClearHistory => 'Clear history';

  @override
  String get uiStorageIsBestEffortPrivateBrowsingOr =>
      'Storage is best-effort; private browsing or restricted profiles may keep history session-only.';

  @override
  String get uiDeleteEntry => 'Delete entry';

  @override
  String get uiCalculation => 'Calculation';

  @override
  String get uiAdvancedTools => 'Advanced tools';

  @override
  String get uiComplexNumbersNumberTheoryDistributionsFinanceAnd =>
      'Complex numbers, number theory, distributions, finance and custom functions share the same replaceable computation layer.';

  @override
  String get uiComplexNumbers => 'Complex numbers';

  @override
  String get uiCalculate => 'Calculate';

  @override
  String get uiNumberTheoryAndBitwise => 'Number theory and bitwise';

  @override
  String get uiBitWidth => 'Bit width';

  @override
  String get uiRunNumberTheory => 'Run number theory';

  @override
  String get uiProbabilityDistributions => 'Probability distributions';

  @override
  String get uiDistribution => 'Distribution';

  @override
  String get uiParameters => 'Parameters';

  @override
  String get uiNormalTBinomialNP => 'normal: μ,σ; t: ν; binomial: n,p';

  @override
  String get uiEvaluatePdfCdfPpf => 'Evaluate PDF / CDF / PPF';

  @override
  String get uiFinance => 'Finance';

  @override
  String get uiCashFlowsUseCommaSeparatedValuesFor =>
      'Cash flows use comma-separated values, for example -1000,300,400,500.';

  @override
  String get uiProbability => 'Probability';

  @override
  String get uiCalculateProbability => 'Calculate probability';

  @override
  String get uiCalendar => 'Calendar';

  @override
  String get uiDate => 'Date';

  @override
  String get uiSecondDate => 'Second date';

  @override
  String get uiCalculateDate => 'Calculate date';

  @override
  String get uiCustomFunctionsAndTableSeed => 'Custom functions and table seed';

  @override
  String get uiDefinitions => 'Definitions';

  @override
  String get uiUseFX21GSin => 'Use f=x^2+1; g=sin(x)';

  @override
  String get uiEvaluateCustomFunction => 'Evaluate custom function';

  @override
  String get uiFunctionTable => 'Function table';

  @override
  String get uiFX => 'f(x)';

  @override
  String get uiGenerateACsvReadyNumericTableFor =>
      'Generate a CSV-ready numeric table for plotting or export.';

  @override
  String get uiGenerateTable => 'Generate table';

  @override
  String get uiCsvCopied => 'CSV copied.';

  @override
  String get uiHighPrecisionArithmeticBaseConversion13Physical =>
      'High-precision arithmetic, base conversion, 13 physical unit categories and scientific constants.';

  @override
  String get uiHighPrecisionExactCalculator =>
      'High-precision exact calculator';

  @override
  String get uiDecimalOrScientificExpression =>
      'Decimal or scientific expression';

  @override
  String get uiComputeExact => 'Compute exact';

  @override
  String get uiExactResult => 'Exact result';

  @override
  String get uiBaseConverter => 'Base converter';

  @override
  String get uiInput => 'Input';

  @override
  String get uiFromBase => 'From base';

  @override
  String get uiToBase => 'To base';

  @override
  String get uiConvert => 'Convert';

  @override
  String get uiConverted => 'Converted';

  @override
  String get uiUnitConverter => 'Unit converter';

  @override
  String get uiCategory => 'Category';

  @override
  String get uiValue => 'Value';

  @override
  String get uiFrom => 'From';

  @override
  String get uiTo => 'To';

  @override
  String get uiConvertUnit => 'Convert unit';

  @override
  String get uiSwapUnits => 'Swap units';

  @override
  String get uiResult => 'Result';

  @override
  String get uiScientificConstantsLibrary => 'Scientific constants library';

  @override
  String get uiEnterAnExpression => 'Enter an expression.';

  @override
  String get uiResultIsNotFinite => 'Result is not finite.';

  @override
  String get uiBasesMustBeIntegers => 'Bases must be integers.';

  @override
  String get uiEnterANumericValue => 'Enter a numeric value.';

  @override
  String get uiUseARadix2FftForFast =>
      'Use a radix-2 FFT for fast spectrum inspection and dominant-frequency detection.';

  @override
  String get uiSpectrumAnalyzer => 'Spectrum analyzer';

  @override
  String get uiSignalFT => 'Signal f(t)';

  @override
  String get uiUseXAsTheTimeVariable => 'Use x as the time variable.';

  @override
  String get uiStart => 'Start';

  @override
  String get uiEnd => 'End';

  @override
  String get uiSamples => 'Samples';

  @override
  String get uiAnalyzeSpectrum => 'Analyze spectrum';

  @override
  String get uiDiscreteConvolution => 'Discrete convolution';

  @override
  String get uiKernelValues => 'Kernel values';

  @override
  String get uiCommaOrSpaceSeparated => 'Comma or space separated.';

  @override
  String get uiConvolveSampledSignal => 'Convolve sampled signal';

  @override
  String get uiNoSpectrumComputedYet => 'No spectrum computed yet.';

  @override
  String get uiCopySpectrumCsv => 'Copy spectrum CSV';

  @override
  String get uiAmplitudeSpectrum => 'Amplitude spectrum';

  @override
  String get uiKernelValuesMustBeNumeric => 'Kernel values must be numeric.';

  @override
  String get uiEnterAValidSignalIntervalFirst =>
      'Enter a valid signal interval first.';

  @override
  String get uiEnterAValidIntervalAndSampleCount =>
      'Enter a valid interval and sample count.';

  @override
  String get uiTheSignalCouldNotBeEvaluated =>
      'The signal could not be evaluated.';

  @override
  String get uiDescriptiveStatisticsQuartilesAndSampleVarianceAre =>
      'Descriptive statistics, quartiles and sample variance are computed without a UI-blocking dependency.';

  @override
  String get uiDataSet => 'Data set';

  @override
  String get uiSeparateValuesWithCommasSpacesOrNew =>
      'Separate values with commas, spaces or new lines.';

  @override
  String get uiCalculateStatistics => 'Calculate statistics';

  @override
  String get uiHistogram => 'Histogram';

  @override
  String get uiCount => 'Count';

  @override
  String get uiMinimumMaximum => 'Minimum / maximum';

  @override
  String get uiRange => 'Range';

  @override
  String get uiVariance => 'Variance';

  @override
  String get uiStdDeviation => 'Std. deviation';

  @override
  String get uiQ1Q3Iqr => 'Q1 / Q3 / IQR';

  @override
  String get uiMode => 'Mode';

  @override
  String get uiMetric => 'Metric';

  @override
  String get uiNoValidNumbersWereFound => 'No valid numbers were found.';

  @override
  String get uiSolveDyDxFXYWith =>
      'Solve dy/dx = f(x,y) with fourth-order Runge–Kutta and inspect the solution curve.';

  @override
  String get uiInitialValueProblem => 'Initial value problem';

  @override
  String get uiFXY => 'f(x,y)';

  @override
  String get uiExampleYX21 => 'Example: y - x^2 + 1';

  @override
  String get uiX => 'x₀';

  @override
  String get uiY => 'y₀';

  @override
  String get uiXEnd => 'x end';

  @override
  String get uiSteps => 'Steps';

  @override
  String get uiMethod => 'Method';

  @override
  String get uiCompareAllFiveMethods => 'Compare all five methods';

  @override
  String get uiOverlayEulerHeunMidpointRk4AndRkf45 =>
      'Overlay Euler, Heun, Midpoint, RK4 and RKF45.';

  @override
  String get uiSolveAndCompare => 'Solve and compare';

  @override
  String get uiRunTheSolverToSeeTheCurve => 'Run the solver to see the curve.';

  @override
  String get uiSolutionCurve => 'Solution curve';

  @override
  String get uiEnterValidInitialValues => 'Enter valid initial values.';

  @override
  String get uiTheOdeCouldNotBeEvaluated => 'The ODE could not be evaluated.';

  @override
  String get uiSourceChangesAndLicenses => 'Source, changes and licenses';

  @override
  String get uiEveryOptionAppliesImmediatelyAndIsStored =>
      'Every option applies immediately and is stored on this device.';

  @override
  String get prefColorShapeAndTypeForTheWhole =>
      'Color, shape and type for the whole app';

  @override
  String get prefThemeMode => 'Theme mode';

  @override
  String get prefFollowTheSystemOrPinLightDark =>
      'Follow the system or pin light / dark';

  @override
  String get prefSystem => 'System';

  @override
  String get prefMaterialYouDynamicColor => 'Material You dynamic color';

  @override
  String get prefOffUsingTheSeedPalette => 'Off — using the seed palette';

  @override
  String get prefWallpaperPaletteDetectedAndroid12 =>
      'Wallpaper palette detected (Android 12+)';

  @override
  String get prefUsingTheSystemAccentColor => 'Using the system accent color';

  @override
  String get prefNoSystemPaletteHereUsingTheSeed =>
      'No system palette here — using the seed color';

  @override
  String get prefReadingSystemColors => 'Reading system colors…';

  @override
  String get prefSeedPalette => 'Seed palette';

  @override
  String get prefPaletteStyle => 'Palette style';

  @override
  String get prefAffectsHueSpreadAndContainerChroma =>
      'Affects hue spread and container chroma';

  @override
  String get prefTonalContrast => 'Tonal contrast';

  @override
  String get prefExpressiveIntensity => 'Expressive intensity';

  @override
  String get prefCornerShape => 'Corner shape';

  @override
  String get prefRounded => 'Rounded';

  @override
  String get prefSquircle => 'Squircle';

  @override
  String get prefTextSize => 'Text size';

  @override
  String get prefScalesOnTopOfTheSystemSetting =>
      'Scales on top of the system setting';

  @override
  String get prefBolderText => 'Bolder text';

  @override
  String get prefHighContrast => 'High contrast';

  @override
  String get prefUsesTheStrongestAccessiblePalette =>
      'Uses the strongest accessible palette';

  @override
  String get prefLargerTouchTargets => 'Larger touch targets';

  @override
  String get prefTooltips => 'Tooltips';

  @override
  String get prefMotion => 'Motion';

  @override
  String get prefSpringsPageTransitionsAndPlotAnimation =>
      'Springs, page transitions and plot animation';

  @override
  String get prefMotionSpeed => 'Motion speed';

  @override
  String get prefCalm => 'Calm';

  @override
  String get prefStandard => 'Standard';

  @override
  String get prefBrisk => 'Brisk';

  @override
  String get prefLively => 'Lively';

  @override
  String get prefReduceMotion => 'Reduce motion';

  @override
  String get prefOverridesAndroidIosDesktopSettings =>
      'Overrides Android / iOS / desktop settings';

  @override
  String get prefAlways => 'Always';

  @override
  String get prefNever => 'Never';

  @override
  String get prefAnimatePlotDrawing => 'Animate plot drawing';

  @override
  String get prefCurvesAreDrawnInWhenAResult =>
      'Curves are drawn in when a result arrives';

  @override
  String get prefSamplingCurveStyleAndMeshQuality =>
      'Sampling, curve style and mesh quality';

  @override
  String get prefSamplingBudget => 'Sampling budget';

  @override
  String get prefHigherBudgetsResolveFastOscillations =>
      'Higher budgets resolve fast oscillations';

  @override
  String get prefAdaptive => 'Adaptive';

  @override
  String get prefCurvatureAwareSampling => 'Curvature-aware sampling';

  @override
  String get prefAddsSamplesWhereTheCurveBendsOr =>
      'Adds samples where the curve bends or spikes';

  @override
  String get prefResampleWhilePanning => 'Resample while panning';

  @override
  String get prefKeepsTheWholeCurveVisibleAfterZooming =>
      'Keeps the whole curve visible after zooming or dragging';

  @override
  String get prefCurveThickness => 'Curve thickness';

  @override
  String get prefShowGrid => 'Show grid';

  @override
  String get prefShowAxisLabels => 'Show axis labels';

  @override
  String get prefTapToPlaceAMarker => 'Tap to place a marker';

  @override
  String get prefDoubleTapToZoom => 'Double tap to zoom';

  @override
  String get prefPlotBackground => 'Plot background';

  @override
  String get prefSurface => 'Surface';

  @override
  String get prefContainer => 'Container';

  @override
  String get prefHighContrast1 => 'High contrast';

  @override
  String get pref3dMeshDensity => '3D mesh density';

  @override
  String get prefLow => 'Low';

  @override
  String get prefMedium => 'Medium';

  @override
  String get prefHigh => 'High';

  @override
  String get prefInputBehaviour => 'Input & behaviour';

  @override
  String get prefQuickInputKeyboardAndHistory =>
      'Quick input, keyboard and history';

  @override
  String get prefQuickInputLayout => 'Quick input layout';

  @override
  String get prefAutomaticAdaptsToTheWindowSize =>
      'Automatic adapts to the window size';

  @override
  String get prefAutomatic => 'Automatic';

  @override
  String get prefBottomSheet => 'Bottom sheet';

  @override
  String get prefSidePanel => 'Side panel';

  @override
  String get prefDialog => 'Dialog';

  @override
  String get prefHapticFeedback => 'Haptic feedback';

  @override
  String get prefEvaluateWhileTyping => 'Evaluate while typing';

  @override
  String get prefDebouncedCheaperResultsAppearInstantly =>
      'Debounced; cheaper results appear instantly';

  @override
  String get prefConfirmDestructiveActions => 'Confirm destructive actions';

  @override
  String get prefFixedResultPrecision => 'Fixed result precision';

  @override
  String get prefOffKeepsAdaptiveSignificantDigits =>
      'Off keeps adaptive significant digits';

  @override
  String get prefDigits => 'digits';

  @override
  String get prefStartPage => 'Start page';

  @override
  String get prefHome => 'Home';

  @override
  String get prefHistory => 'History';

  @override
  String get prefDataLanguage => 'Data & language';

  @override
  String get prefHistorySizeStorageAndLocale =>
      'History size, storage and locale';

  @override
  String get prefHistoryEntriesKept => 'History entries kept';

  @override
  String get prefSaveCalculationsAutomatically =>
      'Save calculations automatically';

  @override
  String get prefLanguage => 'Language';

  @override
  String get prefSearchSettings => 'Search settings';

  @override
  String get prefSearchSettings1 => 'Search settings…';

  @override
  String get prefResetAllSettings => 'Reset all settings';

  @override
  String get prefThemePlotMotionAndInputPreferencesReturn =>
      'Theme, plot, motion and input preferences return to their defaults. History is kept.';

  @override
  String get prefNoSettingsMatchThatSearch => 'No settings match that search';

  @override
  String get prefLivePreview => 'Live preview';

  @override
  String get prefThisCardUsesTheSameComponentsAs =>
      'This card uses the same components as the rest of the app';

  @override
  String get prefPrimary => 'Primary';

  @override
  String get prefSecondary => 'Secondary';

  @override
  String get prefSelectedChip => 'Selected chip';

  @override
  String get prefDynamic => 'Dynamic';

  @override
  String get prefSeed => 'Seed';

  @override
  String get prefIndigo => 'Indigo';

  @override
  String get prefTeal => 'Teal';

  @override
  String get prefGreen => 'Green';

  @override
  String get prefAmber => 'Amber';

  @override
  String get prefRose => 'Rose';

  @override
  String get prefViolet => 'Violet';

  @override
  String get prefCyan => 'Cyan';

  @override
  String get prefSlate => 'Slate';

  @override
  String get prefTonalSpot => 'Tonal spot';

  @override
  String get prefVibrant => 'Vibrant';

  @override
  String get prefExpressive => 'Expressive';

  @override
  String get prefNeutral => 'Neutral';

  @override
  String get prefMonochrome => 'Monochrome';

  @override
  String get uiPasteCsvOrTsvPointsToFit =>
      'Paste CSV or TSV points to fit a line and inspect residual quality.';

  @override
  String get uiDataAndRegression => 'Data and regression';

  @override
  String get uiXYData => 'x,y data';

  @override
  String get uiOnePairPerLineCommaTabOr =>
      'One pair per line; comma, tab or semicolon is accepted.';

  @override
  String get uiFitModel => 'Fit model';

  @override
  String get uiDegree => 'Degree';

  @override
  String get uiFit => 'Fit';

  @override
  String get uiInterpolation => 'Interpolation';

  @override
  String get uiXToInterpolate => 'x to interpolate';

  @override
  String get uiInterpolate => 'Interpolate';

  @override
  String get uiEnterDataToFitAModel => 'Enter data to fit a model.';

  @override
  String get uiCopyFittedCsv => 'Copy fitted CSV';

  @override
  String get uiObservedAndFittedData => 'Observed and fitted data';

  @override
  String get uiObservedAndFittedDataPreview =>
      'Observed and fitted data preview.';

  @override
  String get uiAtLeastTwoValidPointsAreRequired =>
      'At least two valid points are required.';

  @override
  String get uiTheModelCouldNotBeFitted => 'The model could not be fitted.';

  @override
  String get uiEnterValidPointsAndAnInterpolationX =>
      'Enter valid points and an interpolation x.';

  @override
  String get uiInterpolationFailed => 'Interpolation failed.';

  @override
  String get uiUseBoundedNewtonIterationsAndScanAn =>
      'Use bounded Newton iterations and scan an interval for every sign-changing root.';

  @override
  String get uiRootFinder => 'Root finder';

  @override
  String get uiFX0 => 'f(x) = 0';

  @override
  String get uiGXOrGXY => 'g(x) or g(x,y)';

  @override
  String get uiUsedForIntersectionsAnd2dSystems =>
      'Used for intersections and 2D systems.';

  @override
  String get uiInitialGuess => 'Initial guess';

  @override
  String get uiSystemY => 'System y₀';

  @override
  String get uiSolve => 'Solve';

  @override
  String get uiScanRoots => 'Scan roots';

  @override
  String get uiIntersections => 'Intersections';

  @override
  String get uiSolve2dSystem => 'Solve 2D system';

  @override
  String get uiTangentNormal => 'Tangent / normal';

  @override
  String get uiNoRootComputedYet => 'No root computed yet.';

  @override
  String get uiNoRootsFoundInTheInterval => 'No roots found in the interval.';

  @override
  String get uiNoIntersectionsFound => 'No intersections found.';

  @override
  String get uiThe2dSystemDidNotConverge => 'The 2D system did not converge.';

  @override
  String get uiTheTangentCouldNotBeEvaluated =>
      'The tangent could not be evaluated.';

  @override
  String get uiEnterAValidIntervalAndNumericGuess =>
      'Enter a valid interval and numeric guess.';

  @override
  String get uiRecentExpressions => 'Recent expressions';

  @override
  String get uiSearch90SymbolsTemplatesCtrlF =>
      'Search 90+ symbols & templates (Ctrl+F)';

  @override
  String get uiPinned => 'Pinned';

  @override
  String get uiRecent => 'Recent';

  @override
  String get uiFrequent => 'Frequent';

  @override
  String get uiNoSymbolMatchesThatSearch => 'No symbol matches that search';

  @override
  String get uiLongPressAKeyToPinIt => 'Long-press a key to pin it here';

  @override
  String get uiKeysYouUseWillAppearHere => 'Keys you use will appear here';

  @override
  String get uiExpressionsYouPlotWillAppearHere =>
      'Expressions you plot will appear here';

  @override
  String get uiBackspaceHoldToRepeat => 'Backspace (hold to repeat)';

  @override
  String get uiPlot => 'Plot';

  @override
  String get uiInsertPlot => 'Insert & plot';

  @override
  String get uiLongPressToPin => 'Long-press to pin';

  @override
  String get uiClearThePlot => 'Clear the plot?';

  @override
  String get uiTheCurrentExpressionCurvesAndMarkersWill =>
      'The current expression, curves and markers will be reset.';

  @override
  String get uiReset => 'Reset';

  @override
  String get uiKeep => 'Keep';

  @override
  String get uiXT => 'x(t)';

  @override
  String get uiRT => 'r(t)';

  @override
  String get uiFXY1 => 'f(x, y)';

  @override
  String get uiPXY => 'P(x, y)';

  @override
  String get uiAddCurve => 'Add curve';

  @override
  String get uiYT => 'y(t)';

  @override
  String get uiFreeParameters => 'Free parameters';

  @override
  String get uiParameterStart => 'Parameter start';

  @override
  String get uiParameterEnd => 'Parameter end';

  @override
  String get uiLevels => 'levels';

  @override
  String get uiIntersections1 => 'Intersections';

  @override
  String get uiZoomOut => 'Zoom out';

  @override
  String get uiZoomIn => 'Zoom in';

  @override
  String get uiFitToCurve => 'Fit to curve';

  @override
  String get uiResetView => 'Reset view';

  @override
  String get uiFullScreen => 'Full screen';

  @override
  String get uiFindIntersections => 'Find intersections';

  @override
  String get uiPresets => 'Presets';

  @override
  String get uiMarkers => 'Markers';

  @override
  String get uiNinePlotModesWithAdaptiveSamplingSmart =>
      'Nine plot modes with adaptive sampling, smart auto-fix and unified touch/mouse/keyboard controls.';

  @override
  String get uiYFX => 'y = f(x)';

  @override
  String get uiMultiCurve => 'Multi-curve';

  @override
  String get uiParametric => 'Parametric';

  @override
  String get uiPolar => 'Polar';

  @override
  String get uiImplicit => 'Implicit';

  @override
  String get ui3dSurface => '3D surface';

  @override
  String get uiContour => 'Contour';

  @override
  String get uiDirectionField => 'Direction field';

  @override
  String get uiVectorField => 'Vector field';

  @override
  String get uiQuickInput => 'Quick input';

  @override
  String get uiLivePreview => 'Live preview';

  @override
  String get uiFullScreenPlot => 'Full-screen plot';

  @override
  String get uiSupercalculator => 'SuperCalculator';

  @override
  String get uiWorkbenches => 'Workbenches';

  @override
  String get uiFind => 'Find';

  @override
  String get uiCtrlIIQuickInputInPlotting =>
      'Ctrl+I / ⌘I · Quick input in Plotting';

  @override
  String get ui2d3dPolar => '2D · 3D · Polar';

  @override
  String get uiOpenLastExpression => 'Open last expression';

  @override
  String get uiFunctionsPolarImplicit3d => 'Functions, polar, implicit, 3D';

  @override
  String get uiDerivativesAndDefiniteIntegrals =>
      'Derivatives and definite integrals';

  @override
  String get uiPolynomialAndLinearSystems => 'Polynomial and linear systems';

  @override
  String get uiEulerHeunRk4Rkf45 => 'Euler, Heun, RK4, RKF45';

  @override
  String get uiFftConvolutionSpectra => 'FFT, convolution, spectra';

  @override
  String get uiRegressionAndInterpolation => 'Regression and interpolation';

  @override
  String get uiDescriptiveStatsAndHistograms =>
      'Descriptive stats and histograms';

  @override
  String get uiDeterminantsInverseEigenvalues =>
      'Determinants, inverse, eigenvalues';

  @override
  String get uiUnitsBasesFinance => 'Units, bases, finance';

  @override
  String get uiComplexNumbersAndDistributions =>
      'Complex numbers and distributions';

  @override
  String get uiQuickCalculation => 'Quick calculation';

  @override
  String get uiTry0102 => 'Try 0.1 + 0.2';

  @override
  String get uiQuickInput1 => 'Quick input';

  @override
  String get uiPlotExpression => 'Plot expression';

  @override
  String get uiExactDecimal => 'Exact decimal';

  @override
  String get uiResult1 => 'Result';

  @override
  String get uiDerivativesIntegralsAndNumericalLimitsUseThe =>
      'Derivatives, integrals and numerical limits use the shared computation port.';

  @override
  String get uiCalculusWorkspace => 'Calculus workspace';

  @override
  String get uiGXForAreaBetweenCurves => 'g(x) for area between curves';

  @override
  String get uiPointX => 'Point x';

  @override
  String get uiIntervalA => 'Interval a';

  @override
  String get uiIntervalB => 'Interval b';

  @override
  String get uiTaylorOrder => 'Taylor order';

  @override
  String get uiDerivative => 'Derivative';

  @override
  String get uiSecondDerivative => 'Second derivative';

  @override
  String get uiAdaptiveIntegral => 'Adaptive integral';

  @override
  String get uiLimit => 'Limit';

  @override
  String get uiMinimumX => 'Minimum x';

  @override
  String get uiMaximumX => 'Maximum x';

  @override
  String get uiAreaBetween => 'Area between';

  @override
  String get uiTaylorSeries => 'Taylor series';

  @override
  String get uiArcLength => 'Arc length';

  @override
  String get uiDiskVolume => 'Disk volume';

  @override
  String get uiWasherVolume => 'Washer volume';

  @override
  String get uiShellVolume => 'Shell volume';

  @override
  String get uiChooseAnOperation => 'Choose an operation.';

  @override
  String get uiEnterValidNumericValuesUsePiWhen =>
      'Enter valid numeric values. Use pi when needed.';

  @override
  String get uiTaylorOrderMustBeBetween0And =>
      'Taylor order must be between 0 and 12.';

  @override
  String get uiTaylorSeriesFailed => 'Taylor series failed.';

  @override
  String get uiTheCalculusOperationFailed => 'The calculus operation failed.';

  @override
  String get uiMore => 'More';

  @override
  String get uiAllSections => 'All sections';

  @override
  String get uiFindATool => 'Find a tool';

  @override
  String get uiOverviewAndShortcuts => 'Overview and shortcuts';

  @override
  String get uiFunctionsPolar3d => 'Functions, polar, 3D';

  @override
  String get uiDerivativesAndIntegrals => 'Derivatives and integrals';

  @override
  String get uiSolveAndFactor => 'Solve and factor';

  @override
  String get uiNumericalOdeSolvers => 'Numerical ODE solvers';

  @override
  String get uiFftAndConvolution => 'FFT and convolution';

  @override
  String get uiRegressionAndFitting => 'Regression and fitting';

  @override
  String get uiDistributionsAndTests => 'Distributions and tests';

  @override
  String get uiMatricesAndVectors => 'Matrices and vectors';

  @override
  String get uiConvertersAndFinance => 'Converters and finance';

  @override
  String get uiAdvanced => 'Advanced';

  @override
  String get uiComplexNumbersAndMore => 'Complex numbers and more';

  @override
  String get uiRecentResultsAndExport => 'Recent results and export';

  @override
  String get uiThemePlotAndBehaviour => 'Theme, plot and behaviour';

  @override
  String get uiCopy => 'Copy';

  @override
  String get uiCopiedToClipboard => 'Copied to clipboard';

  @override
  String infoBackend(Object angle, Object mode) {
    return 'Calculator · $mode · $angle';
  }

  @override
  String historyLimitText(Object count) {
    return 'Up to $count results are kept on this device.';
  }

  @override
  String prefCountText(Object count) {
    return '$count entries';
  }

  @override
  String prefMotionNote(Object factor) {
    return 'Motion ×$factor';
  }

  @override
  String fullChart(Object title) {
    return 'Full screen: $title';
  }

  @override
  String histFit(Object model, Object value) {
    return '$model fit: $value';
  }

  @override
  String histInterpolate(Object method, Object x) {
    return '$method interpolation at x=$x';
  }

  @override
  String histDistribution(Object distribution, Object x) {
    return '$distribution distribution at x=$x';
  }

  @override
  String histSparse(Object operation) {
    return '$operation sparse matrix';
  }

  @override
  String histExtremum(Object operation, Object x) {
    return '$operation at x=$x';
  }

  @override
  String histTaylor(Object n, Object value, Object x) {
    return 'Taylor($value, x=$x, order=$n)';
  }

  @override
  String histBase(Object from, Object source, Object to) {
    return '$source (base $from → base $to)';
  }

  @override
  String resultFraction(Object decimal, Object fraction) {
    return '= $decimal  (fraction: $fraction)';
  }

  @override
  String resultLocation(Object message, Object position) {
    return 'At character $position: $message';
  }

  @override
  String get missingDecimal => 'Expected a number or variable.';

  @override
  String missingToken(Object token) {
    return 'Missing “$token”.';
  }

  @override
  String unknownName(Object name) {
    return 'Unknown function “$name”.';
  }

  @override
  String missingArg(Object actual, Object name, Object required) {
    return '$name expects $required arguments; got $actual.';
  }

  @override
  String domainBound(Object name) {
    return '$name must be between 0 and 1.';
  }

  @override
  String get badCharacter => 'Unrecognized input.';

  @override
  String get invalidNumber => 'Invalid number format.';

  @override
  String invalidCall(Object name) {
    return 'Check the function definition: $name.';
  }

  @override
  String histCustom(Object name) {
    return 'Custom function: $name';
  }

  @override
  String fractionCounter(Object count, Object total) {
    return '$count/$total samples';
  }

  @override
  String plotSampleLabel(Object count) {
    return '$count samples';
  }

  @override
  String plotMesh(Object density, Object resolution) {
    return '$resolution · $density mesh';
  }

  @override
  String curveControl(Object markers) {
    return 'Drag to pan, pinch or scroll to zoom. ${markers}The curve is re-sampled for the visible range when auto-resampling is on.';
  }

  @override
  String get markerControl =>
      'Tap to add a marker; long press to remove the nearest one. ';

  @override
  String get hideDetails => 'Hide details';

  @override
  String get showDetails => 'Show details';

  @override
  String odeCompare(Object methods, Object points) {
    return 'ODE comparison with $methods methods and $points samples.';
  }

  @override
  String odeProfile(Object samples) {
    return 'ODE solution curve with $samples samples.';
  }

  @override
  String odeMethods(Object count) {
    return 'Compared $count numerical methods.';
  }

  @override
  String odeSamples(Object count, Object method) {
    return '$method: $count points';
  }

  @override
  String spectrumBins(Object count) {
    return 'Amplitude spectrum with $count frequency bins.';
  }

  @override
  String convolutionLength(Object count, Object values) {
    return 'Convolution length: $count\nFirst values: $values';
  }

  @override
  String frequencyResult(Object frequency) {
    return 'Dominant frequency: $frequency Hz';
  }

  @override
  String histogramCount(Object count, Object label) {
    return 'Bin $label, $count values';
  }

  @override
  String get calendarAdd => 'Add days';

  @override
  String get numberRatio => 'Numerator and denominator';

  @override
  String get pocketTextShortcuts =>
      'Type numbers, select a range, or tap below.';

  @override
  String get pocketEditOriginal => 'Edit the original expression';

  @override
  String get pocketOpenHistory => 'All history';

  @override
  String pocketFixLabel(Object span) {
    return 'Select $span to review this issue';
  }

  @override
  String get pocketTipHistory =>
      'Tap a calculation to edit it, or use its result.';

  @override
  String pocketDateLabel(Object index) {
    return 'Date $index (YYYY-MM-DD)';
  }

  @override
  String get pocketSecond => 'Integer B for AND, OR or XOR';

  @override
  String get pocketLong =>
      'Showing decimal digits rounded to fit. Copy or use a fraction for the exact value.';

  @override
  String get pocketTruncated =>
      'No exact fraction is available for this expression.';

  @override
  String get pocketManual => 'Use the numeric keypad';

  @override
  String get pocketCopyIssue => 'Cannot write to the clipboard.';

  @override
  String get pocketMoreSteps => 'Next function group';

  @override
  String get tapeClear => 'Clear local calculation history';

  @override
  String get operatorHelper =>
      'Operators in scientific mode use standard precedence.';

  @override
  String get keyPanel => 'Numeric keypad and smart suggestions';

  @override
  String smartSeries(Object example, Object group) {
    return '$group: $example';
  }

  @override
  String get assistSelect => 'Choose a replacement';

  @override
  String get assistFixRemainder =>
      'Here % means divide by 100. Use mod(a,b) for a remainder.';

  @override
  String get assistFixFused =>
      'The function name and argument appear joined. Insert parentheses?';

  @override
  String get assistFixUnclear =>
      'No definite correction. Check this part of your expression.';

  @override
  String assistPlotTrial(Object value, Object x) {
    return 'Preview at x=$x: $value';
  }

  @override
  String get menuInterrupt => 'Discard these inputs?';

  @override
  String get menuInterruptDetail =>
      'The values edited on this page will be lost.';

  @override
  String get menuDrop => 'Discard';

  @override
  String get menuKeep => 'Keep editing';

  @override
  String get mathAdd => 'add';

  @override
  String get mathSubtract => 'subtract';

  @override
  String get mathMultiply => 'multiply';

  @override
  String get mathDivide => 'divide';

  @override
  String get mathPower => 'power';

  @override
  String get mathSin => 'sin';

  @override
  String get mathCos => 'cos';

  @override
  String get mathTan => 'tan';

  @override
  String get mathAsin => 'asin';

  @override
  String get mathAcos => 'acos';

  @override
  String get mathAtan => 'atan';

  @override
  String get mathAtan2 => 'atan2';

  @override
  String get mathAcot => 'acot';

  @override
  String get mathCot => 'cot';

  @override
  String get mathSec => 'sec';

  @override
  String get mathCsc => 'csc';

  @override
  String get mathSinh => 'sinh';

  @override
  String get mathCosh => 'cosh';

  @override
  String get mathTanh => 'tanh';

  @override
  String get mathAsinh => 'asinh';

  @override
  String get mathAcosh => 'acosh';

  @override
  String get mathAtanh => 'atanh';

  @override
  String get mathExp => 'exp';

  @override
  String get mathLog => 'log';

  @override
  String get mathLn => 'ln';

  @override
  String get mathLog2 => 'log2';

  @override
  String get mathLog10 => 'log10';

  @override
  String get mathLog1p => 'log1p';

  @override
  String get mathExp2 => 'exp2';

  @override
  String get mathExpm1 => 'expm1';

  @override
  String get mathSqrt => 'sqrt';

  @override
  String get mathRoot => 'root';

  @override
  String get mathCbrt => 'cbrt';

  @override
  String get mathAbs => 'abs';

  @override
  String get mathConjugate => 'conjugate';

  @override
  String get mathFactor => 'factor';

  @override
  String get mathPrime => 'prime';

  @override
  String get mathNotPrime => 'not prime';

  @override
  String get mathGcd => 'gcd';

  @override
  String get mathLcm => 'lcm';

  @override
  String get mathFibonacci => 'fibonacci';

  @override
  String get mathModpow => 'modPow';

  @override
  String get mathTotient => 'totient';

  @override
  String get mathBitwiseAnd => 'bitwise and';

  @override
  String get mathBitwiseOr => 'bitwise or';

  @override
  String get mathBitwiseXor => 'bitwise xor';

  @override
  String get mathBitwiseNot => 'bitwise not';

  @override
  String get mathBitwiseShl => 'bitwise shl';

  @override
  String get mathBitwiseShr => 'bitwise shr';

  @override
  String get mathNormal => 'normal';

  @override
  String get mathT => 't';

  @override
  String get mathChi2 => 'chi2';

  @override
  String get mathF => 'f';

  @override
  String get mathBinomial => 'binomial';

  @override
  String get mathPoisson => 'poisson';

  @override
  String get mathLoan => 'loan';

  @override
  String get mathCompound => 'compound';

  @override
  String get mathNpv => 'npv';

  @override
  String get mathIrr => 'irr';

  @override
  String get mathDepreciation => 'depreciation';

  @override
  String get mathBond => 'bond';

  @override
  String get mathRetirement => 'retirement';

  @override
  String get mathCombination => 'combination';

  @override
  String get mathPermutation => 'permutation';

  @override
  String get mathComplement => 'complement';

  @override
  String get mathUnion => 'union';

  @override
  String get mathConditional => 'conditional';

  @override
  String get mathBayes => 'bayes';

  @override
  String get mathWeekday => 'weekday';

  @override
  String get mathDifference => 'difference';

  @override
  String get mathSpmv => 'spmv';

  @override
  String get mathConjugateGradient => 'conjugate-gradient';

  @override
  String get mathRk4 => 'RK4';

  @override
  String get mathEuler => 'Euler';

  @override
  String get mathImprovedEuler => 'Improved-Euler';

  @override
  String get mathMidpoint => 'Midpoint';

  @override
  String get mathRkf45 => 'RKF45';

  @override
  String get mathLinear => 'linear';

  @override
  String get mathPolynomial => 'polynomial';

  @override
  String get mathExponential => 'exponential';

  @override
  String get mathLogarithmic => 'logarithmic';

  @override
  String get mathNearest => 'nearest';

  @override
  String get mathLagrange => 'lagrange';

  @override
  String get mathNewton => 'newton';

  @override
  String get mathCubicSpline => 'cubic-spline';

  @override
  String get mathHermite => 'hermite';

  @override
  String get mathMatrix => 'matrix';

  @override
  String get mathDeterminant => 'determinant';

  @override
  String get mathInverse => 'inverse';

  @override
  String get mathTranspose => 'transpose';

  @override
  String get mathRref => 'rref';

  @override
  String get mathRank => 'rank';

  @override
  String get mathEigenvalues => 'eigenvalues';

  @override
  String get mathFunction => 'function';

  @override
  String get mathMulti => 'multi';

  @override
  String get mathParametric => 'parametric';

  @override
  String get mathPolar => 'polar';

  @override
  String get mathImplicit => 'implicit';

  @override
  String get mathSurface => 'surface';

  @override
  String get mathContour => 'contour';

  @override
  String get mathDirection => 'direction';

  @override
  String get mathField => 'field';

  @override
  String get mathVector => 'vector';

  @override
  String get mathFft => 'fft';

  @override
  String get mathStatistics => 'statistics';

  @override
  String get mathConvolution => 'convolution';

  @override
  String get mathComplex => 'complex';

  @override
  String get mathCalendar => 'calendar';

  @override
  String get mathFinance => 'finance';

  @override
  String get mathProbability => 'probability';

  @override
  String get mathTable => 'table';

  @override
  String get mathDerivative => 'DERIVATIVE';

  @override
  String get mathIntegral => 'INTEGRAL';

  @override
  String get mathLimit => 'LIMIT';

  @override
  String get mathArea => 'AREA';

  @override
  String get mathVolume => 'VOLUME';

  @override
  String get mathMinimum => 'minimum';

  @override
  String get mathMaximum => 'maximum';

  @override
  String get mathScanRoots => 'scan roots';

  @override
  String get mathTangentNormal => 'tangent/normal';

  @override
  String get mathBin => 'bin';

  @override
  String get mathOct => 'oct';

  @override
  String get mathDec => 'dec';

  @override
  String get mathHex => 'hex';

  @override
  String get mathPdf => 'pdf';

  @override
  String get mathCdf => 'cdf';

  @override
  String get mathPpf => 'ppf';

  @override
  String get mathPpfInput => 'ppf(input)';

  @override
  String get mathMean => 'mean';

  @override
  String get mathVariance => 'variance';

  @override
  String get mathMedian => 'median';

  @override
  String get mathSd => 'sd';

  @override
  String get mathPoint => 'point';

  @override
  String get mathTangentSlope => 'tangent slope';

  @override
  String get mathNormalSlope => 'normal slope';

  @override
  String get mathVertical => 'vertical';

  @override
  String get mathFutureValue => 'future value';

  @override
  String get mathNpv1 => 'NPV';

  @override
  String get mathIrr1 => 'IRR';

  @override
  String get mathAnnualDepreciation => 'annual depreciation';

  @override
  String get mathBondPrice => 'bond price';

  @override
  String get mathPaymentMonth => 'payment / month';

  @override
  String get mathTotalPaid => 'total paid';

  @override
  String get mathNotFound => 'not found';

  @override
  String get mathNativeFfi => 'Native FFI';

  @override
  String get mathDartFallback => 'Dart fallback';

  @override
  String get mathDartNative => 'Dart native';

  @override
  String get mathDartWeb => 'Dart Web';

  @override
  String get mathDartEngine => 'Dart engine';

  @override
  String get mathHighPrecisionDecimal => 'High-precision decimal';

  @override
  String get mathHighPrecisionEngine => 'High-precision engine';

  @override
  String get mathStd => 'STD';

  @override
  String get mathSci => 'SCI';

  @override
  String get mathDeg => 'DEG';

  @override
  String get mathRad => 'RAD';

  @override
  String get mathNcr => 'ncr';

  @override
  String get mathNpr => 'npr';

  @override
  String get mathMod => 'mod';

  @override
  String get mathHypot => 'hypot';

  @override
  String get mathSqrt2 => 'sqrt2';

  @override
  String get mathPi => 'pi';

  @override
  String get mathPhi => 'phi';

  @override
  String get mathTau => 'tau';

  @override
  String get mathE => 'e';

  @override
  String get math10 => '10ˣ';

  @override
  String get mathE1 => 'eˣ';

  @override
  String get mathPNotA => 'P(not A)';

  @override
  String get mathPAOrB => 'P(A or B)';

  @override
  String get mathPAEvidence => 'P(A | evidence)';

  @override
  String get mathPAB => 'P(A | B)';

  @override
  String get mathAnd => 'AND';

  @override
  String get mathOr => 'OR';

  @override
  String get mathXor => 'XOR';

  @override
  String get mathNan => 'NaN';

  @override
  String get mathInfinity => 'Infinity';

  @override
  String get mathInfinity1 => '-Infinity';

  @override
  String get problemAdaptiveAreaComputationDidNotConverge =>
      'Adaptive area computation did not converge';

  @override
  String get problemAdaptiveIntegrationDidNotConverge =>
      'Adaptive integration did not converge';

  @override
  String get problemAdaptiveVolumeComputationDidNotConverge =>
      'Adaptive volume computation did not converge';

  @override
  String get problemBaseMustBeBetween2And36 => 'Base must be between 2 and 36';

  @override
  String get problemBisectionDidNotConvergeToARoot =>
      'Bisection did not converge to a root';

  @override
  String get problemCgBreakdownPTAP0 => 'CG breakdown: p^T A p ≈ 0';

  @override
  String get problemCgDidNotConvergeWithinMaxIter =>
      'CG did not converge within max_iter iterations';

  @override
  String get problemComplexDivisionByZero => 'Complex division by zero';

  @override
  String get problemConvolutionWorkloadTooLarge =>
      'Convolution workload too large';

  @override
  String get problemCouldNotInvertThisLaplaceTransform =>
      'Could not invert this Laplace transform';

  @override
  String get problemCustomFunctionRecursionOrEvaluationLimitExceeded =>
      'Custom function recursion or evaluation limit exceeded';

  @override
  String get problemDerivativeOrderMustBeNonNegative =>
      'Derivative order must be non-negative';

  @override
  String get problemDerivativeOrderTooLargeMax1000 =>
      'Derivative order too large (max 1000)';

  @override
  String get problemDerivativeOrderTooLargeForNumericalStability =>
      'Derivative order too large for numerical stability (max 400)';

  @override
  String get problemDivisionByZero => 'Division by zero';

  @override
  String get problemDivisionByZero0Negative => 'Division by zero (0^negative)';

  @override
  String get problemEquationSolverDidNotConverge =>
      'Equation solver did not converge';

  @override
  String get problemErrorEvaluatingFXY => 'Error evaluating f(x,y)';

  @override
  String get problemErrorEvaluatingGXY => 'Error evaluating g(x,y)';

  @override
  String get problemExpectedAtLeastOneDigit => 'Expected at least one digit';

  @override
  String get problemExpressionHasTooManyTokens =>
      'Expression has too many tokens';

  @override
  String get problemExpressionTooLong => 'Expression too long';

  @override
  String get problemExpressionTooLongMax799 => 'Expression too long (max 799)';

  @override
  String get problemExtremumInputsMustBeFiniteAndTolerance =>
      'Extremum inputs must be finite and tolerance must be > 0';

  @override
  String get problemFactorialOverflowMax170 => 'Factorial overflow (max 170!)';

  @override
  String get problemFactorialRequiresNonNegativeInteger =>
      'Factorial requires non-negative integer';

  @override
  String get problemFunctionBodyTooLongMax511 =>
      'Function body too long (max 511)';

  @override
  String get problemFunctionNameMustBeAlphanumericOrUnderscore =>
      'Function name must be alphanumeric or underscore';

  @override
  String get problemFunctionNameMustStartWithALetter =>
      'Function name must start with a letter or underscore';

  @override
  String get problemFunctionNameTooLongMax31 =>
      'Function name too long (max 31)';

  @override
  String get problemFunctionNotFound => 'Function not found';

  @override
  String get problemFunctionRequiresParenthesesAndOneArgument =>
      'Function requires parentheses and one argument';

  @override
  String get problemFunctionReturnedNanDuringExtremumSearch =>
      'Function returned NaN during extremum search';

  @override
  String get problemFunctionReturnedANonFiniteValueDuring =>
      'Function returned a non-finite value during integration';

  @override
  String get problemFunctionsInTheNativeEngineTakeOne =>
      'Functions in the native engine take one argument';

  @override
  String get problemIdentifierIsTooLong => 'Identifier is too long';

  @override
  String get problemIncompleteComplexNumber => 'Incomplete complex number';

  @override
  String get problemIntegerOverflowInBaseConversion =>
      'Integer overflow in base conversion';

  @override
  String get problemIntegrationBoundsMustBeFinite =>
      'Integration bounds must be finite';

  @override
  String get problemInternalCompiledExpressionBufferIsMissing =>
      'Internal compiled-expression buffer is missing';

  @override
  String get problemInvalidCgTolerance => 'Invalid CG tolerance';

  @override
  String get problemInvalidBaseConversionArguments =>
      'Invalid base conversion arguments';

  @override
  String get problemInvalidBisectionInputs => 'Invalid bisection inputs';

  @override
  String get problemInvalidComplexNumberFormat =>
      'Invalid complex number format';

  @override
  String get problemInvalidDerivativePointOrStepSize =>
      'Invalid derivative point or step size';

  @override
  String get problemInvalidDigitForTheGivenBase =>
      'Invalid digit for the given base';

  @override
  String get problemInvalidExpression => 'Invalid expression';

  @override
  String get problemInvalidExpressionCacheArgument =>
      'Invalid expression cache argument';

  @override
  String get problemInvalidExpressionCompilerArgument =>
      'Invalid expression compiler argument';

  @override
  String get problemInvalidExpressionExpectedOperandOrOperator =>
      'Invalid expression: expected operand or operator';

  @override
  String get problemInvalidIntervalAMustBeB =>
      'Invalid interval: a must be < b';

  @override
  String get problemInvalidIntervalAMustBeB1 =>
      'Invalid interval: a must be <= b';

  @override
  String get problemInvalidNumber => 'Invalid number';

  @override
  String get problemInvalidSolverInputs => 'Invalid solver inputs';

  @override
  String get problemJacobianEvaluationFailed => 'Jacobian evaluation failed';

  @override
  String get problemJacobianEvaluationReturnedNan =>
      'Jacobian evaluation returned NaN';

  @override
  String get problemJacobianIsSingularDet0TryA =>
      'Jacobian is singular (det=0). Try a different initial guess.';

  @override
  String get problemLeftAndRightLimitsDifferLimitDoes =>
      'Left and right limits differ (limit does not exist)';

  @override
  String get problemLimitPointAndToleranceMustBeFinite =>
      'Limit point and tolerance must be finite, with tolerance > 0';

  @override
  String get problemLimitPointMustBeFinite => 'Limit point must be finite';

  @override
  String get problemMemoryAllocationFailed => 'Memory allocation failed';

  @override
  String get problemMismatchedParentheses => 'Mismatched parentheses';

  @override
  String get problemMissingIInComplexNumber =>
      'Missing \'i\' in complex number';

  @override
  String get problemMissingOperatorBetweenNumbers =>
      'Missing operator between numbers';

  @override
  String get problemModuloByZero => 'Modulo by zero';

  @override
  String get problemNullArgumentInCustomFuncDefine =>
      'NULL argument in custom_func_define';

  @override
  String get problemNullExpression => 'NULL expression';

  @override
  String get problemNullParameterInSolveSystem2d =>
      'NULL parameter in solve_system_2d';

  @override
  String get problemNullPointerArgument => 'NULL pointer argument';

  @override
  String get problemNegativeBaseWithNonIntegerExponent =>
      'Negative base with non-integer exponent';

  @override
  String get problemNonFiniteCalculationResult =>
      'Non-finite calculation result';

  @override
  String get problemNonFiniteVectorElement => 'Non-finite vector element';

  @override
  String get problemOdeInitialConditionsAndEndpointMustBe =>
      'ODE initial conditions and endpoint must be finite';

  @override
  String get problemOrderMustBeNonNegative => 'Order must be non-negative';

  @override
  String get problemOrderTooLargeMax1000 => 'Order too large (max 1000)';

  @override
  String get problemOutOfMemory => 'Out of memory';

  @override
  String get problemOutputBufferTooSmall => 'Output buffer too small';

  @override
  String get problemOutputBufferTooSmallForNegativeSign =>
      'Output buffer too small for negative sign';

  @override
  String get problemRk4SolutionOverflow => 'RK4 solution overflow';

  @override
  String get problemSequenceLengthMustBe1 => 'Sequence length must be >= 1';

  @override
  String get problemSequenceLengthTooLargeMax1000000 =>
      'Sequence length too large (max 1000000)';

  @override
  String get problemSimpsonSRuleRequiresEvenN2 =>
      'Simpson\'s rule requires even n >= 2';

  @override
  String get problemSomeEvaluationsFailedInComplexArrayEvaluate =>
      'Some evaluations failed in complex_array_evaluate';

  @override
  String get problemSparseMatrixDuplicateSumOverflow =>
      'Sparse matrix duplicate sum overflow';

  @override
  String get problemSparseMatrixProductOverflow =>
      'Sparse matrix product overflow';

  @override
  String get problemStackOverflowExpressionTooComplex =>
      'Stack overflow (expression too complex)';

  @override
  String get problemStepSizeTooSmallDenominatorUnderflow =>
      'Step size too small, denominator underflow';

  @override
  String get problemTooManyCustomFunctionsMax64 =>
      'Too many custom functions (max 64)';

  @override
  String get problemUnexpectedCharacter => 'Unexpected character';

  @override
  String get problemUnexpectedTrailingCharacters =>
      'Unexpected trailing characters';

  @override
  String get problemUnknownFunctionOrIdentifier =>
      'Unknown function or identifier';

  @override
  String get problemUnknownOperator => 'Unknown operator';

  @override
  String get problemVariablesMustBeFinite => 'Variables must be finite';

  @override
  String get problemAcosDomainErrorArgumentMustBeIn =>
      'acos() domain error: argument must be in [-1, 1]';

  @override
  String get problemAsinDomainErrorArgumentMustBeIn =>
      'asin() domain error: argument must be in [-1, 1]';

  @override
  String get problemContourGridEvalInvalidParameters =>
      'contour_grid_eval: invalid parameters';

  @override
  String get problemContourGridEvalInvalidRange =>
      'contour_grid_eval: invalid range';

  @override
  String get problemFAAndFBMustHave => 'f(a) and f(b) must have opposite signs';

  @override
  String get problemFXYReturnedNanAtEuler => 'f(x,y) returned NaN at Euler';

  @override
  String get problemFXYReturnedNanAtImproved =>
      'f(x,y) returned NaN at Improved Euler k1';

  @override
  String get problemFXYReturnedNanAtImproved1 =>
      'f(x,y) returned NaN at Improved Euler k2';

  @override
  String get problemFXYReturnedNanAtMidpoint =>
      'f(x,y) returned NaN at Midpoint k1';

  @override
  String get problemFXYReturnedNanAtMidpoint1 =>
      'f(x,y) returned NaN at Midpoint k2';

  @override
  String get problemFXYReturnedNanAtRk4 => 'f(x,y) returned NaN at RK4 k1';

  @override
  String get problemFXYReturnedNanAtRk41 => 'f(x,y) returned NaN at RK4 k2';

  @override
  String get problemFXYReturnedNanAtRk42 => 'f(x,y) returned NaN at RK4 k3';

  @override
  String get problemFXYReturnedNanAtRk43 => 'f(x,y) returned NaN at RK4 k4';

  @override
  String get problemInterpAkimaDuplicateOrTooCloseX =>
      'interp_akima: duplicate or too close x values';

  @override
  String get problemInterpAkimaNeedAtLeast2Data =>
      'interp_akima: need at least 2 data points';

  @override
  String get problemInterpAkimaOutOfMemory => 'interp_akima: out of memory';

  @override
  String get problemInterpNaturalSplineDuplicateOrTooClose =>
      'interp_natural_spline: duplicate or too close x values';

  @override
  String get problemInterpNaturalSplineNeedAtLeast2 =>
      'interp_natural_spline: need at least 2 data points';

  @override
  String get problemInterpNaturalSplineOutOfMemory =>
      'interp_natural_spline: out of memory';

  @override
  String get problemInterpNaturalSplineSingularTridiagonalSystem =>
      'interp_natural_spline: singular tridiagonal system';

  @override
  String get problemLnDomainErrorArgumentMustBe0 =>
      'ln() domain error: argument must be > 0';

  @override
  String get problemLnDomainErrorZMustBe0 =>
      'ln() domain error: |z| must be > 0';

  @override
  String get problemLogDomainErrorArgumentMustBe0 =>
      'log() domain error: argument must be > 0';

  @override
  String get problemNMustBeEvenAnd2 => 'n must be even and >= 2';

  @override
  String get problemNTooLargeMax1000000 => 'n too large (max 1000000)';

  @override
  String get problemNStepsMustBe1 => 'n_steps must be >= 1';

  @override
  String get problemNStepsTooLargeMax10000000 =>
      'n_steps too large (max 10000000)';

  @override
  String get problemSMustBe0ForLaplaceTransform =>
      's must be > 0 for Laplace transform of stable signals';

  @override
  String get problemSolveSystem2dDidNotConvergeWithin =>
      'solve_system_2d did not converge within max_iter iterations';

  @override
  String get problemSparseFromTripletsInvalidDimensionsOrEntry =>
      'sparse_from_triplets: invalid dimensions or entry count';

  @override
  String get problemSparseFromTripletsInvalidIndexOrValue =>
      'sparse_from_triplets: invalid index or value';

  @override
  String get problemSparseSolveCgDimensionMismatch =>
      'sparse_solve_cg: dimension mismatch';

  @override
  String get problemSparseSpmvDimensionMismatch =>
      'sparse_spmv: dimension mismatch';

  @override
  String get problemSqrtDomainErrorArgumentMustBe0 =>
      'sqrt() domain error: argument must be >= 0';

  @override
  String get problemTMustBe0ForInverseLaplace =>
      't must be > 0 for inverse Laplace transform';

  @override
  String get problemTanUndefinedAtAnOddMultipleOf =>
      'tan() undefined at an odd multiple of pi/2';

  @override
  String get problemTolMustBeFiniteAnd0 => 'tol must be finite and > 0';

  @override
  String get problemVectorFieldGridEvalInvalidParameters =>
      'vector_field_grid_eval: invalid parameters';

  @override
  String get problemVectorFieldGridEvalInvalidRange =>
      'vector_field_grid_eval: invalid range';

  @override
  String get problemAddAtLeastOneDefinitionSuchAs =>
      'Add at least one definition such as f=x^2+1.';

  @override
  String get problemBackendIsClosed => 'Backend is closed.';

  @override
  String get problemCustomFunctionReturnedANonFiniteValue =>
      'Custom function returned a non-finite value.';

  @override
  String get problemDerivativeCouldNotBeEvaluated =>
      'Derivative could not be evaluated.';

  @override
  String get problemDiscountRateAndCashFlowsMustBe =>
      'Discount rate and cash flows must be finite and valid.';

  @override
  String get problemEnterAValidRangeAndAtLeast =>
      'Enter a valid range and at least two rows.';

  @override
  String get problemEnterFourFiniteComplexComponents =>
      'Enter four finite complex components.';

  @override
  String get problemEnterIntegerInputs => 'Enter integer inputs.';

  @override
  String get problemEnterValidFinanceInputs => 'Enter valid finance inputs.';

  @override
  String get problemEnterValidProbabilityInputs =>
      'Enter valid probability inputs.';

  @override
  String get problemEnterValidSparseDimensionsAndVectors =>
      'Enter valid sparse dimensions and vectors.';

  @override
  String get problemEnterXOrAProbability => 'Enter x or a probability.';

  @override
  String get problemIntegralCouldNotBeEvaluated =>
      'Integral could not be evaluated.';

  @override
  String get problemNoFiniteExtremumWasFoundInThe =>
      'No finite extremum was found in the interval.';

  @override
  String get problemPBMustBePositiveAndBound =>
      'P(B) must be positive and bound the intersection.';

  @override
  String get problemParametersMustBeNumeric => 'Parameters must be numeric.';

  @override
  String get problemPresetCatalogMustBeAJsonObject =>
      'Preset catalog must be a JSON object.';

  @override
  String get problemPresetEntriesRequireLabelAndExpression =>
      'Preset entries require label and expression.';

  @override
  String get problemPresetParameterRangesMustIncrease =>
      'Preset parameter ranges must increase.';

  @override
  String get problemPresetSecondaryExpressionsMustBeStrings =>
      'Preset secondary expressions must be strings.';

  @override
  String get problemSparseMatrixDimensionsMustBeBetween1 =>
      'Sparse matrix dimensions must be between 1 and 10000.';

  @override
  String get problemTheAreaCouldNotBeEvaluated =>
      'The area could not be evaluated.';

  @override
  String get problemTheDerivativeCouldNotBeEvaluated =>
      'The derivative could not be evaluated.';

  @override
  String get problemTheEquationSolverDidNotConverge =>
      'The equation solver did not converge.';

  @override
  String get problemTheExpressionCouldNotBeEvaluated =>
      'The expression could not be evaluated.';

  @override
  String get problemTheExpressionProducedANonFiniteValue =>
      'The expression produced a non-finite value.';

  @override
  String get problemTheIntersectionsCouldNotBeEvaluated =>
      'The intersections could not be evaluated.';

  @override
  String get problemTheLimitDoesNotExistOrIs =>
      'The limit does not exist or is not finite.';

  @override
  String get problemTheOperationCouldNotBeCompleted =>
      'The operation could not be completed.';

  @override
  String get problemTheSignalContainsANonFiniteSample =>
      'The signal contains a non-finite sample; convolution was cancelled.';

  @override
  String get problemThisEigenvalueHelperRequiresA22 =>
      'This eigenvalue helper requires a 2×2 matrix.';

  @override
  String get problemVectorDimensionOrFiniteValuesDoNot =>
      'Vector dimension or finite values do not match matrix.';

  @override
  String get problemEnterAFiniteXValueForExample =>
      'Enter a finite x value, for example pi/2.';

  @override
  String get problemInvalidBinomialDistributionParameters =>
      'Invalid binomial distribution parameters.';

  @override
  String get problemTheIntersectionProbabilityIsInconsistentWithThe =>
      'The intersection probability is inconsistent with the two events.';

  @override
  String get problemUseAn816Or32Bit => 'Use an 8-, 16- or 32-bit word.';

  @override
  String get problemInvalidBondInputs => 'Invalid bond inputs.';

  @override
  String get problemInvalidFunctionTableParameters =>
      'Invalid function table parameters.';

  @override
  String get problemConvolutionWorkloadTooLarge1 =>
      'Convolution workload too large.';

  @override
  String get problemConvolutionInputsMustBeFinite =>
      'Convolution inputs must be finite.';

  @override
  String get problemUseFiniteEndpointsInIncreasingOrder =>
      'Use finite endpoints in increasing order.';

  @override
  String get problemInvalidCompoundInterestInputs =>
      'Invalid compound interest inputs.';

  @override
  String get problemCannotDivideAComplexNumberByZero =>
      'Cannot divide a complex number by zero.';

  @override
  String get problemInvalidDepreciationInputs => 'Invalid depreciation inputs.';

  @override
  String get problemMismatchedBrackets => 'Mismatched brackets.';

  @override
  String get problemTheFibonacciIndexMustBeBetween0 =>
      'The Fibonacci index must be between 0 and 100000.';

  @override
  String get problemCannotEvaluateThisExpressionCheckTheSyntax =>
      'Cannot evaluate this expression. Check the syntax and brackets.';

  @override
  String get problemUnknownBitwiseOperation => 'Unknown bitwise operation.';

  @override
  String get problemUnknownRegressionModel => 'Unknown regression model.';

  @override
  String get problemUnknownComplexOperation => 'Unknown complex operation.';

  @override
  String get problemUnknownTemperatureUnit => 'Unknown temperature unit.';

  @override
  String get problemUnknownPhysicalUnit => 'Unknown physical unit.';

  @override
  String get problemInvalidPrincipalRateOrNumberOfPeriods =>
      'Invalid principal, rate or number of periods.';

  @override
  String get problemTheModulusMustBePositiveAndThe =>
      'The modulus must be positive and the exponent non-negative.';

  @override
  String get problemTheTotientNeedsAPositiveInteger =>
      'The totient needs a positive integer.';

  @override
  String get problemOnlySquareMatricesCanBeInverted =>
      'Only square matrices can be inverted.';

  @override
  String get problemMatrixEntriesMustBeFinite =>
      'Matrix entries must be finite.';

  @override
  String get problemThisMatrixIsSingularAndHasNo =>
      'This matrix is singular and has no inverse.';

  @override
  String get problemMatrixRowsMustHaveTheSameNumber =>
      'Matrix rows must have the same number of columns.';

  @override
  String get problemMatrixDimensionsCannotExceed256 =>
      'Matrix dimensions cannot exceed 256.';

  @override
  String get problemMatrixDimensionsDoNotMatch =>
      'Matrix dimensions do not match.';

  @override
  String get problemMatrixRowsCannotBeEmpty => 'Matrix rows cannot be empty.';

  @override
  String get problemEnterSparseEntriesAsRowColumnValue =>
      'Enter sparse entries as row,column,value.';

  @override
  String get problemSparseMatrixIndexOutOfBounds =>
      'Sparse matrix index out of bounds.';

  @override
  String get problemAtMost64FunctionsCanBeDefined =>
      'At most 64 functions can be defined.';

  @override
  String get problemTheDeterminantRequiresASquareMatrix =>
      'The determinant requires a square matrix.';

  @override
  String get problemEnterAnExpression => 'Enter an expression.';

  @override
  String get problemTheExpressionIsTooDeeplyNested =>
      'The expression is too deeply nested.';

  @override
  String get problemTheExpressionExceeds2048Characters =>
      'The expression exceeds 2048 characters.';

  @override
  String get problemTooManyNestedOperations => 'Too many nested operations.';

  @override
  String get problemTheEvidenceProbabilityPBMustBe =>
      'The evidence probability P(B) must be positive.';

  @override
  String get problemEnterADateAsYyyyMmDd => 'Enter a date as YYYY-MM-DD.';

  @override
  String get problemChooseMultipleCurvesBeforeFindingIntersections =>
      'Choose multiple curves before finding intersections.';

  @override
  String get problemUse0RN => 'Use 0 ≤ r ≤ n.';

  @override
  String get problemEnterAtLeastOneConvolutionKernelValue =>
      'Enter at least one convolution kernel value.';

  @override
  String get problemEnterAValueToConvert => 'Enter a value to convert.';

  @override
  String get problemEnterANonemptyMatrix => 'Enter a nonempty matrix.';

  @override
  String get problemThisDigitIsNotValidInThe =>
      'This digit is not valid in the source base.';

  @override
  String get problemTheInputsDoNotGiveAValid =>
      'The inputs do not give a valid posterior probability.';

  @override
  String get problemInvalidDate => 'Invalid date.';

  @override
  String get problemChooseABaseBetween2And36 =>
      'Choose a base between 2 and 36.';

  @override
  String get problemInvalidRetirementSavingsInputs =>
      'Invalid retirement savings inputs.';

  @override
  String get problemCannotDivideByZero => 'Cannot divide by zero.';

  @override
  String get problemZeroCannotBeRaisedToThisPower =>
      'Zero cannot be raised to this power.';

  @override
  String get problemZeroHasNoFinitePrimeFactorization =>
      'Zero has no finite prime factorization.';

  @override
  String get problemTheLogarithmOfZeroIsUndefined =>
      'The logarithm of zero is undefined.';

  @override
  String get problemNoFiniteIntersectionsWereFound =>
      'No finite intersections were found.';

  @override
  String get inputZReal => 'z₁ real';

  @override
  String get inputZImag => 'z₁ imag';

  @override
  String get inputZReal1 => 'z₂ real';

  @override
  String get inputZImag1 => 'z₂ imag';

  @override
  String get inputN => 'n';

  @override
  String get inputM => 'm';

  @override
  String get inputModulus => 'modulus';

  @override
  String get inputXProbability => 'x / probability';

  @override
  String get inputPrincipalFace => 'Principal / face';

  @override
  String get inputAnnualMarketRate => 'Annual / market rate';

  @override
  String get inputPeriodsLife => 'Periods / life';

  @override
  String get inputCompoundsYear => 'Compounds/year';

  @override
  String get inputYears => 'Years';

  @override
  String get inputCashFlows => 'Cash flows';

  @override
  String get inputSalvageValue => 'Salvage value';

  @override
  String get inputYear => 'Year';

  @override
  String get inputCouponRate => 'Coupon rate';

  @override
  String get inputBondMarketRate => 'Bond market rate';

  @override
  String get inputMonthlyContribution => 'Monthly contribution';

  @override
  String get inputRK => 'r / k';

  @override
  String get inputPAPrior => 'P(A) / prior';

  @override
  String get inputPBLikelihood => 'P(B) / likelihood';

  @override
  String get inputPAAndBEvidence => 'P(A and B) / evidence';

  @override
  String get inputDays => 'Days';

  @override
  String get inputRows => 'Rows';

  @override
  String get inputColumns => 'Columns';

  @override
  String get inputVectorB => 'Vector b';

  @override
  String get inputInitialX => 'Initial x';

  @override
  String get symbolPowerXN => 'Power: x^n';

  @override
  String get symbolAbsoluteValue => 'Absolute value';

  @override
  String get symbolNegateOrSubtract => 'Negate or subtract';

  @override
  String get symbolExponentialFunction => 'Exponential function';

  @override
  String get symbolRoundDown => 'Round down';

  @override
  String get symbolRoundUp => 'Round up';

  @override
  String get symbolRoundToNearestInteger => 'Round to nearest integer';

  @override
  String get symbolDropTheFractionalPart => 'Drop the fractional part';

  @override
  String get symbolSmallerOfTwoValues => 'Smaller of two values';

  @override
  String get symbolLargerOfTwoValues => 'Larger of two values';

  @override
  String get symbolSineRadians => 'Sine (radians)';

  @override
  String get symbolCosineRadians => 'Cosine (radians)';

  @override
  String get symbolTangentRadians => 'Tangent (radians)';

  @override
  String get symbolInverseSine => 'Inverse sine';

  @override
  String get symbolInverseCosine => 'Inverse cosine';

  @override
  String get symbolInverseTangent => 'Inverse tangent';

  @override
  String get symbolHyperbolicSine => 'Hyperbolic sine';

  @override
  String get symbolHyperbolicCosine => 'Hyperbolic cosine';

  @override
  String get symbolHyperbolicTangent => 'Hyperbolic tangent';

  @override
  String get symbolInverseHyperbolicSine => 'Inverse hyperbolic sine';

  @override
  String get symbolInverseHyperbolicCosine => 'Inverse hyperbolic cosine';

  @override
  String get symbolInverseHyperbolicTangent => 'Inverse hyperbolic tangent';

  @override
  String get symbolDegreesToRadians => 'Degrees to radians';

  @override
  String get symbolNaturalLogarithm => 'Natural logarithm';

  @override
  String get symbolBase10Logarithm => 'Base-10 logarithm';

  @override
  String get symbolTenToAPower => 'Ten to a power';

  @override
  String get symbolAddition => 'Addition';

  @override
  String get symbolSubtraction => 'Subtraction';

  @override
  String get symbolMultiplication => 'Multiplication';

  @override
  String get symbolDivision => 'Division';

  @override
  String get symbolPowerOperator => 'Power operator';

  @override
  String get symbolRemainder => 'Remainder';

  @override
  String get symbolSpace => 'Space';

  @override
  String get symbolLessThan => 'Less than';

  @override
  String get symbolGreaterThan => 'Greater than';

  @override
  String get symbolLessThanOrEqual => 'Less than or equal';

  @override
  String get symbolGreaterThanOrEqual => 'Greater than or equal';

  @override
  String get symbolNotEqual => 'Not equal';

  @override
  String get symbolFloor => 'Floor';

  @override
  String get symbolCeiling => 'Ceiling';

  @override
  String get symbolRound => 'Round';

  @override
  String get symbolOpenParenthesisAutoCloses =>
      'Open parenthesis (auto-closes)';

  @override
  String get symbolOpenBracketAutoCloses => 'Open bracket (auto-closes)';

  @override
  String get symbolCloseBracket => 'Close bracket';

  @override
  String get symbolOpenBraceAutoCloses => 'Open brace (auto-closes)';

  @override
  String get symbolCloseBrace => 'Close brace';

  @override
  String get symbolArgumentSeparator => 'Argument separator';

  @override
  String get symbolPi => 'Pi';

  @override
  String get symbolGoldenRatio => 'Golden ratio';

  @override
  String get symbolTau2 => 'Tau (2π)';

  @override
  String get symbolPiOverTwo => 'Pi over two';

  @override
  String get symbolPiOverThree => 'Pi over three';

  @override
  String get symbolPiOverFour => 'Pi over four';

  @override
  String get symbolPiOverSix => 'Pi over six';

  @override
  String get symbolTwoPi => 'Two pi';

  @override
  String get symbolPlotVariableX => 'Plot variable x';

  @override
  String get symbolPlotVariableY => 'Plot variable y';

  @override
  String get symbolParameterTMapsToX => 'Parameter t (maps to x)';

  @override
  String get symbolBase2Logarithm => 'Base-2 logarithm';

  @override
  String get symbolCustomBaseLogarithmLogXBase =>
      'Custom-base logarithm log(x, base)';

  @override
  String get symbolCotangent => 'Cotangent';

  @override
  String get symbolSecant => 'Secant';

  @override
  String get symbolCosecant => 'Cosecant';

  @override
  String get symbolEqualTo1Or0 => 'Equal to (1 or 0)';

  @override
  String get symbolGammaFunction => 'Gamma function';

  @override
  String get symbolErrorFunction => 'Error function';

  @override
  String get symbolSincFunctionSinXX => 'Sinc function sin(x)/x';

  @override
  String get symbolSigmoid11EX => 'Sigmoid 1/(1+e^-x)';

  @override
  String get symbolUnitStepFunction => 'Unit step function';

  @override
  String get symbolSignFunction => 'Sign function';

  @override
  String get symbolClampValueToLoHi => 'Clamp value to [lo, hi]';

  @override
  String get symbolHypotenuseAB => 'Hypotenuse √(a²+b²)';

  @override
  String get symbolCombinationCNR => 'Combination C(n, r)';

  @override
  String get symbolPermutationPNR => 'Permutation P(n, r)';

  @override
  String get symbolGreatestCommonDivisor => 'Greatest common divisor';

  @override
  String get symbolLeastCommonMultiple => 'Least common multiple';

  @override
  String get symbolGaussianBellCurve => 'Gaussian bell curve';

  @override
  String get symbolDampedOscillation => 'Damped oscillation';

  @override
  String get symbolPiecewiseExpression => 'Piecewise expression';

  @override
  String get symbolImplicitCircleR2 => 'Implicit circle r=2';

  @override
  String get symbol3dRadialWave => '3D radial wave';

  @override
  String get symbolLogisticSCurve => 'Logistic S-curve';

  @override
  String get symbolBasic => 'Basic';

  @override
  String get symbolFunctions => 'Functions';

  @override
  String get symbolTrig => 'Trig';

  @override
  String get symbolLogExp => 'Log / Exp';

  @override
  String get symbolOperators => 'Operators';

  @override
  String get symbolCompare => 'Compare';

  @override
  String get symbolRounding => 'Rounding';

  @override
  String get symbolBrackets => 'Brackets';

  @override
  String get symbolConstants => 'Constants';

  @override
  String get symbolVariables => 'Variables';

  @override
  String get symbolAdvanced => 'Advanced';

  @override
  String get symbolTemplates => 'Templates';

  @override
  String get plotPresetDampedSine => 'damped sine';

  @override
  String get plotPresetFactorial => 'factorial';

  @override
  String get plotPreset3dParaboloid => '3D paraboloid';

  @override
  String get plotPreset3dWave => '3D wave';

  @override
  String get plotPreset3dRadialWave => '3D radial wave';

  @override
  String get plotPresetFftTwoTones => 'FFT two tones';

  @override
  String get plotPresetFftMixedTones => 'FFT mixed tones';

  @override
  String get plotPresetCircle => 'Circle';

  @override
  String get plotPresetEllipse => 'Ellipse';

  @override
  String get plotPresetLissajous => 'Lissajous';

  @override
  String get plotPresetSpiral => 'Spiral';

  @override
  String get plotPresetCardioid => 'Cardioid';

  @override
  String get plotPresetHeart => 'Heart';

  @override
  String get plotPresetAstroid => 'Astroid';

  @override
  String get plotPresetHypotrochoid => 'Hypotrochoid';

  @override
  String get plotPresetButterflySeed => 'Butterfly seed';

  @override
  String get plotPresetButterfly => 'Butterfly';

  @override
  String get plotPresetRose => 'Rose';

  @override
  String get plotPresetRose3 => 'Rose 3';

  @override
  String get plotPresetRose4 => 'Rose 4';

  @override
  String get plotPresetClover => 'Clover';

  @override
  String get plotPresetStar => 'Star';

  @override
  String get plotPresetArchimedeanSpiral => 'Archimedean spiral';

  @override
  String get plotPresetLemniscate => 'Lemniscate';

  @override
  String get plotPresetLimacon => 'Limacon';

  @override
  String get plotPresetConchoidSeed => 'Conchoid seed';

  @override
  String get plotPresetConchoid => 'Conchoid';

  @override
  String get plotPresetFermatSpiral => 'Fermat spiral';

  @override
  String get plotPresetHyperbola => 'Hyperbola';

  @override
  String get plotPresetParabola => 'Parabola';

  @override
  String get plotPresetSaddle => 'Saddle';

  @override
  String get plotPresetFoliumSeed => 'Folium seed';

  @override
  String get plotPresetFolium => 'Folium';

  @override
  String get plotPresetParaboloid => 'Paraboloid';

  @override
  String get plotPresetGaussian => 'Gaussian';

  @override
  String get plotPresetCircleLevels => 'Circle levels';

  @override
  String get plotPresetPeaksSeed => 'Peaks seed';

  @override
  String get plotPresetPeaks => 'Peaks';

  @override
  String get plotPresetExponentialGrowth => 'Exponential growth';

  @override
  String get plotPresetLogistic => 'Logistic';

  @override
  String get plotPresetDampedOscillator => 'Damped oscillator';

  @override
  String get plotPresetLotkaSeed => 'Lotka seed';

  @override
  String get plotPresetSlopeField => 'Slope field';

  @override
  String get plotPresetLinearField => 'Linear field';

  @override
  String get plotPresetCubicField => 'Cubic field';

  @override
  String get plotPresetVanDerPolSeed => 'Van der Pol seed';

  @override
  String get plotPresetRotation => 'Rotation';

  @override
  String get plotPresetSink => 'Sink';

  @override
  String get plotPresetSource => 'Source';

  @override
  String get plotPresetNonlinearSwirl => 'Nonlinear swirl';

  @override
  String get plotPresetX2Square => 'x^2 (square)';

  @override
  String get plotPresetX3Cube => 'x^3 (cube)';

  @override
  String get plotPresetXFactorial => 'x! (factorial)';

  @override
  String get plotPresetFloorXStaircase => 'floor(x) (staircase)';

  @override
  String get plotPresetCeilXStaircase => 'ceil(x) (staircase)';

  @override
  String get plotPresetXMod1Sawtooth => 'x mod 1 (sawtooth)';

  @override
  String get symbolEulerSNumber => 'Euler\'s number';

  @override
  String get symbolBase10OrCustomBaseLogarithm =>
      'Base-10 or custom-base logarithm';

  @override
  String get calendarToday => 'Today';

  @override
  String get calendarPrevious => 'Previous day';

  @override
  String get calendarNext => 'Next day';

  @override
  String get calendarInvalid => 'Check the date or day count (years 1–9999).';

  @override
  String get calendarShift => 'Days from date 1, e.g. +30 or -7';

  @override
  String calendarUse(Object date) {
    return '$date · use as date 2';
  }

  @override
  String historyDeletePrompt(Object count) {
    return 'Delete all $count entries? This cannot be undone.';
  }
}
