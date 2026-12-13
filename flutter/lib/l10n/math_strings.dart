import 'generated/app_localizations.dart';

/// Presentation dictionary. Never feed translated identifiers to a parser,
/// native engine, history codec or machine-readable export.
extension MathStrings on AppLocalizations {
  String mathTerm(String id) => switch (id) {
    "add" => mathAdd,
    "subtract" => mathSubtract,
    "multiply" => mathMultiply,
    "divide" => mathDivide,
    "power" => mathPower,
    "sin" => mathSin,
    "cos" => mathCos,
    "tan" => mathTan,
    "asin" => mathAsin,
    "acos" => mathAcos,
    "atan" => mathAtan,
    "atan2" => mathAtan2,
    "acot" => mathAcot,
    "cot" => mathCot,
    "sec" => mathSec,
    "csc" => mathCsc,
    "sinh" => mathSinh,
    "cosh" => mathCosh,
    "tanh" => mathTanh,
    "asinh" => mathAsinh,
    "acosh" => mathAcosh,
    "atanh" => mathAtanh,
    "exp" => mathExp,
    "log" => mathLog,
    "ln" => mathLn,
    "log2" => mathLog2,
    "log10" => mathLog10,
    "log1p" => mathLog1p,
    "exp2" => mathExp2,
    "expm1" => mathExpm1,
    "sqrt" => mathSqrt,
    "root" => mathRoot,
    "cbrt" => mathCbrt,
    "abs" => mathAbs,
    "conjugate" => mathConjugate,
    "factor" => mathFactor,
    "prime" => mathPrime,
    "not prime" => mathNotPrime,
    "gcd" => mathGcd,
    "lcm" => mathLcm,
    "fibonacci" => mathFibonacci,
    "modPow" => mathModpow,
    "totient" => mathTotient,
    "bitwise and" => mathBitwiseAnd,
    "bitwise or" => mathBitwiseOr,
    "bitwise xor" => mathBitwiseXor,
    "bitwise not" => mathBitwiseNot,
    "bitwise shl" => mathBitwiseShl,
    "bitwise shr" => mathBitwiseShr,
    "normal" => mathNormal,
    "t" => mathT,
    "chi2" => mathChi2,
    "f" => mathF,
    "binomial" => mathBinomial,
    "poisson" => mathPoisson,
    "loan" => mathLoan,
    "compound" => mathCompound,
    "npv" => mathNpv,
    "irr" => mathIrr,
    "depreciation" => mathDepreciation,
    "bond" => mathBond,
    "retirement" => mathRetirement,
    "combination" => mathCombination,
    "permutation" => mathPermutation,
    "complement" => mathComplement,
    "union" => mathUnion,
    "conditional" => mathConditional,
    "bayes" => mathBayes,
    "weekday" => mathWeekday,
    "difference" => mathDifference,
    "spmv" => mathSpmv,
    "conjugate-gradient" => mathConjugateGradient,
    "RK4" => mathRk4,
    "Euler" => mathEuler,
    "Improved-Euler" => mathImprovedEuler,
    "Midpoint" => mathMidpoint,
    "RKF45" => mathRkf45,
    "linear" => mathLinear,
    "polynomial" => mathPolynomial,
    "exponential" => mathExponential,
    "logarithmic" => mathLogarithmic,
    "nearest" => mathNearest,
    "lagrange" => mathLagrange,
    "newton" => mathNewton,
    "cubic-spline" => mathCubicSpline,
    "hermite" => mathHermite,
    "matrix" => mathMatrix,
    "determinant" => mathDeterminant,
    "inverse" => mathInverse,
    "transpose" => mathTranspose,
    "rref" => mathRref,
    "rank" => mathRank,
    "eigenvalues" => mathEigenvalues,
    "function" => mathFunction,
    "multi" => mathMulti,
    "parametric" => mathParametric,
    "polar" => mathPolar,
    "implicit" => mathImplicit,
    "surface" => mathSurface,
    "contour" => mathContour,
    "direction" => mathDirection,
    "field" => mathField,
    "vector" => mathVector,
    "fft" => mathFft,
    "statistics" => mathStatistics,
    "convolution" => mathConvolution,
    "complex" => mathComplex,
    "calendar" => mathCalendar,
    "finance" => mathFinance,
    "probability" => mathProbability,
    "table" => mathTable,
    "DERIVATIVE" => mathDerivative,
    "INTEGRAL" => mathIntegral,
    "LIMIT" => mathLimit,
    "AREA" => mathArea,
    "VOLUME" => mathVolume,
    "minimum" => mathMinimum,
    "maximum" => mathMaximum,
    "scan roots" => mathScanRoots,
    "tangent/normal" => mathTangentNormal,
    "bin" => mathBin,
    "oct" => mathOct,
    "dec" => mathDec,
    "hex" => mathHex,
    "pdf" => mathPdf,
    "cdf" => mathCdf,
    "ppf" => mathPpf,
    "ppf(input)" => mathPpfInput,
    "mean" => mathMean,
    "variance" => mathVariance,
    "median" => mathMedian,
    "sd" => mathSd,
    "point" => mathPoint,
    "tangent slope" => mathTangentSlope,
    "normal slope" => mathNormalSlope,
    "vertical" => mathVertical,
    "future value" => mathFutureValue,
    "NPV" => mathNpv1,
    "IRR" => mathIrr1,
    "annual depreciation" => mathAnnualDepreciation,
    "bond price" => mathBondPrice,
    "payment / month" => mathPaymentMonth,
    "total paid" => mathTotalPaid,
    "not found" => mathNotFound,
    "Native FFI" => mathNativeFfi,
    "Dart fallback" => mathDartFallback,
    "Dart native" => mathDartNative,
    "Dart Web" => mathDartWeb,
    "Dart engine" => mathDartEngine,
    "High-precision decimal" => mathHighPrecisionDecimal,
    "High-precision engine" => mathHighPrecisionEngine,
    "STD" => mathStd,
    "SCI" => mathSci,
    "DEG" => mathDeg,
    "RAD" => mathRad,
    "ncr" => mathNcr,
    "npr" => mathNpr,
    "mod" => mathMod,
    "hypot" => mathHypot,
    "sqrt2" => mathSqrt2,
    "pi" => mathPi,
    "phi" => mathPhi,
    "tau" => mathTau,
    "e" => mathE,
    "10ˣ" => math10,
    "eˣ" => mathE1,
    "P(not A)" => mathPNotA,
    "P(A or B)" => mathPAOrB,
    "P(A | evidence)" => mathPAEvidence,
    "P(A | B)" => mathPAB,
    "AND" => mathAnd,
    "OR" => mathOr,
    "XOR" => mathXor,
    "NaN" => mathNan,
    "Infinity" => mathInfinity,
    "-Infinity" => mathInfinity1,
    _ => id,
  };
  String? _knownProblem(String id) => switch (id) {
    "Adaptive area computation did not converge" =>
      problemAdaptiveAreaComputationDidNotConverge,
    "自适应面积计算未收敛。" => problemAdaptiveAreaComputationDidNotConverge,
    "Adaptive integration did not converge" =>
      problemAdaptiveIntegrationDidNotConverge,
    "自适应积分未收敛。" => problemAdaptiveIntegrationDidNotConverge,
    "Adaptive volume computation did not converge" =>
      problemAdaptiveVolumeComputationDidNotConverge,
    "自适应体积计算未收敛。" => problemAdaptiveVolumeComputationDidNotConverge,
    "Base must be between 2 and 36" => problemBaseMustBeBetween2And36,
    "进制必须介于 2 和 36 之间。" => problemBaseMustBeBetween2And36,
    "Bisection did not converge to a root" =>
      problemBisectionDidNotConvergeToARoot,
    "二分法未收敛到方程根。" => problemBisectionDidNotConvergeToARoot,
    "CG breakdown: p^T A p ≈ 0" => problemCgBreakdownPTAP0,
    "共轭梯度法无法继续：pᵀAp 接近 0。" => problemCgBreakdownPTAP0,
    "CG did not converge within max_iter iterations" =>
      problemCgDidNotConvergeWithinMaxIter,
    "共轭梯度法达到迭代上限仍未收敛。" => problemCgDidNotConvergeWithinMaxIter,
    "Complex division by zero" => problemComplexDivisionByZero,
    "复数除法中除数不能为零。" => problemComplexDivisionByZero,
    "Convolution workload too large" => problemConvolutionWorkloadTooLarge,
    "卷积计算规模过大。" => problemConvolutionWorkloadTooLarge,
    "Could not invert this Laplace transform" =>
      problemCouldNotInvertThisLaplaceTransform,
    "无法对该拉普拉斯变换求逆。" => problemCouldNotInvertThisLaplaceTransform,
    "Custom function recursion or evaluation limit exceeded" =>
      problemCustomFunctionRecursionOrEvaluationLimitExceeded,
    "自定义函数超过递归或计算次数上限。" =>
      problemCustomFunctionRecursionOrEvaluationLimitExceeded,
    "Derivative order must be non-negative" =>
      problemDerivativeOrderMustBeNonNegative,
    "导数阶数不能为负。" => problemDerivativeOrderMustBeNonNegative,
    "Derivative order too large (max 1000)" =>
      problemDerivativeOrderTooLargeMax1000,
    "导数阶数不能超过 1000。" => problemDerivativeOrderTooLargeMax1000,
    "Derivative order too large for numerical stability (max 400)" =>
      problemDerivativeOrderTooLargeForNumericalStability,
    "为保证数值稳定，导数阶数不能超过 400。" =>
      problemDerivativeOrderTooLargeForNumericalStability,
    "Division by zero" => problemDivisionByZero,
    "除数不能为零。" => problemDivisionByZero,
    "Division by zero (0^negative)" => problemDivisionByZero0Negative,
    "0 的负次幂会导致除零。" => problemDivisionByZero0Negative,
    "Equation solver did not converge" => problemEquationSolverDidNotConverge,
    "方程求解未收敛。" => problemEquationSolverDidNotConverge,
    "Error evaluating f(x,y)" => problemErrorEvaluatingFXY,
    "无法计算 f(x,y)。" => problemErrorEvaluatingFXY,
    "Error evaluating g(x,y)" => problemErrorEvaluatingGXY,
    "无法计算 g(x,y)。" => problemErrorEvaluatingGXY,
    "Expected at least one digit" => problemExpectedAtLeastOneDigit,
    "此处至少需要一个数字。" => problemExpectedAtLeastOneDigit,
    "Expression has too many tokens" => problemExpressionHasTooManyTokens,
    "表达式中的记号过多。" => problemExpressionHasTooManyTokens,
    "Expression too long" => problemExpressionTooLong,
    "表达式过长。" => problemExpressionTooLong,
    "Expression too long (max 799)" => problemExpressionTooLongMax799,
    "表达式过长，原生引擎上限为 799 个字符。" => problemExpressionTooLongMax799,
    "Extremum inputs must be finite and tolerance must be > 0" =>
      problemExtremumInputsMustBeFiniteAndTolerance,
    "求极值时输入必须有限，容差必须为正数。" => problemExtremumInputsMustBeFiniteAndTolerance,
    "Factorial overflow (max 170!)" => problemFactorialOverflowMax170,
    "阶乘结果溢出，最大支持 170!。" => problemFactorialOverflowMax170,
    "Factorial requires non-negative integer" =>
      problemFactorialRequiresNonNegativeInteger,
    "阶乘的参数必须是非负整数。" => problemFactorialRequiresNonNegativeInteger,
    "Function body too long (max 511)" => problemFunctionBodyTooLongMax511,
    "函数体长度不能超过 511。" => problemFunctionBodyTooLongMax511,
    "Function name must be alphanumeric or underscore" =>
      problemFunctionNameMustBeAlphanumericOrUnderscore,
    "函数名只能含英文字母、数字或下划线。" => problemFunctionNameMustBeAlphanumericOrUnderscore,
    "Function name must start with a letter or underscore" =>
      problemFunctionNameMustStartWithALetter,
    "函数名必须以英文字母或下划线开头。" => problemFunctionNameMustStartWithALetter,
    "Function name too long (max 31)" => problemFunctionNameTooLongMax31,
    "函数名长度不能超过 31。" => problemFunctionNameTooLongMax31,
    "Function not found" => problemFunctionNotFound,
    "没有找到该函数。" => problemFunctionNotFound,
    "Function requires parentheses and one argument" =>
      problemFunctionRequiresParenthesesAndOneArgument,
    "函数需要括号和一个参数。" => problemFunctionRequiresParenthesesAndOneArgument,
    "Function returned NaN during extremum search" =>
      problemFunctionReturnedNanDuringExtremumSearch,
    "求极值时函数返回了无效数值。" => problemFunctionReturnedNanDuringExtremumSearch,
    "Function returned a non-finite value during integration" =>
      problemFunctionReturnedANonFiniteValueDuring,
    "积分时函数返回非有限数值。" => problemFunctionReturnedANonFiniteValueDuring,
    "Functions in the native engine take one argument" =>
      problemFunctionsInTheNativeEngineTakeOne,
    "原生引擎中的函数只接受一个参数。" => problemFunctionsInTheNativeEngineTakeOne,
    "Identifier is too long" => problemIdentifierIsTooLong,
    "标识符过长。" => problemIdentifierIsTooLong,
    "Incomplete complex number" => problemIncompleteComplexNumber,
    "复数输入不完整。" => problemIncompleteComplexNumber,
    "Integer overflow in base conversion" =>
      problemIntegerOverflowInBaseConversion,
    "进制转换时整数溢出。" => problemIntegerOverflowInBaseConversion,
    "Integration bounds must be finite" => problemIntegrationBoundsMustBeFinite,
    "积分上下限必须为有限数值。" => problemIntegrationBoundsMustBeFinite,
    "Internal compiled-expression buffer is missing" =>
      problemInternalCompiledExpressionBufferIsMissing,
    "编译表达式缺少内部缓冲区。" => problemInternalCompiledExpressionBufferIsMissing,
    "Invalid CG tolerance" => problemInvalidCgTolerance,
    "共轭梯度法的容差无效。" => problemInvalidCgTolerance,
    "Invalid base conversion arguments" =>
      problemInvalidBaseConversionArguments,
    "进制转换参数无效。" => problemInvalidBaseConversionArguments,
    "Invalid bisection inputs" => problemInvalidBisectionInputs,
    "二分法输入无效。" => problemInvalidBisectionInputs,
    "Invalid complex number format" => problemInvalidComplexNumberFormat,
    "复数格式无效。" => problemInvalidComplexNumberFormat,
    "Invalid derivative point or step size" =>
      problemInvalidDerivativePointOrStepSize,
    "求导点或步长无效。" => problemInvalidDerivativePointOrStepSize,
    "Invalid digit for the given base" => problemInvalidDigitForTheGivenBase,
    "数字超出当前进制允许的范围。" => problemInvalidDigitForTheGivenBase,
    "Invalid expression" => problemInvalidExpression,
    "表达式无效。" => problemInvalidExpression,
    "Invalid expression cache argument" =>
      problemInvalidExpressionCacheArgument,
    "表达式缓存参数无效。" => problemInvalidExpressionCacheArgument,
    "Invalid expression compiler argument" =>
      problemInvalidExpressionCompilerArgument,
    "表达式编译参数无效。" => problemInvalidExpressionCompilerArgument,
    "Invalid expression: expected operand or operator" =>
      problemInvalidExpressionExpectedOperandOrOperator,
    "表达式缺少操作数或运算符。" => problemInvalidExpressionExpectedOperandOrOperator,
    "Invalid interval: a must be < b" => problemInvalidIntervalAMustBeB,
    "区间无效：a 必须小于 b。" => problemInvalidIntervalAMustBeB,
    "Invalid interval: a must be <= b" => problemInvalidIntervalAMustBeB1,
    "区间无效：a 不能大于 b。" => problemInvalidIntervalAMustBeB1,
    "Invalid number" => problemInvalidNumber,
    "数值无效。" => problemInvalidNumber,
    "Invalid solver inputs" => problemInvalidSolverInputs,
    "求解器输入无效。" => problemInvalidSolverInputs,
    "Jacobian evaluation failed" => problemJacobianEvaluationFailed,
    "雅可比矩阵计算失败。" => problemJacobianEvaluationFailed,
    "Jacobian evaluation returned NaN" => problemJacobianEvaluationReturnedNan,
    "雅可比矩阵包含无效数值。" => problemJacobianEvaluationReturnedNan,
    "Jacobian is singular (det=0). Try a different initial guess." =>
      problemJacobianIsSingularDet0TryA,
    "雅可比矩阵奇异，行列式为零。请换一个初始值。" => problemJacobianIsSingularDet0TryA,
    "Left and right limits differ (limit does not exist)" =>
      problemLeftAndRightLimitsDifferLimitDoes,
    "左右极限不同，因此极限不存在。" => problemLeftAndRightLimitsDifferLimitDoes,
    "Limit point and tolerance must be finite, with tolerance > 0" =>
      problemLimitPointAndToleranceMustBeFinite,
    "极限点和容差必须有限，且容差必须为正数。" => problemLimitPointAndToleranceMustBeFinite,
    "Limit point must be finite" => problemLimitPointMustBeFinite,
    "极限点必须为有限数值。" => problemLimitPointMustBeFinite,
    "Memory allocation failed" => problemMemoryAllocationFailed,
    "内存分配失败。" => problemMemoryAllocationFailed,
    "Mismatched parentheses" => problemMismatchedParentheses,
    "括号不匹配。" => problemMismatchedBrackets,
    "Missing 'i' in complex number" => problemMissingIInComplexNumber,
    "复数缺少虚数单位 i。" => problemMissingIInComplexNumber,
    "Missing operator between numbers" => problemMissingOperatorBetweenNumbers,
    "相邻数字之间缺少运算符。" => problemMissingOperatorBetweenNumbers,
    "Modulo by zero" => problemModuloByZero,
    "取余运算的除数不能为零。" => problemModuloByZero,
    "NULL argument in custom_func_define" =>
      problemNullArgumentInCustomFuncDefine,
    "自定义函数缺少参数。" => problemNullArgumentInCustomFuncDefine,
    "NULL expression" => problemNullExpression,
    "缺少表达式。" => problemNullExpression,
    "NULL parameter in solve_system_2d" => problemNullParameterInSolveSystem2d,
    "二元方程组缺少参数。" => problemNullParameterInSolveSystem2d,
    "NULL pointer argument" => problemNullPointerArgument,
    "内部计算缺少参数。" => problemNullPointerArgument,
    "Negative base with non-integer exponent" =>
      problemNegativeBaseWithNonIntegerExponent,
    "该负底数与非整数指数无法在当前实数范围内求值。" => problemNegativeBaseWithNonIntegerExponent,
    "Non-finite calculation result" => problemNonFiniteCalculationResult,
    "计算结果不是有限数。" => problemNonFiniteCalculationResult,
    "Non-finite vector element" => problemNonFiniteVectorElement,
    "向量中存在非有限数值。" => problemNonFiniteVectorElement,
    "ODE initial conditions and endpoint must be finite" =>
      problemOdeInitialConditionsAndEndpointMustBe,
    "微分方程的初始条件和终点必须为有限数值。" => problemOdeInitialConditionsAndEndpointMustBe,
    "Order must be non-negative" => problemOrderMustBeNonNegative,
    "阶数不能为负。" => problemOrderMustBeNonNegative,
    "Order too large (max 1000)" => problemOrderTooLargeMax1000,
    "阶数不能超过 1000。" => problemOrderTooLargeMax1000,
    "Out of memory" => problemOutOfMemory,
    "内存不足。" => problemOutOfMemory,
    "Output buffer too small" => problemOutputBufferTooSmall,
    "结果超出输出缓冲区。" => problemOutputBufferTooSmall,
    "Output buffer too small for negative sign" =>
      problemOutputBufferTooSmallForNegativeSign,
    "没有足够空间输出负号。" => problemOutputBufferTooSmallForNegativeSign,
    "RK4 solution overflow" => problemRk4SolutionOverflow,
    "四阶龙格－库塔法的解出现溢出。" => problemRk4SolutionOverflow,
    "Sequence length must be >= 1" => problemSequenceLengthMustBe1,
    "序列长度至少为 1。" => problemSequenceLengthMustBe1,
    "Sequence length too large (max 1000000)" =>
      problemSequenceLengthTooLargeMax1000000,
    "序列长度不能超过 1000000。" => problemSequenceLengthTooLargeMax1000000,
    "Simpson's rule requires even n >= 2" => problemSimpsonSRuleRequiresEvenN2,
    "辛普森积分法要求 n 为不小于 2 的偶数。" => problemSimpsonSRuleRequiresEvenN2,
    "Some evaluations failed in complex_array_evaluate" =>
      problemSomeEvaluationsFailedInComplexArrayEvaluate,
    "部分复数采样点计算失败。" => problemSomeEvaluationsFailedInComplexArrayEvaluate,
    "Sparse matrix duplicate sum overflow" =>
      problemSparseMatrixDuplicateSumOverflow,
    "稀疏矩阵的重复项求和溢出。" => problemSparseMatrixDuplicateSumOverflow,
    "Sparse matrix product overflow" => problemSparseMatrixProductOverflow,
    "稀疏矩阵乘法溢出。" => problemSparseMatrixProductOverflow,
    "Stack overflow (expression too complex)" =>
      problemStackOverflowExpressionTooComplex,
    "表达式过于复杂，计算栈已满。" => problemStackOverflowExpressionTooComplex,
    "Step size too small, denominator underflow" =>
      problemStepSizeTooSmallDenominatorUnderflow,
    "步长过小，导致分母下溢。" => problemStepSizeTooSmallDenominatorUnderflow,
    "Too many custom functions (max 64)" => problemTooManyCustomFunctionsMax64,
    "最多可定义 64 个自定义函数。" => problemTooManyCustomFunctionsMax64,
    "Unexpected character" => problemUnexpectedCharacter,
    "出现无法识别的字符。" => problemUnexpectedCharacter,
    "Unexpected trailing characters" => problemUnexpectedTrailingCharacters,
    "算式末尾有未识别的字符。" => problemUnexpectedTrailingCharacters,
    "Unknown function or identifier" => problemUnknownFunctionOrIdentifier,
    "函数或标识符无法识别。" => problemUnknownFunctionOrIdentifier,
    "Unknown operator" => problemUnknownOperator,
    "未知运算符。" => problemUnknownOperator,
    "Variables must be finite" => problemVariablesMustBeFinite,
    "变量必须为有限数值。" => problemVariablesMustBeFinite,
    "acos() domain error: argument must be in [-1, 1]" =>
      problemAcosDomainErrorArgumentMustBeIn,
    "acos 的参数必须介于 −1 和 1 之间。" => problemAcosDomainErrorArgumentMustBeIn,
    "asin() domain error: argument must be in [-1, 1]" =>
      problemAsinDomainErrorArgumentMustBeIn,
    "asin 的参数必须介于 −1 和 1 之间。" => problemAsinDomainErrorArgumentMustBeIn,
    "contour_grid_eval: invalid parameters" =>
      problemContourGridEvalInvalidParameters,
    "等高线网格参数无效。" => problemContourGridEvalInvalidParameters,
    "contour_grid_eval: invalid range" => problemContourGridEvalInvalidRange,
    "等高线网格范围无效。" => problemContourGridEvalInvalidRange,
    "f(a) and f(b) must have opposite signs" => problemFAAndFBMustHave,
    "二分法要求 f(a) 和 f(b) 异号。" => problemFAAndFBMustHave,
    "f(x,y) returned NaN at Euler" => problemFXYReturnedNanAtEuler,
    "欧拉法计算 f(x,y) 时出现无效数值。" => problemFXYReturnedNanAtEuler,
    "f(x,y) returned NaN at Improved Euler k1" =>
      problemFXYReturnedNanAtImproved,
    "改进欧拉法的 k1 阶段出现无效数值。" => problemFXYReturnedNanAtImproved,
    "f(x,y) returned NaN at Improved Euler k2" =>
      problemFXYReturnedNanAtImproved1,
    "改进欧拉法的 k2 阶段出现无效数值。" => problemFXYReturnedNanAtImproved1,
    "f(x,y) returned NaN at Midpoint k1" => problemFXYReturnedNanAtMidpoint,
    "中点法的 k1 阶段出现无效数值。" => problemFXYReturnedNanAtMidpoint,
    "f(x,y) returned NaN at Midpoint k2" => problemFXYReturnedNanAtMidpoint1,
    "中点法的 k2 阶段出现无效数值。" => problemFXYReturnedNanAtMidpoint1,
    "f(x,y) returned NaN at RK4 k1" => problemFXYReturnedNanAtRk4,
    "四阶龙格－库塔法的 k1 阶段出现无效数值。" => problemFXYReturnedNanAtRk4,
    "f(x,y) returned NaN at RK4 k2" => problemFXYReturnedNanAtRk41,
    "四阶龙格－库塔法的 k2 阶段出现无效数值。" => problemFXYReturnedNanAtRk41,
    "f(x,y) returned NaN at RK4 k3" => problemFXYReturnedNanAtRk42,
    "四阶龙格－库塔法的 k3 阶段出现无效数值。" => problemFXYReturnedNanAtRk42,
    "f(x,y) returned NaN at RK4 k4" => problemFXYReturnedNanAtRk43,
    "四阶龙格－库塔法的 k4 阶段出现无效数值。" => problemFXYReturnedNanAtRk43,
    "interp_akima: duplicate or too close x values" =>
      problemInterpAkimaDuplicateOrTooCloseX,
    "阿基马插值的横坐标重复或间距过小。" => problemInterpAkimaDuplicateOrTooCloseX,
    "interp_akima: need at least 2 data points" =>
      problemInterpAkimaNeedAtLeast2Data,
    "阿基马插值至少需要两个数据点。" => problemInterpAkimaNeedAtLeast2Data,
    "interp_akima: out of memory" => problemInterpAkimaOutOfMemory,
    "阿基马插值可用内存不足。" => problemInterpAkimaOutOfMemory,
    "interp_natural_spline: duplicate or too close x values" =>
      problemInterpNaturalSplineDuplicateOrTooClose,
    "自然样条插值的横坐标重复或间距过小。" => problemInterpNaturalSplineDuplicateOrTooClose,
    "interp_natural_spline: need at least 2 data points" =>
      problemInterpNaturalSplineNeedAtLeast2,
    "自然样条插值至少需要两个数据点。" => problemInterpNaturalSplineNeedAtLeast2,
    "interp_natural_spline: out of memory" =>
      problemInterpNaturalSplineOutOfMemory,
    "自然样条插值可用内存不足。" => problemInterpNaturalSplineOutOfMemory,
    "interp_natural_spline: singular tridiagonal system" =>
      problemInterpNaturalSplineSingularTridiagonalSystem,
    "自然样条插值遇到奇异三对角方程组。" => problemInterpNaturalSplineSingularTridiagonalSystem,
    "ln() domain error: argument must be > 0" =>
      problemLnDomainErrorArgumentMustBe0,
    "自然对数 ln 的参数必须大于零。" => problemLnDomainErrorArgumentMustBe0,
    "ln() domain error: |z| must be > 0" => problemLnDomainErrorZMustBe0,
    "复数对数 ln 要求模长大于零。" => problemLnDomainErrorZMustBe0,
    "log() domain error: argument must be > 0" =>
      problemLogDomainErrorArgumentMustBe0,
    "对数 log 的参数必须大于零。" => problemLogDomainErrorArgumentMustBe0,
    "n must be even and >= 2" => problemNMustBeEvenAnd2,
    "n 必须为不小于 2 的偶数。" => problemNMustBeEvenAnd2,
    "n too large (max 1000000)" => problemNTooLargeMax1000000,
    "n 不能超过 1000000。" => problemNTooLargeMax1000000,
    "n_steps must be >= 1" => problemNStepsMustBe1,
    "步数至少为 1。" => problemNStepsMustBe1,
    "n_steps too large (max 10000000)" => problemNStepsTooLargeMax10000000,
    "步数不能超过 10000000。" => problemNStepsTooLargeMax10000000,
    "s must be > 0 for Laplace transform of stable signals" =>
      problemSMustBe0ForLaplaceTransform,
    "稳定信号的拉普拉斯变换要求 s 大于零。" => problemSMustBe0ForLaplaceTransform,
    "solve_system_2d did not converge within max_iter iterations" =>
      problemSolveSystem2dDidNotConvergeWithin,
    "二元方程组达到迭代上限仍未收敛。" => problemSolveSystem2dDidNotConvergeWithin,
    "sparse_from_triplets: invalid dimensions or entry count" =>
      problemSparseFromTripletsInvalidDimensionsOrEntry,
    "稀疏矩阵的维度或条目数无效。" => problemSparseFromTripletsInvalidDimensionsOrEntry,
    "sparse_from_triplets: invalid index or value" =>
      problemSparseFromTripletsInvalidIndexOrValue,
    "稀疏矩阵包含无效索引或数值。" => problemSparseFromTripletsInvalidIndexOrValue,
    "sparse_solve_cg: dimension mismatch" =>
      problemSparseSolveCgDimensionMismatch,
    "稀疏共轭梯度法的维度不匹配。" => problemSparseSolveCgDimensionMismatch,
    "sparse_spmv: dimension mismatch" => problemSparseSpmvDimensionMismatch,
    "稀疏矩阵和向量的维度不匹配。" => problemSparseSpmvDimensionMismatch,
    "sqrt() domain error: argument must be >= 0" =>
      problemSqrtDomainErrorArgumentMustBe0,
    "平方根 sqrt 的参数不能为负。" => problemSqrtDomainErrorArgumentMustBe0,
    "t must be > 0 for inverse Laplace transform" =>
      problemTMustBe0ForInverseLaplace,
    "拉普拉斯逆变换要求 t 大于零。" => problemTMustBe0ForInverseLaplace,
    "tan() undefined at an odd multiple of pi/2" =>
      problemTanUndefinedAtAnOddMultipleOf,
    "π/2 的奇数倍处正切函数没有定义。" => problemTanUndefinedAtAnOddMultipleOf,
    "tol must be finite and > 0" => problemTolMustBeFiniteAnd0,
    "容差必须为正的有限数值。" => problemTolMustBeFiniteAnd0,
    "vector_field_grid_eval: invalid parameters" =>
      problemVectorFieldGridEvalInvalidParameters,
    "向量场网格参数无效。" => problemVectorFieldGridEvalInvalidParameters,
    "vector_field_grid_eval: invalid range" =>
      problemVectorFieldGridEvalInvalidRange,
    "向量场网格范围无效。" => problemVectorFieldGridEvalInvalidRange,
    "Add at least one definition such as f=x^2+1." =>
      problemAddAtLeastOneDefinitionSuchAs,
    "请至少添加一条函数定义，例如 f=x^2+1。" => problemAddAtLeastOneDefinitionSuchAs,
    "Backend is closed." => problemBackendIsClosed,
    "计算引擎已关闭。" => problemBackendIsClosed,
    "Custom function returned a non-finite value." =>
      problemCustomFunctionReturnedANonFiniteValue,
    "自定义函数返回非有限数值。" => problemCustomFunctionReturnedANonFiniteValue,
    "Derivative could not be evaluated." =>
      problemDerivativeCouldNotBeEvaluated,
    "无法计算导数。" => problemDerivativeCouldNotBeEvaluated,
    "Discount rate and cash flows must be finite and valid." =>
      problemDiscountRateAndCashFlowsMustBe,
    "贴现率和现金流必须是有效的有限数值。" => problemDiscountRateAndCashFlowsMustBe,
    "Enter a valid range and at least two rows." =>
      problemEnterAValidRangeAndAtLeast,
    "请输入有效范围，且至少设置两行。" => problemEnterAValidRangeAndAtLeast,
    "Enter four finite complex components." =>
      problemEnterFourFiniteComplexComponents,
    "请输入四个有限的复数分量。" => problemEnterFourFiniteComplexComponents,
    "Enter integer inputs." => problemEnterIntegerInputs,
    "请输入整数。" => problemEnterIntegerInputs,
    "Enter valid finance inputs." => problemEnterValidFinanceInputs,
    "请检查财务计算的输入。" => problemEnterValidFinanceInputs,
    "Enter valid probability inputs." => problemEnterValidProbabilityInputs,
    "请检查概率计算的输入。" => problemEnterValidProbabilityInputs,
    "Enter valid sparse dimensions and vectors." =>
      problemEnterValidSparseDimensionsAndVectors,
    "请输入有效的稀疏矩阵维度和向量。" => problemEnterValidSparseDimensionsAndVectors,
    "Enter x or a probability." => problemEnterXOrAProbability,
    "请输入 x 值或概率。" => problemEnterXOrAProbability,
    "Integral could not be evaluated." => problemIntegralCouldNotBeEvaluated,
    "无法计算积分。" => problemIntegralCouldNotBeEvaluated,
    "No finite extremum was found in the interval." =>
      problemNoFiniteExtremumWasFoundInThe,
    "区间内未找到有限极值。" => problemNoFiniteExtremumWasFoundInThe,
    "P(B) must be positive and bound the intersection." =>
      problemPBMustBePositiveAndBound,
    "P(B) 必须为正数，且不能小于交集概率。" => problemPBMustBePositiveAndBound,
    "Parameters must be numeric." => problemParametersMustBeNumeric,
    "参数必须为数字。" => problemParametersMustBeNumeric,
    "Preset catalog must be a JSON object." =>
      problemPresetCatalogMustBeAJsonObject,
    "预设目录必须为 JSON 对象。" => problemPresetCatalogMustBeAJsonObject,
    "Preset entries require label and expression." =>
      problemPresetEntriesRequireLabelAndExpression,
    "预设必须包含名称和表达式。" => problemPresetEntriesRequireLabelAndExpression,
    "Preset parameter ranges must increase." =>
      problemPresetParameterRangesMustIncrease,
    "预设参数的终点必须大于起点。" => problemPresetParameterRangesMustIncrease,
    "Preset secondary expressions must be strings." =>
      problemPresetSecondaryExpressionsMustBeStrings,
    "预设的第二条表达式必须是文本。" => problemPresetSecondaryExpressionsMustBeStrings,
    "Sparse matrix dimensions must be between 1 and 10000." =>
      problemSparseMatrixDimensionsMustBeBetween1,
    "稀疏矩阵的维度必须介于 1 和 10000 之间。" => problemSparseMatrixDimensionsMustBeBetween1,
    "The area could not be evaluated." => problemTheAreaCouldNotBeEvaluated,
    "无法计算面积。" => problemTheAreaCouldNotBeEvaluated,
    "The derivative could not be evaluated." =>
      problemTheDerivativeCouldNotBeEvaluated,
    "The equation solver did not converge." =>
      problemTheEquationSolverDidNotConverge,
    "The expression could not be evaluated." =>
      problemTheExpressionCouldNotBeEvaluated,
    "无法计算此表达式。" => problemTheExpressionCouldNotBeEvaluated,
    "The expression produced a non-finite value." =>
      problemTheExpressionProducedANonFiniteValue,
    "表达式的结果不是有限数。" => problemTheExpressionProducedANonFiniteValue,
    "The intersections could not be evaluated." =>
      problemTheIntersectionsCouldNotBeEvaluated,
    "无法计算交点。" => problemTheIntersectionsCouldNotBeEvaluated,
    "The limit does not exist or is not finite." =>
      problemTheLimitDoesNotExistOrIs,
    "极限不存在，或结果不是有限数。" => problemTheLimitDoesNotExistOrIs,
    "The operation could not be completed." =>
      problemTheOperationCouldNotBeCompleted,
    "无法完成本次计算。" => problemTheOperationCouldNotBeCompleted,
    "The signal contains a non-finite sample; convolution was cancelled." =>
      problemTheSignalContainsANonFiniteSample,
    "信号中存在非有限采样值，已取消卷积计算。" => problemTheSignalContainsANonFiniteSample,
    "This eigenvalue helper requires a 2×2 matrix." =>
      problemThisEigenvalueHelperRequiresA22,
    "此特征值计算器只支持 2×2 矩阵。" => problemThisEigenvalueHelperRequiresA22,
    "Vector dimension or finite values do not match matrix." =>
      problemVectorDimensionOrFiniteValuesDoNot,
    "请检查向量维度，以及每个元素是否为有限数值。" => problemVectorDimensionOrFiniteValuesDoNot,
    "Enter a finite x value, for example pi/2." =>
      problemEnterAFiniteXValueForExample,
    "x 值必须是有效的有限数值（支持输入如 pi/2）。" => problemEnterAFiniteXValueForExample,
    "Invalid binomial distribution parameters." =>
      problemInvalidBinomialDistributionParameters,
    "二项分布参数无效。" => problemInvalidBinomialDistributionParameters,
    "The intersection probability is inconsistent with the two events." =>
      problemTheIntersectionProbabilityIsInconsistentWithThe,
    "交集概率与两个事件的概率不相容。" =>
      problemTheIntersectionProbabilityIsInconsistentWithThe,
    "Use an 8-, 16- or 32-bit word." => problemUseAn816Or32Bit,
    "位宽必须为 8、16 或 32 位。" => problemUseAn816Or32Bit,
    "Invalid bond inputs." => problemInvalidBondInputs,
    "债券计算参数无效。" => problemInvalidBondInputs,
    "Invalid function table parameters." =>
      problemInvalidFunctionTableParameters,
    "函数表参数输入无效。" => problemInvalidFunctionTableParameters,
    "Convolution workload too large." => problemConvolutionWorkloadTooLarge1,
    "Convolution inputs must be finite." =>
      problemConvolutionInputsMustBeFinite,
    "卷积输入必须为有限数值。" => problemConvolutionInputsMustBeFinite,
    "Use finite endpoints in increasing order." =>
      problemUseFiniteEndpointsInIncreasingOrder,
    "参数范围必须为有限数值，且终点大于起点。" => problemUseFiniteEndpointsInIncreasingOrder,
    "Invalid compound interest inputs." => problemInvalidCompoundInterestInputs,
    "复利计算参数无效。" => problemInvalidCompoundInterestInputs,
    "Cannot divide a complex number by zero." =>
      problemCannotDivideAComplexNumberByZero,
    "Invalid depreciation inputs." => problemInvalidDepreciationInputs,
    "折旧计算参数无效。" => problemInvalidDepreciationInputs,
    "Mismatched brackets." => problemMismatchedBrackets,
    "The Fibonacci index must be between 0 and 100000." =>
      problemTheFibonacciIndexMustBeBetween0,
    "斐波那契序号必须在 0 到 100000 之间。" => problemTheFibonacciIndexMustBeBetween0,
    "Cannot evaluate this expression. Check the syntax and brackets." =>
      problemCannotEvaluateThisExpressionCheckTheSyntax,
    "无法计算该表达式，请检查语法或括号匹配。" => problemCannotEvaluateThisExpressionCheckTheSyntax,
    "Unknown bitwise operation." => problemUnknownBitwiseOperation,
    "未知的位运算类型。" => problemUnknownBitwiseOperation,
    "Unknown regression model." => problemUnknownRegressionModel,
    "未知的回归模型。" => problemUnknownRegressionModel,
    "Unknown complex operation." => problemUnknownComplexOperation,
    "未知的复数运算类型。" => problemUnknownComplexOperation,
    "Unknown temperature unit." => problemUnknownTemperatureUnit,
    "未知的温度单位。" => problemUnknownTemperatureUnit,
    "Unknown physical unit." => problemUnknownPhysicalUnit,
    "未知的物理单位。" => problemUnknownPhysicalUnit,
    "Invalid principal, rate or number of periods." =>
      problemInvalidPrincipalRateOrNumberOfPeriods,
    "本金、利率或期数参数无效。" => problemInvalidPrincipalRateOrNumberOfPeriods,
    "The modulus must be positive and the exponent non-negative." =>
      problemTheModulusMustBePositiveAndThe,
    "模数必须为正整数，且指数不能为负。" => problemTheModulusMustBePositiveAndThe,
    "The totient needs a positive integer." =>
      problemTheTotientNeedsAPositiveInteger,
    "欧拉函数要求输入正整数。" => problemTheTotientNeedsAPositiveInteger,
    "Only square matrices can be inverted." =>
      problemOnlySquareMatricesCanBeInverted,
    "求逆仅支持方阵。" => problemOnlySquareMatricesCanBeInverted,
    "Matrix entries must be finite." => problemMatrixEntriesMustBeFinite,
    "矩阵元素必须为有限数字。" => problemMatrixEntriesMustBeFinite,
    "This matrix is singular and has no inverse." =>
      problemThisMatrixIsSingularAndHasNo,
    "矩阵奇异（不可逆）。" => problemThisMatrixIsSingularAndHasNo,
    "Matrix rows must have the same number of columns." =>
      problemMatrixRowsMustHaveTheSameNumber,
    "矩阵每一行的列数必须相同。" => problemMatrixRowsMustHaveTheSameNumber,
    "Matrix dimensions cannot exceed 256." =>
      problemMatrixDimensionsCannotExceed256,
    "矩阵维度上限为 256。" => problemMatrixDimensionsCannotExceed256,
    "Matrix dimensions do not match." => problemMatrixDimensionsDoNotMatch,
    "矩阵维度不匹配。" => problemMatrixDimensionsDoNotMatch,
    "Matrix rows cannot be empty." => problemMatrixRowsCannotBeEmpty,
    "矩阵行不能为空。" => problemMatrixRowsCannotBeEmpty,
    "Enter sparse entries as row,column,value." =>
      problemEnterSparseEntriesAsRowColumnValue,
    "稀疏矩阵条目格式应为 行,列,值。" => problemEnterSparseEntriesAsRowColumnValue,
    "Sparse matrix index out of bounds." => problemSparseMatrixIndexOutOfBounds,
    "稀疏矩阵条目索引越界。" => problemSparseMatrixIndexOutOfBounds,
    "At most 64 functions can be defined." =>
      problemAtMost64FunctionsCanBeDefined,
    "自定义函数最多支持 64 个。" => problemAtMost64FunctionsCanBeDefined,
    "The determinant requires a square matrix." =>
      problemTheDeterminantRequiresASquareMatrix,
    "行列式仅支持方阵。" => problemTheDeterminantRequiresASquareMatrix,
    "Enter an expression." => problemEnterAnExpression,
    "表达式不能为空。" => problemEnterAnExpression,
    "The expression is too deeply nested." =>
      problemTheExpressionIsTooDeeplyNested,
    "表达式嵌套过深。" => problemTheExpressionIsTooDeeplyNested,
    "The expression exceeds 2048 characters." =>
      problemTheExpressionExceeds2048Characters,
    "表达式过长（最多 2048 字符）。" => problemTheExpressionExceeds2048Characters,
    "Too many nested operations." => problemTooManyNestedOperations,
    "表达式运算层数过多。" => problemTooManyNestedOperations,
    "The evidence probability P(B) must be positive." =>
      problemTheEvidenceProbabilityPBMustBe,
    "证据概率 P(B) 必须大于 0。" => problemTheEvidenceProbabilityPBMustBe,
    "Enter a date as YYYY-MM-DD." => problemEnterADateAsYyyyMmDd,
    "请使用 YYYY-MM-DD 日期格式。" => problemEnterADateAsYyyyMmDd,
    "Choose multiple curves before finding intersections." =>
      problemChooseMultipleCurvesBeforeFindingIntersections,
    "请切换到“多曲线”模式后再查找交点。" =>
      problemChooseMultipleCurvesBeforeFindingIntersections,
    "Use 0 ≤ r ≤ n." => problemUse0RN,
    "请确保 0 ≤ r ≤ n。" => problemUse0RN,
    "Enter at least one convolution kernel value." =>
      problemEnterAtLeastOneConvolutionKernelValue,
    "请至少输入一个卷积核数值。" => problemEnterAtLeastOneConvolutionKernelValue,
    "Enter a value to convert." => problemEnterAValueToConvert,
    "请输入需要转换的数值。" => problemEnterAValueToConvert,
    "Enter a nonempty matrix." => problemEnterANonemptyMatrix,
    "请输入非空矩阵。" => problemEnterANonemptyMatrix,
    "This digit is not valid in the source base." =>
      problemThisDigitIsNotValidInThe,
    "输入包含超出源进制范围的字符。" => problemThisDigitIsNotValidInThe,
    "The inputs do not give a valid posterior probability." =>
      problemTheInputsDoNotGiveAValid,
    "输入参数无法产生有效的后验概率。" => problemTheInputsDoNotGiveAValid,
    "Invalid date." => problemInvalidDate,
    "输入的日期无效。" => problemInvalidDate,
    "Choose a base between 2 and 36." => problemChooseABaseBetween2And36,
    "进制必须在 2 到 36 之间。" => problemChooseABaseBetween2And36,
    "Invalid retirement savings inputs." =>
      problemInvalidRetirementSavingsInputs,
    "退休储蓄计算参数无效。" => problemInvalidRetirementSavingsInputs,
    "Cannot divide by zero." => problemCannotDivideByZero,
    "Zero cannot be raised to this power." =>
      problemZeroCannotBeRaisedToThisPower,
    "0 不能进行该幂次运算。" => problemZeroCannotBeRaisedToThisPower,
    "Zero has no finite prime factorization." =>
      problemZeroHasNoFinitePrimeFactorization,
    "0 没有有限质因数分解。" => problemZeroHasNoFinitePrimeFactorization,
    "The logarithm of zero is undefined." =>
      problemTheLogarithmOfZeroIsUndefined,
    "0 的对数无定义。" => problemTheLogarithmOfZeroIsUndefined,
    "No finite intersections were found." =>
      problemNoFiniteIntersectionsWereFound,
    "未找到坐标有限的交点。" => problemNoFiniteIntersectionsWereFound,
    _ => null,
  };
  String symbolTitle(String title) => switch (title) {
    "Euler's number" => symbolEulerSNumber,
    "Base-10 or custom-base logarithm" => symbolBase10OrCustomBaseLogarithm,

    "Square" => pocketSquare,
    "Cube" => pocketCube,
    "Power: x^n" => symbolPowerXN,
    "Square root" => pocketRoot,
    "Absolute value" => symbolAbsoluteValue,
    "Reciprocal" => pocketReciprocal,
    "Factorial" => pocketFactorial,
    "Negate or subtract" => symbolNegateOrSubtract,
    "Exponential function" => symbolExponentialFunction,
    "Round down" => symbolRoundDown,
    "Round up" => symbolRoundUp,
    "Round to nearest integer" => symbolRoundToNearestInteger,
    "Drop the fractional part" => symbolDropTheFractionalPart,
    "Smaller of two values" => symbolSmallerOfTwoValues,
    "Larger of two values" => symbolLargerOfTwoValues,
    "Sine (radians)" => symbolSineRadians,
    "Cosine (radians)" => symbolCosineRadians,
    "Tangent (radians)" => symbolTangentRadians,
    "Inverse sine" => symbolInverseSine,
    "Inverse cosine" => symbolInverseCosine,
    "Inverse tangent" => symbolInverseTangent,
    "Hyperbolic sine" => symbolHyperbolicSine,
    "Hyperbolic cosine" => symbolHyperbolicCosine,
    "Hyperbolic tangent" => symbolHyperbolicTangent,
    "Inverse hyperbolic sine" => symbolInverseHyperbolicSine,
    "Inverse hyperbolic cosine" => symbolInverseHyperbolicCosine,
    "Inverse hyperbolic tangent" => symbolInverseHyperbolicTangent,
    "Degrees to radians" => symbolDegreesToRadians,
    "Natural logarithm" => symbolNaturalLogarithm,
    "Base-10 logarithm" => symbolBase10Logarithm,
    "Ten to a power" => symbolTenToAPower,
    "Addition" => symbolAddition,
    "Subtraction" => symbolSubtraction,
    "Multiplication" => symbolMultiplication,
    "Division" => symbolDivision,
    "Power operator" => symbolPowerOperator,
    "Remainder" => symbolRemainder,
    "Percent" => pocketPercent,
    "Equals" => pocketEquals,
    "Space" => symbolSpace,
    "Less than" => symbolLessThan,
    "Greater than" => symbolGreaterThan,
    "Less than or equal" => symbolLessThanOrEqual,
    "Greater than or equal" => symbolGreaterThanOrEqual,
    "Not equal" => symbolNotEqual,
    "Floor" => symbolFloor,
    "Ceiling" => symbolCeiling,
    "Round" => symbolRound,
    "Open parenthesis (auto-closes)" => symbolOpenParenthesisAutoCloses,
    "Close parenthesis" => pocketRight,
    "Open bracket (auto-closes)" => symbolOpenBracketAutoCloses,
    "Close bracket" => symbolCloseBracket,
    "Open brace (auto-closes)" => symbolOpenBraceAutoCloses,
    "Close brace" => symbolCloseBrace,
    "Argument separator" => symbolArgumentSeparator,
    "Pi" => symbolPi,
    "Golden ratio" => symbolGoldenRatio,
    "Tau (2π)" => symbolTau2,
    "Pi over two" => symbolPiOverTwo,
    "Pi over three" => symbolPiOverThree,
    "Pi over four" => symbolPiOverFour,
    "Pi over six" => symbolPiOverSix,
    "Two pi" => symbolTwoPi,
    "Plot variable x" => symbolPlotVariableX,
    "Plot variable y" => symbolPlotVariableY,
    "Parameter t (maps to x)" => symbolParameterTMapsToX,
    "Cube root" => pocketCubeRoot,
    "Base-2 logarithm" => symbolBase2Logarithm,
    "Custom-base logarithm log(x, base)" => symbolCustomBaseLogarithmLogXBase,
    "Cotangent" => symbolCotangent,
    "Secant" => symbolSecant,
    "Cosecant" => symbolCosecant,
    "Equal to (1 or 0)" => symbolEqualTo1Or0,
    "Gamma function" => symbolGammaFunction,
    "Error function" => symbolErrorFunction,
    "Sinc function sin(x)/x" => symbolSincFunctionSinXX,
    "Sigmoid 1/(1+e^-x)" => symbolSigmoid11EX,
    "Unit step function" => symbolUnitStepFunction,
    "Sign function" => symbolSignFunction,
    "Clamp value to [lo, hi]" => symbolClampValueToLoHi,
    "Hypotenuse √(a²+b²)" => symbolHypotenuseAB,
    "Combination C(n, r)" => symbolCombinationCNR,
    "Permutation P(n, r)" => symbolPermutationPNR,
    "Greatest common divisor" => symbolGreatestCommonDivisor,
    "Least common multiple" => symbolLeastCommonMultiple,
    "Gaussian bell curve" => symbolGaussianBellCurve,
    "Damped oscillation" => symbolDampedOscillation,
    "Piecewise expression" => symbolPiecewiseExpression,
    "Implicit circle r=2" => symbolImplicitCircleR2,
    "3D radial wave" => symbol3dRadialWave,
    "Logistic S-curve" => symbolLogisticSCurve,
    "Basic" => symbolBasic,
    "Functions" => symbolFunctions,
    "Trig" => symbolTrig,
    "Log / Exp" => symbolLogExp,
    "Operators" => symbolOperators,
    "Compare" => symbolCompare,
    "Rounding" => symbolRounding,
    "Brackets" => symbolBrackets,
    "Constants" => symbolConstants,
    "Variables" => symbolVariables,
    "Advanced" => symbolAdvanced,
    "Templates" => symbolTemplates,
    _ => title,
  };
  String presetTitle(String title) => switch (title) {
    "damped sine" => plotPresetDampedSine,
    "factorial" => plotPresetFactorial,
    "3D paraboloid" => plotPreset3dParaboloid,
    "3D wave" => plotPreset3dWave,
    "3D radial wave" => plotPreset3dRadialWave,
    "FFT two tones" => plotPresetFftTwoTones,
    "FFT mixed tones" => plotPresetFftMixedTones,
    "Circle" => plotPresetCircle,
    "Ellipse" => plotPresetEllipse,
    "Lissajous" => plotPresetLissajous,
    "Spiral" => plotPresetSpiral,
    "Cardioid" => plotPresetCardioid,
    "Heart" => plotPresetHeart,
    "Astroid" => plotPresetAstroid,
    "Hypotrochoid" => plotPresetHypotrochoid,
    "Butterfly seed" => plotPresetButterflySeed,
    "Butterfly" => plotPresetButterfly,
    "Rose" => plotPresetRose,
    "Rose 3" => plotPresetRose3,
    "Rose 4" => plotPresetRose4,
    "Clover" => plotPresetClover,
    "Star" => plotPresetStar,
    "Archimedean spiral" => plotPresetArchimedeanSpiral,
    "Lemniscate" => plotPresetLemniscate,
    "Limacon" => plotPresetLimacon,
    "Conchoid seed" => plotPresetConchoidSeed,
    "Conchoid" => plotPresetConchoid,
    "Fermat spiral" => plotPresetFermatSpiral,
    "Hyperbola" => plotPresetHyperbola,
    "Parabola" => plotPresetParabola,
    "Saddle" => plotPresetSaddle,
    "Folium seed" => plotPresetFoliumSeed,
    "Folium" => plotPresetFolium,
    "Paraboloid" => plotPresetParaboloid,
    "Gaussian" => plotPresetGaussian,
    "Circle levels" => plotPresetCircleLevels,
    "Peaks seed" => plotPresetPeaksSeed,
    "Peaks" => plotPresetPeaks,
    "Exponential growth" => plotPresetExponentialGrowth,
    "Logistic" => plotPresetLogistic,
    "Damped oscillator" => plotPresetDampedOscillator,
    "Lotka seed" => plotPresetLotkaSeed,
    "Slope field" => plotPresetSlopeField,
    "Linear field" => plotPresetLinearField,
    "Cubic field" => plotPresetCubicField,
    "Van der Pol seed" => plotPresetVanDerPolSeed,
    "Rotation" => plotPresetRotation,
    "Sink" => plotPresetSink,
    "Source" => plotPresetSource,
    "Nonlinear swirl" => plotPresetNonlinearSwirl,
    "x^2 (square)" => plotPresetX2Square,
    "x^3 (cube)" => plotPresetX3Cube,
    "x! (factorial)" => plotPresetXFactorial,
    "floor(x) (staircase)" => plotPresetFloorXStaircase,
    "ceil(x) (staircase)" => plotPresetCeilXStaircase,
    "x mod 1 (sawtooth)" => plotPresetXMod1Sawtooth,
    _ => title,
  };
  bool get isChinese => localeName.startsWith('zh');

  /// Only engine-authored errors reach this boundary. Do not translate a
  /// user formula, identifier, result payload or imported CSV in place.
  String backendError(String message) {
    final raw = message
        .replaceFirst(RegExp(r'^FormatException:\s*'), '')
        .trim();
    final known = _knownProblem(raw);
    if (known != null) return known;
    final range = RegExp(r'^第 (\d+) 个字符处(.+)。$').firstMatch(raw);
    if (range != null) {
      final text = range[2]!;
      final token = RegExp(r'"([^"]+)"').firstMatch(text);
      return resultLocation(
        range[1]!,
        token != null
            ? missingToken(token[1]!)
            : text.contains('缺少')
            ? missingDecimal
            : text.contains('格式')
            ? invalidNumber
            : badCharacter,
      );
    }
    final name = RegExp(r'^未知函数 "([^"]+)"').firstMatch(raw);
    if (name != null) return unknownName(name[1]!);
    final custom = RegExp(r'^自定义函数 (\w+) ').firstMatch(raw);
    if (custom != null) return invalidCall(custom[1]!);
    final arity = RegExp(r'^函数 (\w+) 需要 ([\d–]+) 个参数，当前传入 (\d+) 个')
        .firstMatch(raw);
    if (arity != null) return missingArg(arity[1]!, arity[2]!, arity[3]!);
    final probability = RegExp(r'^(.+) 必须在 0 到 1 之间').firstMatch(raw);
    if (probability != null) return domainBound(probability[1]!);
    final native = RegExp(
      r'^(?:Error|Exception|Native FFI|Native|Calculation error):\s*(.+)$',
    ).firstMatch(raw);
    if (native != null) return _knownProblem(native[1]!) ?? raw;
    // Unknown future diagnostics stay visible rather than losing information.
    return raw;
  }

  String backendTitle(String raw) {
    if (raw.startsWith('Dial · ')) {
      final parts = raw.split(' · ');
      if (parts.length == 3) {
        return infoBackend(mathTerm(parts[1]), mathTerm(parts[2]));
      }
    }
    return mathTerm(switch (raw) {
      'Dart 计算引擎' => 'Dart engine',
      '高精度十进制' => 'High-precision decimal',
      '高精度计算引擎' => 'High-precision engine',
      _ => raw,
    });
  }

  String historyTitle(String raw) {
    final colon = raw.indexOf(': ');
    if (colon > 0 && colon < 48) {
      final prefix = raw.substring(0, colon),
          payload = raw.substring(colon + 2);
      if (prefix.endsWith(' fit')) {
        return histFit(
          mathTerm(prefix.substring(0, prefix.length - 4)),
          payload,
        );
      }
      final name = mathTerm(prefix);
      if (name != prefix) return '$name：$payload';
    }
    final sparse = RegExp(r'^([\w-]+) sparse matrix$').firstMatch(raw);
    if (sparse != null) return histSparse(mathTerm(sparse[1]!));
    final action = RegExp(
      r'^(complex|probability|finance|calendar|table) (.+)$',
    ).firstMatch(raw);
    if (action != null && isChinese) {
      return '${mathTerm(action[1]!)}：${mathTerm(action[2]!)}';
    }
    final fit = RegExp(r'^([\w-]+) interpolation at x=(.+)$').firstMatch(raw);
    if (fit != null) return histInterpolate(mathTerm(fit[1]!), fit[2]!);
    final distribution = RegExp(r'^([\w-]+) distribution at x=(.+)$')
        .firstMatch(raw);
    if (distribution != null) {
      return histDistribution(mathTerm(distribution[1]!), distribution[2]!);
    }
    final series = RegExp(r'^Taylor\((.+), x=(.+), order=(.+)\)$')
        .firstMatch(raw);
    if (series != null) return histTaylor(series[1]!, series[2]!, series[3]!);
    final base = RegExp(r'^(.+) \((\d+) 进制 → (\d+) 进制\)$').firstMatch(raw);
    if (base != null) return histBase(base[1]!, base[2]!, base[3]!);
    if (raw.startsWith('dy/dx = ')) {
      final at = raw.lastIndexOf(' (');
      if (at > 0 && raw.endsWith(')')) {
        final methods = raw
            .substring(at + 2, raw.length - 1)
            .split(', ')
            .map(mathTerm)
            .join(isChinese ? '、' : ', ');
        return '${raw.substring(0, at)} ($methods)';
      }
    }
    return raw;
  }

  /// Format *structured* results separately from the stored value. Keep
  /// identifiers such as x, π, R², probability arguments and unit codes.
  String mathOutput(String raw) {
    if (!isChinese) return raw;
    if (const {
      'prime',
      'not prime',
      'not found',
      'NaN',
      'Infinity',
      '-Infinity',
    }.contains(raw)) {
      return mathTerm(raw);
    }
    final days = RegExp(r'^(-?\d+) days$').firstMatch(raw);
    if (days != null) return pocketDays(days[1]!);
    return raw.replaceAllMapped(
      RegExp(
        r'(^|[\n;,]\s*)([A-Za-z ]+[A-Za-z/ ]*|P\([^)=]+\)|ppf\(input\)) = ([^\n;,]+)',
      ),
      (m) {
        final data = m[3]!;
        return '${m[1]}${mathTerm(m[2]!)} = ${const {'vertical', 'not found', 'Infinity', 'NaN'}.contains(data) ? mathTerm(data) : data}';
      },
    );
  }
}
