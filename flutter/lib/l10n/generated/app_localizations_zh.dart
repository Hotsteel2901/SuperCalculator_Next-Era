// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '超级计算器 · 新纪元';

  @override
  String get home => '首页';

  @override
  String get plotting => '绘图';

  @override
  String get calculus => '微积分';

  @override
  String get equations => '方程';

  @override
  String get ode => '微分方程';

  @override
  String get signals => '信号处理';

  @override
  String get dataAnalysis => '数据分析';

  @override
  String get statistics => '统计概率';

  @override
  String get linearAlgebra => '线性代数';

  @override
  String get tools => '工具';

  @override
  String get settings => '设置';

  @override
  String get about => '关于';

  @override
  String get welcomeTitle => '一个工作台，清晰探索数学';

  @override
  String get welcomeBody =>
      'SuperCalculator - Next Era 将函数与多曲线绘图、参数控制、交点标记和自由坐标标点，与微积分、方程、ODE、数据、矩阵和金融计算统一起来。';

  @override
  String get openPlotter => '打开绘图工作台';

  @override
  String get migrationStatus => '新纪元 v8.0.0';

  @override
  String get expression => '表达式';

  @override
  String get argumentX => 'x 值';

  @override
  String get evaluate => '计算';

  @override
  String get clear => '清空';

  @override
  String get quickExamples => '快速示例';

  @override
  String get result => '结果';

  @override
  String get plotPreview => '绘图预览';

  @override
  String get backend => '计算后端';

  @override
  String get nativeFfi => '原生 FFI';

  @override
  String get wasm => 'WebAssembly';

  @override
  String get dartFallback => 'Dart 回退';

  @override
  String get ready => '就绪';

  @override
  String get computing => '计算中…';

  @override
  String get invalidExpression => '无法计算此表达式。';

  @override
  String get noResult => '输入表达式后点击计算。';

  @override
  String get featureComingSoon => '此能力属于 Next Era 功能集，将持续接入原生与可替换计算后端。';

  @override
  String get aboutBody =>
      'SuperCalculator - Next Era 使用 Flutter 应用壳、可替换的原生与 Dart 计算后端，并保留共享 C 核心及旧平台能力。';

  @override
  String versionLabel(Object version) {
    return '版本 $version';
  }

  @override
  String get version => '8.0.0';

  @override
  String plotPoints(Object count) {
    return '已采样 $count 个点';
  }

  @override
  String accessibilityPlotSummary(Object count, Object expression) {
    return '表达式 $expression 的函数图，共有 $count 个有效采样点。';
  }

  @override
  String get settingsSubtitle => '主题、Material You 动态取色与 Expressive 强度。';

  @override
  String get appearance => '外观';

  @override
  String get themeMode => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get monetTitle => 'Material You 动态取色';

  @override
  String get monetDescription => '从壁纸与系统强调色派生配色。';

  @override
  String get monetUnavailable => '当前设备不支持。';

  @override
  String get expressiveIntensity => 'Expressive 强度';

  @override
  String get intensityFoundational => '基础';

  @override
  String get intensityExcellent => '出色';

  @override
  String get intensityTransformative => '变革';

  @override
  String get intensityFoundationalDescription => '清晰与熟悉优先。';

  @override
  String get intensityExcellentDescription => '在保留既有模式的前提下强化色彩、字体与形状。';

  @override
  String get intensityTransformativeDescription =>
      '为高光时刻采用更大胆的形状与动效，同时保持同样的无障碍契约。';

  @override
  String get aboutTagline => '跨平台科学计算与函数绘图工作台。';

  @override
  String get aboutAuthor => '作者';

  @override
  String get aboutSourceCode => '源代码';

  @override
  String get aboutLicense => '许可';

  @override
  String get licenseName => 'GNU Affero 通用公共许可证 v3.0 或更高版本';

  @override
  String get licenseView => '查看许可';

  @override
  String get aboutBuiltWith => '使用 Flutter、Riverpod 与可替换的 C/Dart 计算后端构建。';

  @override
  String get copyLink => '复制链接';

  @override
  String get linkCopied => '链接已复制到剪贴板。';

  @override
  String get linkOpenFailed => '无法打开链接，已改为复制。';

  @override
  String get pocket => '普通计算器';

  @override
  String get pocketHint => '四则运算、科学函数与记忆';

  @override
  String get standardMode => '普通';

  @override
  String get scienceMode => '科学';

  @override
  String get pocketMore => '更多计算工具';

  @override
  String get pocketInput => '表达式，可用下方按键输入';

  @override
  String get pocketAnswer => '当前结果';

  @override
  String get pocketRecents => '计算记录';

  @override
  String get pocketRecall => '回填表达式';

  @override
  String get pocketRecallValue => '使用结果';

  @override
  String get pocketNoHistory => '按等号后，这里会显示计算记录。';

  @override
  String get pocketAutoOff => '目前未开启历史记录。';

  @override
  String get pocketCopied => '已复制结果';

  @override
  String get pocketShare => '分享算式和结果';

  @override
  String get pocketCopy => '复制结果';

  @override
  String get pocketPaste => '在光标处粘贴';

  @override
  String get pocketEmptyClipboard => '剪贴板没有可读取的文本';

  @override
  String get pocketHistory => '历史与记忆';

  @override
  String get pocketShareUnavailable => '系统分享不可用，已复制算式和结果。';

  @override
  String get pocketQuick => '智能快捷输入';

  @override
  String get pocketKeys => '键盘快捷键';

  @override
  String get pocketKeysDetail =>
      '回车或等号计算，Esc 清空，Delete 清除当前数，退格逐字删除，F9 切换正负。Ctrl+C / V / Z / Y 复制、粘贴、撤销和重做；Ctrl+I 打开智能快捷输入。';

  @override
  String get pocketRule =>
      '普通模式按运算键时依次结算，200 + 10% 得 220，再按等号重复最后一步。科学模式与整段粘贴的算式按优先级计算。科学模式中的百分号表示除以 100，余数使用 mod。';

  @override
  String get pocketMemory => '记忆';

  @override
  String get pocketMemoryOff => '记忆为空';

  @override
  String get memoryClear => '清除记忆';

  @override
  String get memoryRecall => '读取记忆';

  @override
  String get memoryAdd => '记忆加';

  @override
  String get memorySubtract => '记忆减';

  @override
  String get memorySave => '存入记忆';

  @override
  String get pocketBackspace => '退格';

  @override
  String get pocketClearAll => '清空算式';

  @override
  String get pocketClearEntry => '清除当前数';

  @override
  String get pocketSign => '切换正负';

  @override
  String get pocketDecimal => '小数点';

  @override
  String get pocketEquals => '等于';

  @override
  String get pocketAdd => '加';

  @override
  String get pocketSubtract => '减';

  @override
  String get pocketMultiply => '乘';

  @override
  String get pocketDivide => '除';

  @override
  String get pocketPercent => '百分比';

  @override
  String get pocketScientificPercent => '除以一百';

  @override
  String get pocketPower => '乘方';

  @override
  String get pocketSquare => '平方';

  @override
  String get pocketCube => '立方';

  @override
  String get pocketRoot => '平方根';

  @override
  String get pocketCubeRoot => '立方根';

  @override
  String get pocketReciprocal => '倒数';

  @override
  String get pocketFactorial => '阶乘';

  @override
  String get pocketLeft => '左括号';

  @override
  String get pocketRight => '右括号';

  @override
  String get pocketExponent => '科学计数指数';

  @override
  String get pocketFraction => '分数';

  @override
  String get pocketNotation => '科学计数法';

  @override
  String get pocketAnswerKey => '上次结果';

  @override
  String get pocketDegrees => '角度';

  @override
  String get pocketRadians => '弧度';

  @override
  String get pocketExact => '精确';

  @override
  String get pocketApprox => '近似';

  @override
  String get pocketAlt => '反函数与双曲';

  @override
  String get pocketFn => '常用函数';

  @override
  String get pocketExtras => '常数与排列组合';

  @override
  String get pocketUndo => '撤销';

  @override
  String get pocketRedo => '重做';

  @override
  String get pocketRadix => '程序员';

  @override
  String get pocketSummary => '统计';

  @override
  String get pocketDate => '日期差';

  @override
  String get pocketConvert => '单位换算';

  @override
  String get pocketDates => '请选择两个日期';

  @override
  String pocketDays(Object days) {
    return '相差 $days 天';
  }

  @override
  String get pocketUse => '带回计算器';

  @override
  String get pocketNumber => '有符号整数';

  @override
  String get pocketData => '请输入以空格或逗号分隔的数据';

  @override
  String get pocketSum => '总和';

  @override
  String get pocketMean => '平均值';

  @override
  String get pocketCount => '数据个数';

  @override
  String get pocketMedian => '中位数';

  @override
  String get pocketStd => '总体标准差';

  @override
  String get pocketSampleStd => '样本标准差';

  @override
  String get pocketMin => '最小值';

  @override
  String get pocketMax => '最大值';

  @override
  String get pocketBase2 => '二进制';

  @override
  String get pocketBase8 => '八进制';

  @override
  String get pocketBase10 => '十进制';

  @override
  String get pocketBase16 => '十六进制';

  @override
  String get pocketWord => '字长';

  @override
  String get pocketNot => '按位取反';

  @override
  String get pocketShiftLeft => '左移一位';

  @override
  String get pocketShiftRight => '右移一位';

  @override
  String get pocketBitHint => '按有符号补码计算，移位结果按所选字长截断。';

  @override
  String get issueEmpty => '请先输入算式。';

  @override
  String get issueLength => '算式超出输入长度限制。';

  @override
  String get issueSyntax => '请检查标记位置的语法。';

  @override
  String get issueIncompleteExponent => '请补全 E 后的指数。';

  @override
  String get issueVariable => '请补上变量值，或改用绘图。';

  @override
  String get issueDivisionByZero => '除数不能为零。';

  @override
  String get issueDomain => '当前参数超出实数定义域。';

  @override
  String get issueOverflow => '数值溢出或不是有限数。';

  @override
  String get issueAnglePole => '这个角度没有定义，请检查角度或弧度设置。';

  @override
  String get issueMemoryEmpty => '还没有记忆值。';

  @override
  String get issueIntegerRequired => '请输入符合进制与字长范围的整数。';

  @override
  String get issueLimit => '计算超出安全范围，请缩短算式或减少嵌套。';

  @override
  String get assistNumeric => '数字';

  @override
  String get assistSymbols => '符号';

  @override
  String get assistRecent => '最近使用';

  @override
  String get assistTemplate => '模板';

  @override
  String get assistConstant => '常量';

  @override
  String get assistVariable => '变量';

  @override
  String get assistFunction => '函数';

  @override
  String get assistOperator => '运算符';

  @override
  String get assistUnit => '单位换算';

  @override
  String get assistSlot => '下一参数';

  @override
  String get assistPaste => '粘贴并统一数学符号';

  @override
  String get assistApply => '采纳此项修改';

  @override
  String assistRange(Object first, Object last) {
    return '第 $first–$last 位';
  }

  @override
  String get assistHint => 'Alt+1 至 3 采纳 · Tab 进入下一参数';

  @override
  String get assistIme => '完成输入法组词后再显示建议。';

  @override
  String get assistReady => '输入数字或选择函数';

  @override
  String get assistMore => '查看输入建议';

  @override
  String get assistWhy => '为什么这样修改？';

  @override
  String get assistEditor => '编辑算式';

  @override
  String get assistEmpty => '没有匹配项，可尝试数字、函数或单位。';

  @override
  String get assistClose => '关闭面板';

  @override
  String get assistMoveLeft => '光标左移';

  @override
  String get assistMoveRight => '光标右移';

  @override
  String get assistRatio => '插入分子和分母';

  @override
  String get assistFixSymbols => '将全角或数学符号转为标准写法。';

  @override
  String get assistFixMismatch => '左右括号不匹配，请选择保留哪一边。';

  @override
  String get assistFixMissingClose => '括号没有闭合，可补上右括号或移除左括号。';

  @override
  String get assistFixExtraClose => '右括号没有对应的左括号。';

  @override
  String get assistFixEmptySlot => '参数为空，请在该位置输入数值。';

  @override
  String get assistFixMissingComma => '参数之间可能缺少逗号，也可能是乘法。';

  @override
  String get assistFixOperators => '运算符冲突，请选择保留哪一个。';

  @override
  String get assistFixDecimal => '同一个数字中有两个小数点。';

  @override
  String get assistFixExponent => '科学计数缺少指数；若表示自然常数，请明确写出乘号。';

  @override
  String get assistFixSpelling => '函数名未识别，是否想用以下函数？';

  @override
  String get assistFixArity => '请核对函数需要的参数个数。';

  @override
  String get assistFixImplicit => '发现隐式乘法，是否显示乘号？';

  @override
  String get assistFixDomain => '当前输入或预览点没有有限结果，请核对定义域。';

  @override
  String get assistFixZero => '请检查除数，除数不能为零。';

  @override
  String get assistFixPole => '当前角度没有定义，请核对角度与弧度，切换须手动确认。';

  @override
  String get assistFixLimit => '输入过长或嵌套过深。';

  @override
  String get assistFixSyntax => '请检查标记位置，再进行计算。';

  @override
  String get assistFixMissingValue => '运算符后缺少数值。';

  @override
  String get assistFixAmbiguous => '相邻数字可能表示乘法，也可能属于同一个数。';

  @override
  String get assistFixAssignment => '这里仅需等号右边的表达式。';

  @override
  String get assistFixAbsolute => '这里可能表示绝对值，可改写为 abs(…)。';

  @override
  String get uiDeterminantA => 'det(A)';

  @override
  String get uiInverseA => 'A 的逆矩阵';

  @override
  String get uiTransposeA => 'A 的转置';

  @override
  String get uiAB => 'A + B';

  @override
  String get uiAB1 => 'A − B';

  @override
  String get uiAB2 => 'A × B';

  @override
  String get uiRrefA => 'A 的最简阶梯形';

  @override
  String get uiRankA => 'A 的秩';

  @override
  String get uiEigenvaluesA22 => 'A 的特征值（2×2）';

  @override
  String get uiDenseMatrixOperationsWithPivotingAndDimension =>
      '支持主元选取和维度检查的稠密矩阵运算。';

  @override
  String get uiMatrixWorkspace => '矩阵工作区';

  @override
  String get uiMatrixA => '矩阵 A';

  @override
  String get uiRowsUseAndCellsUseCommas1 => '使用 ; 分隔行、逗号分隔元素：1,2;3,4';

  @override
  String get uiMatrixB => '矩阵 B';

  @override
  String get uiOperation => '运算';

  @override
  String get uiRun => '执行';

  @override
  String get uiSparseMatrixTools => '稀疏矩阵工具';

  @override
  String get uiCooEntriesUseRowColumnValueSeparate => 'COO 格式为 行,列,值；使用分号分隔条目。';

  @override
  String get uiCooEntries => 'COO 条目';

  @override
  String get uiRunSparse => '执行稀疏运算';

  @override
  String get uiConjugateGradientDidNotConverge => '共轭梯度未收敛。';

  @override
  String get uiSparseOperationFailed => '稀疏运算失败。';

  @override
  String get uiTheMatrixOperationFailed => '矩阵运算失败。';

  @override
  String get uiHistory => '历史记录';

  @override
  String get uiRecordingIsOffNothingNewIsStored => '已关闭记录 —— 不会保存新的结果。';

  @override
  String get uiCopyJson => '复制 JSON';

  @override
  String get uiAutomaticRecordingIsDisabledInSettingsInput =>
      '自动记录已在“设置 › 输入”中关闭。';

  @override
  String get uiRecentCalculations => '最近计算';

  @override
  String get uiNoCalculationsYet => '暂无计算记录。';

  @override
  String get uiEvaluateAPlotOrAnExpressionTo => '计算一个表达式或绘图后，这里就会出现记录。';

  @override
  String get uiCopyCsv => '复制 CSV';

  @override
  String get uiClearHistory => '清空历史';

  @override
  String get uiStorageIsBestEffortPrivateBrowsingOr =>
      '存储采用尽力而为策略；隐私浏览或受限配置可能只保留当前会话。';

  @override
  String get uiDeleteEntry => '删除该条';

  @override
  String get uiCalculation => '计算详情';

  @override
  String get uiAdvancedTools => '高级工具';

  @override
  String get uiComplexNumbersNumberTheoryDistributionsFinanceAnd =>
      '复数、数论、分布、金融和自定义函数共用可替换的计算层。';

  @override
  String get uiComplexNumbers => '复数';

  @override
  String get uiCalculate => '计算';

  @override
  String get uiNumberTheoryAndBitwise => '数论与位运算';

  @override
  String get uiBitWidth => '位宽';

  @override
  String get uiRunNumberTheory => '运行数论运算';

  @override
  String get uiProbabilityDistributions => '概率分布';

  @override
  String get uiDistribution => '分布';

  @override
  String get uiParameters => '参数';

  @override
  String get uiNormalTBinomialNP => 'normal：μ,σ；t：ν；二项：n,p';

  @override
  String get uiEvaluatePdfCdfPpf => '计算 PDF / CDF / PPF';

  @override
  String get uiFinance => '金融计算';

  @override
  String get uiCashFlowsUseCommaSeparatedValuesFor =>
      '现金流使用逗号分隔，例如 -1000,300,400,500。';

  @override
  String get uiProbability => '概率计算';

  @override
  String get uiCalculateProbability => '计算概率';

  @override
  String get uiCalendar => '万年历';

  @override
  String get uiDate => '日期';

  @override
  String get uiSecondDate => '第二个日期';

  @override
  String get uiCalculateDate => '计算日期';

  @override
  String get uiCustomFunctionsAndTableSeed => '自定义函数与函数表';

  @override
  String get uiDefinitions => '定义';

  @override
  String get uiUseFX21GSin => '使用 f=x^2+1；g=sin(x)';

  @override
  String get uiEvaluateCustomFunction => '计算自定义函数';

  @override
  String get uiFunctionTable => '函数表';

  @override
  String get uiFX => 'f(x)';

  @override
  String get uiGenerateACsvReadyNumericTableFor => '生成可用于绘图或导出的 CSV 数值表。';

  @override
  String get uiGenerateTable => '生成函数表';

  @override
  String get uiCsvCopied => 'CSV 已复制。';

  @override
  String get uiHighPrecisionArithmeticBaseConversion13Physical =>
      '高精度无误差算术、进制转换、13 类物理单位换算与常用物理数学常数库。';

  @override
  String get uiHighPrecisionExactCalculator => '高精度无误差计算（消除浮点误差）';

  @override
  String get uiDecimalOrScientificExpression =>
      '输入十进制或科学表达式（如 0.1 + 0.2、2*sin(pi/6)）';

  @override
  String get uiComputeExact => '高精度计算';

  @override
  String get uiExactResult => '计算结果';

  @override
  String get uiBaseConverter => '进制转换';

  @override
  String get uiInput => '输入数值';

  @override
  String get uiFromBase => '源进制（2-36）';

  @override
  String get uiToBase => '目标进制（2-36）';

  @override
  String get uiConvert => '转换';

  @override
  String get uiConverted => '转换结果';

  @override
  String get uiUnitConverter => '物理单位换算';

  @override
  String get uiCategory => '物理量类别';

  @override
  String get uiValue => '数值';

  @override
  String get uiFrom => '源单位';

  @override
  String get uiTo => '目标单位';

  @override
  String get uiConvertUnit => '换算单位';

  @override
  String get uiSwapUnits => '互换源与目标单位';

  @override
  String get uiResult => '换算结果';

  @override
  String get uiScientificConstantsLibrary => '物理与数学常数速查库';

  @override
  String get uiEnterAnExpression => '请输入需要计算的表达式。';

  @override
  String get uiResultIsNotFinite => '计算结果非有限数值。';

  @override
  String get uiBasesMustBeIntegers => '进制必须是整数。';

  @override
  String get uiEnterANumericValue => '请输入有效数字。';

  @override
  String get uiUseARadix2FftForFast => '使用基 2 FFT 快速查看频谱并检测主频。';

  @override
  String get uiSpectrumAnalyzer => '频谱分析器';

  @override
  String get uiSignalFT => '信号 f(t)';

  @override
  String get uiUseXAsTheTimeVariable => '使用 x 作为时间变量。';

  @override
  String get uiStart => '起点';

  @override
  String get uiEnd => '终点';

  @override
  String get uiSamples => '采样数';

  @override
  String get uiAnalyzeSpectrum => '分析频谱';

  @override
  String get uiDiscreteConvolution => '离散卷积';

  @override
  String get uiKernelValues => '卷积核';

  @override
  String get uiCommaOrSpaceSeparated => '使用逗号或空格分隔。';

  @override
  String get uiConvolveSampledSignal => '卷积采样信号';

  @override
  String get uiNoSpectrumComputedYet => '尚未计算频谱。';

  @override
  String get uiCopySpectrumCsv => '复制频谱 CSV';

  @override
  String get uiAmplitudeSpectrum => '幅度频谱';

  @override
  String get uiKernelValuesMustBeNumeric => '卷积核必须是数字。';

  @override
  String get uiEnterAValidSignalIntervalFirst => '请先输入有效信号区间。';

  @override
  String get uiEnterAValidIntervalAndSampleCount => '请输入有效区间和采样数。';

  @override
  String get uiTheSignalCouldNotBeEvaluated => '无法计算该信号。';

  @override
  String get uiDescriptiveStatisticsQuartilesAndSampleVarianceAre =>
      '描述统计、四分位数和样本方差无需额外 UI 依赖即可计算。';

  @override
  String get uiDataSet => '数据集';

  @override
  String get uiSeparateValuesWithCommasSpacesOrNew => '使用逗号、空格或换行分隔数值。';

  @override
  String get uiCalculateStatistics => '计算统计量';

  @override
  String get uiHistogram => '直方图';

  @override
  String get uiCount => '数量';

  @override
  String get uiMinimumMaximum => '最小值 / 最大值';

  @override
  String get uiRange => '极差';

  @override
  String get uiVariance => '方差';

  @override
  String get uiStdDeviation => '标准差';

  @override
  String get uiQ1Q3Iqr => 'Q1 / Q3 / IQR';

  @override
  String get uiMode => '众数';

  @override
  String get uiMetric => '指标';

  @override
  String get uiNoValidNumbersWereFound => '没有找到有效数字。';

  @override
  String get uiSolveDyDxFXYWith => '使用四阶 Runge–Kutta 求解 dy/dx = f(x,y)，并查看解曲线。';

  @override
  String get uiInitialValueProblem => '初值问题';

  @override
  String get uiFXY => 'f(x,y)';

  @override
  String get uiExampleYX21 => '示例：y - x^2 + 1';

  @override
  String get uiX => 'x₀';

  @override
  String get uiY => 'y₀';

  @override
  String get uiXEnd => '终点 x';

  @override
  String get uiSteps => '步数';

  @override
  String get uiMethod => '方法';

  @override
  String get uiCompareAllFiveMethods => '比较五种方法';

  @override
  String get uiOverlayEulerHeunMidpointRk4AndRkf45 =>
      '叠加 Euler、Heun、Midpoint、RK4 和 RKF45。';

  @override
  String get uiSolveAndCompare => '求解并比较';

  @override
  String get uiRunTheSolverToSeeTheCurve => '运行求解器查看曲线。';

  @override
  String get uiSolutionCurve => '解曲线';

  @override
  String get uiEnterValidInitialValues => '请输入有效初值。';

  @override
  String get uiTheOdeCouldNotBeEvaluated => '无法计算该微分方程。';

  @override
  String get uiSourceChangesAndLicenses => '源码、修改说明与许可';

  @override
  String get uiEveryOptionAppliesImmediatelyAndIsStored => '所有选项即时生效，并保存在本设备。';

  @override
  String get prefColorShapeAndTypeForTheWhole => '全局配色、形状与字体';

  @override
  String get prefThemeMode => '主题模式';

  @override
  String get prefFollowTheSystemOrPinLightDark => '跟随系统，或固定浅色 / 深色';

  @override
  String get prefSystem => '系统';

  @override
  String get prefMaterialYouDynamicColor => '莫奈取色（Material You）';

  @override
  String get prefOffUsingTheSeedPalette => '已关闭 — 使用内置种子色';

  @override
  String get prefWallpaperPaletteDetectedAndroid12 => '已读取壁纸色调（Android 12+）';

  @override
  String get prefUsingTheSystemAccentColor => '正在使用系统强调色';

  @override
  String get prefNoSystemPaletteHereUsingTheSeed => '当前平台无系统取色 — 使用种子色';

  @override
  String get prefReadingSystemColors => '正在读取系统配色…';

  @override
  String get prefSeedPalette => '种子配色';

  @override
  String get prefPaletteStyle => '配色风格';

  @override
  String get prefAffectsHueSpreadAndContainerChroma => '影响色相分布与容器饱和度';

  @override
  String get prefTonalContrast => '色调对比度';

  @override
  String get prefExpressiveIntensity => '表现力强度';

  @override
  String get prefCornerShape => '圆角形状';

  @override
  String get prefRounded => '圆角';

  @override
  String get prefSquircle => '超椭圆';

  @override
  String get prefTextSize => '文字大小';

  @override
  String get prefScalesOnTopOfTheSystemSetting => '在系统字号基础上缩放';

  @override
  String get prefBolderText => '加粗文字';

  @override
  String get prefHighContrast => '高对比度';

  @override
  String get prefUsesTheStrongestAccessiblePalette => '使用可读性最强的配色';

  @override
  String get prefLargerTouchTargets => '更大的触控区域';

  @override
  String get prefTooltips => '工具提示';

  @override
  String get prefMotion => '动效';

  @override
  String get prefSpringsPageTransitionsAndPlotAnimation => '弹簧、页面转场与绘图动画';

  @override
  String get prefMotionSpeed => '动效速度';

  @override
  String get prefCalm => '舒缓';

  @override
  String get prefStandard => '标准';

  @override
  String get prefBrisk => '轻快';

  @override
  String get prefLively => '活泼';

  @override
  String get prefReduceMotion => '减弱动效';

  @override
  String get prefOverridesAndroidIosDesktopSettings => '可覆盖系统“减弱动态效果”设置';

  @override
  String get prefAlways => '始终';

  @override
  String get prefNever => '从不';

  @override
  String get prefAnimatePlotDrawing => '绘图动画';

  @override
  String get prefCurvesAreDrawnInWhenAResult => '结果生成时曲线逐段绘出';

  @override
  String get prefSamplingCurveStyleAndMeshQuality => '采样、曲线样式与网格质量';

  @override
  String get prefSamplingBudget => '采样精度';

  @override
  String get prefHigherBudgetsResolveFastOscillations => '更高精度可还原快速振荡';

  @override
  String get prefAdaptive => '自适应';

  @override
  String get prefCurvatureAwareSampling => '曲率自适应采样';

  @override
  String get prefAddsSamplesWhereTheCurveBendsOr => '在曲线弯曲或突变处自动加密';

  @override
  String get prefResampleWhilePanning => '平移时重新采样';

  @override
  String get prefKeepsTheWholeCurveVisibleAfterZooming => '缩放或拖动后仍绘制完整曲线';

  @override
  String get prefCurveThickness => '曲线粗细';

  @override
  String get prefShowGrid => '显示网格';

  @override
  String get prefShowAxisLabels => '显示坐标标签';

  @override
  String get prefTapToPlaceAMarker => '点击放置标记';

  @override
  String get prefDoubleTapToZoom => '双击缩放';

  @override
  String get prefPlotBackground => '绘图背景';

  @override
  String get prefSurface => '表面';

  @override
  String get prefContainer => '容器';

  @override
  String get prefHighContrast1 => '高对比';

  @override
  String get pref3dMeshDensity => '三维网格密度';

  @override
  String get prefLow => '低';

  @override
  String get prefMedium => '中';

  @override
  String get prefHigh => '高';

  @override
  String get prefInputBehaviour => '输入与行为';

  @override
  String get prefQuickInputKeyboardAndHistory => '快捷输入、键盘与历史记录';

  @override
  String get prefQuickInputLayout => '快捷输入面板布局';

  @override
  String get prefAutomaticAdaptsToTheWindowSize => '“自动”会随窗口尺寸选择底部弹层或侧栏';

  @override
  String get prefAutomatic => '自动';

  @override
  String get prefBottomSheet => '底部弹层';

  @override
  String get prefSidePanel => '侧边面板';

  @override
  String get prefDialog => '对话框';

  @override
  String get prefHapticFeedback => '触感反馈';

  @override
  String get prefEvaluateWhileTyping => '输入时自动计算';

  @override
  String get prefDebouncedCheaperResultsAppearInstantly => '带防抖；轻量结果即时呈现';

  @override
  String get prefConfirmDestructiveActions => '危险操作前确认';

  @override
  String get prefFixedResultPrecision => '固定结果精度';

  @override
  String get prefOffKeepsAdaptiveSignificantDigits => '关闭时按数值自适应有效位';

  @override
  String get prefDigits => '位';

  @override
  String get prefStartPage => '启动页面';

  @override
  String get prefHome => '主页';

  @override
  String get prefHistory => '历史';

  @override
  String get prefDataLanguage => '数据与语言';

  @override
  String get prefHistorySizeStorageAndLocale => '历史容量、存储与语言';

  @override
  String get prefHistoryEntriesKept => '保留的历史条数';

  @override
  String get prefSaveCalculationsAutomatically => '自动保存计算记录';

  @override
  String get prefLanguage => '语言';

  @override
  String get prefSearchSettings => '搜索设置';

  @override
  String get prefSearchSettings1 => '搜索设置…';

  @override
  String get prefResetAllSettings => '恢复默认设置';

  @override
  String get prefThemePlotMotionAndInputPreferencesReturn =>
      '主题、绘图、动效与输入偏好将恢复默认值，历史记录会保留。';

  @override
  String get prefNoSettingsMatchThatSearch => '没有匹配的设置项';

  @override
  String get prefLivePreview => '实时预览';

  @override
  String get prefThisCardUsesTheSameComponentsAs => '此卡片使用了与应用其余部分相同的组件';

  @override
  String get prefPrimary => '主按钮';

  @override
  String get prefSecondary => '次按钮';

  @override
  String get prefSelectedChip => '已选标签';

  @override
  String get prefDynamic => '动态取色';

  @override
  String get prefSeed => '种子色';

  @override
  String get prefIndigo => '靛蓝';

  @override
  String get prefTeal => '青绿';

  @override
  String get prefGreen => '森绿';

  @override
  String get prefAmber => '琥珀';

  @override
  String get prefRose => '玫红';

  @override
  String get prefViolet => '紫罗兰';

  @override
  String get prefCyan => '湖蓝';

  @override
  String get prefSlate => '石板灰';

  @override
  String get prefTonalSpot => '柔和';

  @override
  String get prefVibrant => '鲜艳';

  @override
  String get prefExpressive => '表现力';

  @override
  String get prefNeutral => '中性';

  @override
  String get prefMonochrome => '单色';

  @override
  String get uiPasteCsvOrTsvPointsToFit => '粘贴 CSV 或 TSV 数据点，拟合直线并查看拟合质量。';

  @override
  String get uiDataAndRegression => '数据与回归';

  @override
  String get uiXYData => 'x,y 数据';

  @override
  String get uiOnePairPerLineCommaTabOr => '每行一个点，支持逗号、制表符或分号。';

  @override
  String get uiFitModel => '拟合模型';

  @override
  String get uiDegree => '次数';

  @override
  String get uiFit => '拟合';

  @override
  String get uiInterpolation => '插值';

  @override
  String get uiXToInterpolate => '插值 x';

  @override
  String get uiInterpolate => '插值计算';

  @override
  String get uiEnterDataToFitAModel => '输入数据后进行拟合。';

  @override
  String get uiCopyFittedCsv => '复制拟合 CSV';

  @override
  String get uiObservedAndFittedData => '观测值与拟合值';

  @override
  String get uiObservedAndFittedDataPreview => '观测值与拟合值预览。';

  @override
  String get uiAtLeastTwoValidPointsAreRequired => '至少需要两个有效数据点。';

  @override
  String get uiTheModelCouldNotBeFitted => '无法拟合该模型。';

  @override
  String get uiEnterValidPointsAndAnInterpolationX => '请输入有效点和插值 x。';

  @override
  String get uiInterpolationFailed => '插值失败。';

  @override
  String get uiUseBoundedNewtonIterationsAndScanAn => '使用有界牛顿迭代，并扫描区间寻找所有变号根。';

  @override
  String get uiRootFinder => '求根器';

  @override
  String get uiFX0 => 'f(x) = 0';

  @override
  String get uiGXOrGXY => 'g(x) 或 g(x,y)';

  @override
  String get uiUsedForIntersectionsAnd2dSystems => '用于曲线交点和二维方程组。';

  @override
  String get uiInitialGuess => '初始猜测';

  @override
  String get uiSystemY => '方程组 y₀';

  @override
  String get uiSolve => '求解';

  @override
  String get uiScanRoots => '扫描全部根';

  @override
  String get uiIntersections => '曲线交点';

  @override
  String get uiSolve2dSystem => '求解二维方程组';

  @override
  String get uiTangentNormal => '切线 / 法线';

  @override
  String get uiNoRootComputedYet => '尚未计算根。';

  @override
  String get uiNoRootsFoundInTheInterval => '区间内未找到根。';

  @override
  String get uiNoIntersectionsFound => '未找到交点。';

  @override
  String get uiThe2dSystemDidNotConverge => '二维方程组未收敛。';

  @override
  String get uiTheTangentCouldNotBeEvaluated => '无法计算切线。';

  @override
  String get uiEnterAValidIntervalAndNumericGuess => '请输入有效区间和数字猜测。';

  @override
  String get uiRecentExpressions => '最近表达式';

  @override
  String get uiSearch90SymbolsTemplatesCtrlF => '搜索 90+ 数学符号、函数与模板（Ctrl+F）';

  @override
  String get uiPinned => '收藏';

  @override
  String get uiRecent => '最近';

  @override
  String get uiFrequent => '常用';

  @override
  String get uiNoSymbolMatchesThatSearch => '没有匹配的符号';

  @override
  String get uiLongPressAKeyToPinIt => '长按任意按键即可收藏到这里';

  @override
  String get uiKeysYouUseWillAppearHere => '使用过的按键会出现在这里';

  @override
  String get uiExpressionsYouPlotWillAppearHere => '绘制过的表达式会显示在这里';

  @override
  String get uiBackspaceHoldToRepeat => '退格（长按连续删除）';

  @override
  String get uiPlot => '绘制';

  @override
  String get uiInsertPlot => '计算并绘制';

  @override
  String get uiLongPressToPin => '长按收藏';

  @override
  String get uiClearThePlot => '清空绘图？';

  @override
  String get uiTheCurrentExpressionCurvesAndMarkersWill => '当前的表达式、曲线与标记都会被重置。';

  @override
  String get uiReset => '重置';

  @override
  String get uiKeep => '保留';

  @override
  String get uiXT => 'x(t)';

  @override
  String get uiRT => 'r(t)';

  @override
  String get uiFXY1 => 'f(x, y)';

  @override
  String get uiPXY => 'P(x, y)';

  @override
  String get uiAddCurve => '添加曲线';

  @override
  String get uiYT => 'y(t)';

  @override
  String get uiFreeParameters => '自由参数';

  @override
  String get uiParameterStart => '参数起点';

  @override
  String get uiParameterEnd => '参数终点';

  @override
  String get uiLevels => '条等值线';

  @override
  String get uiIntersections1 => '交点';

  @override
  String get uiZoomOut => '缩小';

  @override
  String get uiZoomIn => '放大';

  @override
  String get uiFitToCurve => '适配曲线';

  @override
  String get uiResetView => '重置视图';

  @override
  String get uiFullScreen => '全屏';

  @override
  String get uiFindIntersections => '查找交点';

  @override
  String get uiPresets => '预设';

  @override
  String get uiMarkers => '标记';

  @override
  String get uiNinePlotModesWithAdaptiveSamplingSmart =>
      '九种绘图模式，自适应采样、全能实时纠错与全端一致交互体验。';

  @override
  String get uiYFX => 'y = f(x)';

  @override
  String get uiMultiCurve => '多曲线';

  @override
  String get uiParametric => '参数曲线';

  @override
  String get uiPolar => '极坐标';

  @override
  String get uiImplicit => '隐式曲线';

  @override
  String get ui3dSurface => '三维曲面';

  @override
  String get uiContour => '等高线';

  @override
  String get uiDirectionField => '方向场';

  @override
  String get uiVectorField => '向量场';

  @override
  String get uiQuickInput => '快捷输入';

  @override
  String get uiLivePreview => '实时计算';

  @override
  String get uiFullScreenPlot => '全屏绘图';

  @override
  String get uiSupercalculator => '超级计算器';

  @override
  String get uiWorkbenches => '功能工作台';

  @override
  String get uiFind => '查找';

  @override
  String get uiCtrlIIQuickInputInPlotting => 'Ctrl+I / ⌘I · 在绘图工作台呼出快捷输入';

  @override
  String get ui2d3dPolar => '平面 · 三维 · 极坐标';

  @override
  String get uiOpenLastExpression => '打开上次的表达式';

  @override
  String get uiFunctionsPolarImplicit3d => '函数、极坐标、3D';

  @override
  String get uiDerivativesAndDefiniteIntegrals => '导数与定积分';

  @override
  String get uiPolynomialAndLinearSystems => '多项式与线性方程组';

  @override
  String get uiEulerHeunRk4Rkf45 => '欧拉、Heun、RK4';

  @override
  String get uiFftConvolutionSpectra => 'FFT、卷积、频谱';

  @override
  String get uiRegressionAndInterpolation => '回归与插值';

  @override
  String get uiDescriptiveStatsAndHistograms => '描述统计与直方图';

  @override
  String get uiDeterminantsInverseEigenvalues => '行列式、逆、特征值';

  @override
  String get uiUnitsBasesFinance => '单位、进制、财务';

  @override
  String get uiComplexNumbersAndDistributions => '复数与概率分布';

  @override
  String get uiQuickCalculation => '智能速算';

  @override
  String get uiTry0102 => '试试 0.1 + 0.2';

  @override
  String get uiQuickInput1 => '快捷输入面板';

  @override
  String get uiPlotExpression => '发送到绘图';

  @override
  String get uiExactDecimal => '高精度精确值';

  @override
  String get uiResult1 => '计算结果';

  @override
  String get uiDerivativesIntegralsAndNumericalLimitsUseThe =>
      '导数、积分和数值极限统一通过共享计算端口执行。';

  @override
  String get uiCalculusWorkspace => '微积分工作区';

  @override
  String get uiGXForAreaBetweenCurves => '曲线面积的 g(x)';

  @override
  String get uiPointX => '点 x';

  @override
  String get uiIntervalA => '区间 a';

  @override
  String get uiIntervalB => '区间 b';

  @override
  String get uiTaylorOrder => 'Taylor 阶数';

  @override
  String get uiDerivative => '一阶导数';

  @override
  String get uiSecondDerivative => '二阶导数';

  @override
  String get uiAdaptiveIntegral => '自适应积分';

  @override
  String get uiLimit => '极限';

  @override
  String get uiMinimumX => '最小值 x';

  @override
  String get uiMaximumX => '最大值 x';

  @override
  String get uiAreaBetween => '曲线间面积';

  @override
  String get uiTaylorSeries => 'Taylor 展开';

  @override
  String get uiArcLength => '弧长';

  @override
  String get uiDiskVolume => '圆盘体积';

  @override
  String get uiWasherVolume => '垫圈体积';

  @override
  String get uiShellVolume => '壳体积';

  @override
  String get uiChooseAnOperation => '请选择一个运算。';

  @override
  String get uiEnterValidNumericValuesUsePiWhen => '请输入有效数字，需要时可使用 pi。';

  @override
  String get uiTaylorOrderMustBeBetween0And => 'Taylor 阶数必须在 0 到 12 之间。';

  @override
  String get uiTaylorSeriesFailed => 'Taylor 展开失败。';

  @override
  String get uiTheCalculusOperationFailed => '微积分运算失败。';

  @override
  String get uiMore => '更多';

  @override
  String get uiAllSections => '所有功能';

  @override
  String get uiFindATool => '查找工具';

  @override
  String get uiOverviewAndShortcuts => '概览与快捷入口';

  @override
  String get uiFunctionsPolar3d => '函数、极坐标、三维';

  @override
  String get uiDerivativesAndIntegrals => '导数与积分';

  @override
  String get uiSolveAndFactor => '求解与因式分解';

  @override
  String get uiNumericalOdeSolvers => '数值常微分方程';

  @override
  String get uiFftAndConvolution => 'FFT 与卷积';

  @override
  String get uiRegressionAndFitting => '回归与拟合';

  @override
  String get uiDistributionsAndTests => '分布与检验';

  @override
  String get uiMatricesAndVectors => '矩阵与向量';

  @override
  String get uiConvertersAndFinance => '换算与财务';

  @override
  String get uiAdvanced => '高级';

  @override
  String get uiComplexNumbersAndMore => '复数与更多工具';

  @override
  String get uiRecentResultsAndExport => '最近结果与导出';

  @override
  String get uiThemePlotAndBehaviour => '主题、绘图与行为';

  @override
  String get uiCopy => '复制';

  @override
  String get uiCopiedToClipboard => '已复制到剪贴板';

  @override
  String infoBackend(Object angle, Object mode) {
    return '普通计算器 · $mode · $angle';
  }

  @override
  String historyLimitText(Object count) {
    return '本设备最多保留 $count 条结果。';
  }

  @override
  String prefCountText(Object count) {
    return '$count 条记录';
  }

  @override
  String prefMotionNote(Object factor) {
    return '动效倍率 ×$factor';
  }

  @override
  String fullChart(Object title) {
    return '全屏：$title';
  }

  @override
  String histFit(Object model, Object value) {
    return '$model拟合：$value';
  }

  @override
  String histInterpolate(Object method, Object x) {
    return '$method，横坐标 x=$x';
  }

  @override
  String histDistribution(Object distribution, Object x) {
    return '$distribution，x=$x';
  }

  @override
  String histSparse(Object operation) {
    return '稀疏矩阵：$operation';
  }

  @override
  String histExtremum(Object operation, Object x) {
    return '$operation，x=$x';
  }

  @override
  String histTaylor(Object n, Object value, Object x) {
    return '泰勒展开：$value，x=$x，$n 阶';
  }

  @override
  String histBase(Object from, Object source, Object to) {
    return '$source（$from 进制 → $to 进制）';
  }

  @override
  String resultFraction(Object decimal, Object fraction) {
    return '= $decimal（分数：$fraction）';
  }

  @override
  String resultLocation(Object message, Object position) {
    return '第 $position 个字符：$message';
  }

  @override
  String get missingDecimal => '缺少数值或变量。';

  @override
  String missingToken(Object token) {
    return '缺少“$token”。';
  }

  @override
  String unknownName(Object name) {
    return '未知函数“$name”。';
  }

  @override
  String missingArg(Object actual, Object name, Object required) {
    return '$name 需要 $required 个参数，实际有 $actual 个。';
  }

  @override
  String domainBound(Object name) {
    return '$name 必须在 0 到 1 之间。';
  }

  @override
  String get badCharacter => '无法识别的输入。';

  @override
  String get invalidNumber => '数值格式无效。';

  @override
  String invalidCall(Object name) {
    return '请检查函数定义：$name。';
  }

  @override
  String histCustom(Object name) {
    return '自定义函数：$name';
  }

  @override
  String fractionCounter(Object count, Object total) {
    return '$count/$total 个采样点';
  }

  @override
  String plotSampleLabel(Object count) {
    return '$count 个采样点';
  }

  @override
  String plotMesh(Object density, Object resolution) {
    return '$resolution · $density网格';
  }

  @override
  String curveControl(Object markers) {
    return '拖动画布平移，双指缩放或滚动滚轮缩放。$markers开启平移重采样后，曲线会按可见范围重新采样。';
  }

  @override
  String get markerControl => '点击添加标记，长按删除最近的标记。';

  @override
  String get hideDetails => '隐藏信息';

  @override
  String get showDetails => '显示信息';

  @override
  String odeCompare(Object methods, Object points) {
    return '微分方程对比图，包含 $methods 种方法和 $points 个采样点。';
  }

  @override
  String odeProfile(Object samples) {
    return '微分方程解曲线，包含 $samples 个采样点。';
  }

  @override
  String odeMethods(Object count) {
    return '已对比 $count 种数值方法。';
  }

  @override
  String odeSamples(Object count, Object method) {
    return '$method：$count 个采样点';
  }

  @override
  String spectrumBins(Object count) {
    return '幅度频谱，共 $count 个频率区间。';
  }

  @override
  String convolutionLength(Object count, Object values) {
    return '卷积长度：$count\n前几项：$values';
  }

  @override
  String frequencyResult(Object frequency) {
    return '主频：$frequency 赫兹';
  }

  @override
  String histogramCount(Object count, Object label) {
    return '区间 $label，$count 个值';
  }

  @override
  String get calendarAdd => '日期加减';

  @override
  String get numberRatio => '分子和分母';

  @override
  String get pocketTextShortcuts => '可直接按键，也可选中算式片段替换。';

  @override
  String get pocketEditOriginal => '编辑原算式';

  @override
  String get pocketOpenHistory => '全部历史记录';

  @override
  String pocketFixLabel(Object span) {
    return '选中$span查看问题';
  }

  @override
  String get pocketTipHistory => '点击算式可回填编辑，也可直接取用结果。';

  @override
  String pocketDateLabel(Object index) {
    return '日期 $index（年-月-日）';
  }

  @override
  String get pocketSecond => '第二个整数，用于与、或、异或';

  @override
  String get pocketLong => '当前小数经过舍入；可切换分数查看精确值。';

  @override
  String get pocketTruncated => '这个算式暂时没有精确分数形式。';

  @override
  String get pocketManual => '使用数字键盘';

  @override
  String get pocketCopyIssue => '无法写入剪贴板。';

  @override
  String get pocketMoreSteps => '下一组函数';

  @override
  String get tapeClear => '清空本地计算记录';

  @override
  String get operatorHelper => '科学模式按数学优先级计算。';

  @override
  String get keyPanel => '数字键盘与智能建议';

  @override
  String smartSeries(Object example, Object group) {
    return '$group：$example';
  }

  @override
  String get assistSelect => '选择替换方案';

  @override
  String get assistFixRemainder => '此处 % 表示除以 100。求余数请用 mod(a,b)。';

  @override
  String get assistFixFused => '函数名和参数可能连在一起了。是否补上括号？';

  @override
  String get assistFixUnclear => '无法确定唯一改法，请核对这段输入。';

  @override
  String assistPlotTrial(Object value, Object x) {
    return '在 x=$x 处预览：$value';
  }

  @override
  String get menuInterrupt => '放弃这些输入？';

  @override
  String get menuInterruptDetail => '本页改动的数值将会丢失。';

  @override
  String get menuDrop => '放弃';

  @override
  String get menuKeep => '继续编辑';

  @override
  String get mathAdd => '加法';

  @override
  String get mathSubtract => '减法';

  @override
  String get mathMultiply => '乘法';

  @override
  String get mathDivide => '除法';

  @override
  String get mathPower => '幂';

  @override
  String get mathSin => '正弦 sin';

  @override
  String get mathCos => '余弦 cos';

  @override
  String get mathTan => '正切 tan';

  @override
  String get mathAsin => '反正弦 asin';

  @override
  String get mathAcos => '反余弦 acos';

  @override
  String get mathAtan => '反正切 atan';

  @override
  String get mathAtan2 => '双参数反正切 atan2';

  @override
  String get mathAcot => '反余切 acot';

  @override
  String get mathCot => '余切 cot';

  @override
  String get mathSec => '正割 sec';

  @override
  String get mathCsc => '余割 csc';

  @override
  String get mathSinh => '双曲正弦 sinh';

  @override
  String get mathCosh => '双曲余弦 cosh';

  @override
  String get mathTanh => '双曲正切 tanh';

  @override
  String get mathAsinh => '反双曲正弦 asinh';

  @override
  String get mathAcosh => '反双曲余弦 acosh';

  @override
  String get mathAtanh => '反双曲正切 atanh';

  @override
  String get mathExp => '指数函数 exp';

  @override
  String get mathLog => '对数 log';

  @override
  String get mathLn => '自然对数 ln';

  @override
  String get mathLog2 => '以 2 为底的对数';

  @override
  String get mathLog10 => '常用对数';

  @override
  String get mathLog1p => '1 加参数的自然对数';

  @override
  String get mathExp2 => '以 2 为底的指数';

  @override
  String get mathExpm1 => '自然指数减 1';

  @override
  String get mathSqrt => '平方根';

  @override
  String get mathRoot => '任意次根';

  @override
  String get mathCbrt => '立方根';

  @override
  String get mathAbs => '绝对值';

  @override
  String get mathConjugate => '共轭';

  @override
  String get mathFactor => '质因数分解';

  @override
  String get mathPrime => '质数';

  @override
  String get mathNotPrime => '非质数';

  @override
  String get mathGcd => '最大公约数';

  @override
  String get mathLcm => '最小公倍数';

  @override
  String get mathFibonacci => '斐波那契数';

  @override
  String get mathModpow => '模幂';

  @override
  String get mathTotient => '欧拉函数';

  @override
  String get mathBitwiseAnd => '按位与';

  @override
  String get mathBitwiseOr => '按位或';

  @override
  String get mathBitwiseXor => '按位异或';

  @override
  String get mathBitwiseNot => '按位取反';

  @override
  String get mathBitwiseShl => '按位左移';

  @override
  String get mathBitwiseShr => '按位右移';

  @override
  String get mathNormal => '正态分布';

  @override
  String get mathT => '学生 t 分布';

  @override
  String get mathChi2 => '卡方分布';

  @override
  String get mathF => 'F 分布';

  @override
  String get mathBinomial => '二项分布';

  @override
  String get mathPoisson => '泊松分布';

  @override
  String get mathLoan => '贷款还款';

  @override
  String get mathCompound => '复利';

  @override
  String get mathNpv => '净现值（NPV）';

  @override
  String get mathIrr => '内部收益率（IRR）';

  @override
  String get mathDepreciation => '折旧';

  @override
  String get mathBond => '债券价格';

  @override
  String get mathRetirement => '退休储蓄';

  @override
  String get mathCombination => '组合';

  @override
  String get mathPermutation => '排列';

  @override
  String get mathComplement => '补集概率';

  @override
  String get mathUnion => '并集概率';

  @override
  String get mathConditional => '条件概率';

  @override
  String get mathBayes => '贝叶斯公式';

  @override
  String get mathWeekday => '星期';

  @override
  String get mathDifference => '相隔天数';

  @override
  String get mathSpmv => '稀疏矩阵乘向量';

  @override
  String get mathConjugateGradient => '共轭梯度法';

  @override
  String get mathRk4 => '四阶龙格－库塔法（RK4）';

  @override
  String get mathEuler => '欧拉法';

  @override
  String get mathImprovedEuler => '改进欧拉法';

  @override
  String get mathMidpoint => '中点法';

  @override
  String get mathRkf45 => '自适应龙格－库塔法（RKF45）';

  @override
  String get mathLinear => '线性';

  @override
  String get mathPolynomial => '多项式';

  @override
  String get mathExponential => '指数';

  @override
  String get mathLogarithmic => '对数';

  @override
  String get mathNearest => '最近邻';

  @override
  String get mathLagrange => '拉格朗日插值';

  @override
  String get mathNewton => '牛顿插值';

  @override
  String get mathCubicSpline => '三次样条插值';

  @override
  String get mathHermite => '埃尔米特插值';

  @override
  String get mathMatrix => '矩阵';

  @override
  String get mathDeterminant => '行列式';

  @override
  String get mathInverse => '逆矩阵';

  @override
  String get mathTranspose => '转置';

  @override
  String get mathRref => '最简行阶梯形';

  @override
  String get mathRank => '秩';

  @override
  String get mathEigenvalues => '特征值';

  @override
  String get mathFunction => '函数';

  @override
  String get mathMulti => '多曲线';

  @override
  String get mathParametric => '参数曲线';

  @override
  String get mathPolar => '极坐标';

  @override
  String get mathImplicit => '隐函数';

  @override
  String get mathSurface => '三维曲面';

  @override
  String get mathContour => '等高线';

  @override
  String get mathDirection => '方向场';

  @override
  String get mathField => '向量场';

  @override
  String get mathVector => '向量场';

  @override
  String get mathFft => '快速傅里叶变换';

  @override
  String get mathStatistics => '统计';

  @override
  String get mathConvolution => '卷积';

  @override
  String get mathComplex => '复数';

  @override
  String get mathCalendar => '日期';

  @override
  String get mathFinance => '财务';

  @override
  String get mathProbability => '概率';

  @override
  String get mathTable => '函数表';

  @override
  String get mathDerivative => '求导';

  @override
  String get mathIntegral => '积分';

  @override
  String get mathLimit => '极限';

  @override
  String get mathArea => '面积';

  @override
  String get mathVolume => '体积';

  @override
  String get mathMinimum => '最小值';

  @override
  String get mathMaximum => '最大值';

  @override
  String get mathScanRoots => '区间求根';

  @override
  String get mathTangentNormal => '切线与法线';

  @override
  String get mathBin => '二进制';

  @override
  String get mathOct => '八进制';

  @override
  String get mathDec => '十进制';

  @override
  String get mathHex => '十六进制';

  @override
  String get mathPdf => '概率密度或质量（PDF）';

  @override
  String get mathCdf => '累积分布（CDF）';

  @override
  String get mathPpf => '分位数（PPF）';

  @override
  String get mathPpfInput => '输入值对应分位数（PPF）';

  @override
  String get mathMean => '平均值';

  @override
  String get mathVariance => '方差';

  @override
  String get mathMedian => '中位数';

  @override
  String get mathSd => '标准差';

  @override
  String get mathPoint => '切点';

  @override
  String get mathTangentSlope => '切线斜率';

  @override
  String get mathNormalSlope => '法线斜率';

  @override
  String get mathVertical => '垂直';

  @override
  String get mathFutureValue => '终值';

  @override
  String get mathNpv1 => '净现值（NPV）';

  @override
  String get mathIrr1 => '内部收益率（IRR）';

  @override
  String get mathAnnualDepreciation => '年折旧额';

  @override
  String get mathBondPrice => '债券价格';

  @override
  String get mathPaymentMonth => '每月还款额';

  @override
  String get mathTotalPaid => '还款总额';

  @override
  String get mathNotFound => '未找到';

  @override
  String get mathNativeFfi => '原生引擎（FFI）';

  @override
  String get mathDartFallback => 'Dart 备用引擎';

  @override
  String get mathDartNative => 'Dart 本地引擎';

  @override
  String get mathDartWeb => 'Dart 网页引擎';

  @override
  String get mathDartEngine => 'Dart 计算引擎';

  @override
  String get mathHighPrecisionDecimal => '高精度十进制';

  @override
  String get mathHighPrecisionEngine => '高精度计算引擎';

  @override
  String get mathStd => '普通';

  @override
  String get mathSci => '科学';

  @override
  String get mathDeg => '角度';

  @override
  String get mathRad => '弧度';

  @override
  String get mathNcr => '组合数';

  @override
  String get mathNpr => '排列数';

  @override
  String get mathMod => '取余';

  @override
  String get mathHypot => '直角三角形斜边';

  @override
  String get mathSqrt2 => '根号 2';

  @override
  String get mathPi => '圆周率';

  @override
  String get mathPhi => '黄金比例';

  @override
  String get mathTau => '二倍圆周率';

  @override
  String get mathE => '自然常数';

  @override
  String get math10 => '十的幂';

  @override
  String get mathE1 => '自然常数的幂';

  @override
  String get mathPNotA => '补集概率 P(¬A)';

  @override
  String get mathPAOrB => '并集概率 P(A ∪ B)';

  @override
  String get mathPAEvidence => '后验概率 P(A | 证据)';

  @override
  String get mathPAB => '条件概率 P(A | B)';

  @override
  String get mathAnd => '按位与';

  @override
  String get mathOr => '按位或';

  @override
  String get mathXor => '按位异或';

  @override
  String get mathNan => '非数值';

  @override
  String get mathInfinity => '无穷大';

  @override
  String get mathInfinity1 => '负无穷大';

  @override
  String get problemAdaptiveAreaComputationDidNotConverge => '自适应面积计算未收敛。';

  @override
  String get problemAdaptiveIntegrationDidNotConverge => '自适应积分未收敛。';

  @override
  String get problemAdaptiveVolumeComputationDidNotConverge => '自适应体积计算未收敛。';

  @override
  String get problemBaseMustBeBetween2And36 => '进制必须介于 2 和 36 之间。';

  @override
  String get problemBisectionDidNotConvergeToARoot => '二分法未收敛到方程根。';

  @override
  String get problemCgBreakdownPTAP0 => '共轭梯度法无法继续：pᵀAp 接近 0。';

  @override
  String get problemCgDidNotConvergeWithinMaxIter => '共轭梯度法达到迭代上限仍未收敛。';

  @override
  String get problemComplexDivisionByZero => '复数除法中除数不能为零。';

  @override
  String get problemConvolutionWorkloadTooLarge => '卷积计算规模过大。';

  @override
  String get problemCouldNotInvertThisLaplaceTransform => '无法对该拉普拉斯变换求逆。';

  @override
  String get problemCustomFunctionRecursionOrEvaluationLimitExceeded =>
      '自定义函数超过递归或计算次数上限。';

  @override
  String get problemDerivativeOrderMustBeNonNegative => '导数阶数不能为负。';

  @override
  String get problemDerivativeOrderTooLargeMax1000 => '导数阶数不能超过 1000。';

  @override
  String get problemDerivativeOrderTooLargeForNumericalStability =>
      '为保证数值稳定，导数阶数不能超过 400。';

  @override
  String get problemDivisionByZero => '除数不能为零。';

  @override
  String get problemDivisionByZero0Negative => '0 的负次幂会导致除零。';

  @override
  String get problemEquationSolverDidNotConverge => '方程求解未收敛。';

  @override
  String get problemErrorEvaluatingFXY => '无法计算 f(x,y)。';

  @override
  String get problemErrorEvaluatingGXY => '无法计算 g(x,y)。';

  @override
  String get problemExpectedAtLeastOneDigit => '此处至少需要一个数字。';

  @override
  String get problemExpressionHasTooManyTokens => '表达式中的记号过多。';

  @override
  String get problemExpressionTooLong => '表达式过长。';

  @override
  String get problemExpressionTooLongMax799 => '表达式过长，原生引擎上限为 799 个字符。';

  @override
  String get problemExtremumInputsMustBeFiniteAndTolerance =>
      '求极值时输入必须有限，容差必须为正数。';

  @override
  String get problemFactorialOverflowMax170 => '阶乘结果溢出，最大支持 170!。';

  @override
  String get problemFactorialRequiresNonNegativeInteger => '阶乘的参数必须是非负整数。';

  @override
  String get problemFunctionBodyTooLongMax511 => '函数体长度不能超过 511。';

  @override
  String get problemFunctionNameMustBeAlphanumericOrUnderscore =>
      '函数名只能含英文字母、数字或下划线。';

  @override
  String get problemFunctionNameMustStartWithALetter => '函数名必须以英文字母或下划线开头。';

  @override
  String get problemFunctionNameTooLongMax31 => '函数名长度不能超过 31。';

  @override
  String get problemFunctionNotFound => '没有找到该函数。';

  @override
  String get problemFunctionRequiresParenthesesAndOneArgument => '函数需要括号和一个参数。';

  @override
  String get problemFunctionReturnedNanDuringExtremumSearch => '求极值时函数返回了无效数值。';

  @override
  String get problemFunctionReturnedANonFiniteValueDuring => '积分时函数返回非有限数值。';

  @override
  String get problemFunctionsInTheNativeEngineTakeOne => '原生引擎中的函数只接受一个参数。';

  @override
  String get problemIdentifierIsTooLong => '标识符过长。';

  @override
  String get problemIncompleteComplexNumber => '复数输入不完整。';

  @override
  String get problemIntegerOverflowInBaseConversion => '进制转换时整数溢出。';

  @override
  String get problemIntegrationBoundsMustBeFinite => '积分上下限必须为有限数值。';

  @override
  String get problemInternalCompiledExpressionBufferIsMissing =>
      '编译表达式缺少内部缓冲区。';

  @override
  String get problemInvalidCgTolerance => '共轭梯度法的容差无效。';

  @override
  String get problemInvalidBaseConversionArguments => '进制转换参数无效。';

  @override
  String get problemInvalidBisectionInputs => '二分法输入无效。';

  @override
  String get problemInvalidComplexNumberFormat => '复数格式无效。';

  @override
  String get problemInvalidDerivativePointOrStepSize => '求导点或步长无效。';

  @override
  String get problemInvalidDigitForTheGivenBase => '数字超出当前进制允许的范围。';

  @override
  String get problemInvalidExpression => '表达式无效。';

  @override
  String get problemInvalidExpressionCacheArgument => '表达式缓存参数无效。';

  @override
  String get problemInvalidExpressionCompilerArgument => '表达式编译参数无效。';

  @override
  String get problemInvalidExpressionExpectedOperandOrOperator =>
      '表达式缺少操作数或运算符。';

  @override
  String get problemInvalidIntervalAMustBeB => '区间无效：a 必须小于 b。';

  @override
  String get problemInvalidIntervalAMustBeB1 => '区间无效：a 不能大于 b。';

  @override
  String get problemInvalidNumber => '数值无效。';

  @override
  String get problemInvalidSolverInputs => '求解器输入无效。';

  @override
  String get problemJacobianEvaluationFailed => '雅可比矩阵计算失败。';

  @override
  String get problemJacobianEvaluationReturnedNan => '雅可比矩阵包含无效数值。';

  @override
  String get problemJacobianIsSingularDet0TryA => '雅可比矩阵奇异，行列式为零。请换一个初始值。';

  @override
  String get problemLeftAndRightLimitsDifferLimitDoes => '左右极限不同，因此极限不存在。';

  @override
  String get problemLimitPointAndToleranceMustBeFinite =>
      '极限点和容差必须有限，且容差必须为正数。';

  @override
  String get problemLimitPointMustBeFinite => '极限点必须为有限数值。';

  @override
  String get problemMemoryAllocationFailed => '内存分配失败。';

  @override
  String get problemMismatchedParentheses => '括号不匹配。';

  @override
  String get problemMissingIInComplexNumber => '复数缺少虚数单位 i。';

  @override
  String get problemMissingOperatorBetweenNumbers => '相邻数字之间缺少运算符。';

  @override
  String get problemModuloByZero => '取余运算的除数不能为零。';

  @override
  String get problemNullArgumentInCustomFuncDefine => '自定义函数缺少参数。';

  @override
  String get problemNullExpression => '缺少表达式。';

  @override
  String get problemNullParameterInSolveSystem2d => '二元方程组缺少参数。';

  @override
  String get problemNullPointerArgument => '内部计算缺少参数。';

  @override
  String get problemNegativeBaseWithNonIntegerExponent =>
      '该负底数与非整数指数无法在当前实数范围内求值。';

  @override
  String get problemNonFiniteCalculationResult => '计算结果不是有限数。';

  @override
  String get problemNonFiniteVectorElement => '向量中存在非有限数值。';

  @override
  String get problemOdeInitialConditionsAndEndpointMustBe =>
      '微分方程的初始条件和终点必须为有限数值。';

  @override
  String get problemOrderMustBeNonNegative => '阶数不能为负。';

  @override
  String get problemOrderTooLargeMax1000 => '阶数不能超过 1000。';

  @override
  String get problemOutOfMemory => '内存不足。';

  @override
  String get problemOutputBufferTooSmall => '结果超出输出缓冲区。';

  @override
  String get problemOutputBufferTooSmallForNegativeSign => '没有足够空间输出负号。';

  @override
  String get problemRk4SolutionOverflow => '四阶龙格－库塔法的解出现溢出。';

  @override
  String get problemSequenceLengthMustBe1 => '序列长度至少为 1。';

  @override
  String get problemSequenceLengthTooLargeMax1000000 => '序列长度不能超过 1000000。';

  @override
  String get problemSimpsonSRuleRequiresEvenN2 => '辛普森积分法要求 n 为不小于 2 的偶数。';

  @override
  String get problemSomeEvaluationsFailedInComplexArrayEvaluate =>
      '部分复数采样点计算失败。';

  @override
  String get problemSparseMatrixDuplicateSumOverflow => '稀疏矩阵的重复项求和溢出。';

  @override
  String get problemSparseMatrixProductOverflow => '稀疏矩阵乘法溢出。';

  @override
  String get problemStackOverflowExpressionTooComplex => '表达式过于复杂，计算栈已满。';

  @override
  String get problemStepSizeTooSmallDenominatorUnderflow => '步长过小，导致分母下溢。';

  @override
  String get problemTooManyCustomFunctionsMax64 => '最多可定义 64 个自定义函数。';

  @override
  String get problemUnexpectedCharacter => '出现无法识别的字符。';

  @override
  String get problemUnexpectedTrailingCharacters => '算式末尾有未识别的字符。';

  @override
  String get problemUnknownFunctionOrIdentifier => '函数或标识符无法识别。';

  @override
  String get problemUnknownOperator => '未知运算符。';

  @override
  String get problemVariablesMustBeFinite => '变量必须为有限数值。';

  @override
  String get problemAcosDomainErrorArgumentMustBeIn =>
      'acos 的参数必须介于 −1 和 1 之间。';

  @override
  String get problemAsinDomainErrorArgumentMustBeIn =>
      'asin 的参数必须介于 −1 和 1 之间。';

  @override
  String get problemContourGridEvalInvalidParameters => '等高线网格参数无效。';

  @override
  String get problemContourGridEvalInvalidRange => '等高线网格范围无效。';

  @override
  String get problemFAAndFBMustHave => '二分法要求 f(a) 和 f(b) 异号。';

  @override
  String get problemFXYReturnedNanAtEuler => '欧拉法计算 f(x,y) 时出现无效数值。';

  @override
  String get problemFXYReturnedNanAtImproved => '改进欧拉法的 k1 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtImproved1 => '改进欧拉法的 k2 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtMidpoint => '中点法的 k1 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtMidpoint1 => '中点法的 k2 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtRk4 => '四阶龙格－库塔法的 k1 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtRk41 => '四阶龙格－库塔法的 k2 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtRk42 => '四阶龙格－库塔法的 k3 阶段出现无效数值。';

  @override
  String get problemFXYReturnedNanAtRk43 => '四阶龙格－库塔法的 k4 阶段出现无效数值。';

  @override
  String get problemInterpAkimaDuplicateOrTooCloseX => '阿基马插值的横坐标重复或间距过小。';

  @override
  String get problemInterpAkimaNeedAtLeast2Data => '阿基马插值至少需要两个数据点。';

  @override
  String get problemInterpAkimaOutOfMemory => '阿基马插值可用内存不足。';

  @override
  String get problemInterpNaturalSplineDuplicateOrTooClose =>
      '自然样条插值的横坐标重复或间距过小。';

  @override
  String get problemInterpNaturalSplineNeedAtLeast2 => '自然样条插值至少需要两个数据点。';

  @override
  String get problemInterpNaturalSplineOutOfMemory => '自然样条插值可用内存不足。';

  @override
  String get problemInterpNaturalSplineSingularTridiagonalSystem =>
      '自然样条插值遇到奇异三对角方程组。';

  @override
  String get problemLnDomainErrorArgumentMustBe0 => '自然对数 ln 的参数必须大于零。';

  @override
  String get problemLnDomainErrorZMustBe0 => '复数对数 ln 要求模长大于零。';

  @override
  String get problemLogDomainErrorArgumentMustBe0 => '对数 log 的参数必须大于零。';

  @override
  String get problemNMustBeEvenAnd2 => 'n 必须为不小于 2 的偶数。';

  @override
  String get problemNTooLargeMax1000000 => 'n 不能超过 1000000。';

  @override
  String get problemNStepsMustBe1 => '步数至少为 1。';

  @override
  String get problemNStepsTooLargeMax10000000 => '步数不能超过 10000000。';

  @override
  String get problemSMustBe0ForLaplaceTransform => '稳定信号的拉普拉斯变换要求 s 大于零。';

  @override
  String get problemSolveSystem2dDidNotConvergeWithin => '二元方程组达到迭代上限仍未收敛。';

  @override
  String get problemSparseFromTripletsInvalidDimensionsOrEntry =>
      '稀疏矩阵的维度或条目数无效。';

  @override
  String get problemSparseFromTripletsInvalidIndexOrValue => '稀疏矩阵包含无效索引或数值。';

  @override
  String get problemSparseSolveCgDimensionMismatch => '稀疏共轭梯度法的维度不匹配。';

  @override
  String get problemSparseSpmvDimensionMismatch => '稀疏矩阵和向量的维度不匹配。';

  @override
  String get problemSqrtDomainErrorArgumentMustBe0 => '平方根 sqrt 的参数不能为负。';

  @override
  String get problemTMustBe0ForInverseLaplace => '拉普拉斯逆变换要求 t 大于零。';

  @override
  String get problemTanUndefinedAtAnOddMultipleOf => 'π/2 的奇数倍处正切函数没有定义。';

  @override
  String get problemTolMustBeFiniteAnd0 => '容差必须为正的有限数值。';

  @override
  String get problemVectorFieldGridEvalInvalidParameters => '向量场网格参数无效。';

  @override
  String get problemVectorFieldGridEvalInvalidRange => '向量场网格范围无效。';

  @override
  String get problemAddAtLeastOneDefinitionSuchAs => '请至少添加一条函数定义，例如 f=x^2+1。';

  @override
  String get problemBackendIsClosed => '计算引擎已关闭。';

  @override
  String get problemCustomFunctionReturnedANonFiniteValue => '自定义函数返回非有限数值。';

  @override
  String get problemDerivativeCouldNotBeEvaluated => '无法计算导数。';

  @override
  String get problemDiscountRateAndCashFlowsMustBe => '贴现率和现金流必须是有效的有限数值。';

  @override
  String get problemEnterAValidRangeAndAtLeast => '请输入有效范围，且至少设置两行。';

  @override
  String get problemEnterFourFiniteComplexComponents => '请输入四个有限的复数分量。';

  @override
  String get problemEnterIntegerInputs => '请输入整数。';

  @override
  String get problemEnterValidFinanceInputs => '请检查财务计算的输入。';

  @override
  String get problemEnterValidProbabilityInputs => '请检查概率计算的输入。';

  @override
  String get problemEnterValidSparseDimensionsAndVectors => '请输入有效的稀疏矩阵维度和向量。';

  @override
  String get problemEnterXOrAProbability => '请输入 x 值或概率。';

  @override
  String get problemIntegralCouldNotBeEvaluated => '无法计算积分。';

  @override
  String get problemNoFiniteExtremumWasFoundInThe => '区间内未找到有限极值。';

  @override
  String get problemPBMustBePositiveAndBound => 'P(B) 必须为正数，且不能小于交集概率。';

  @override
  String get problemParametersMustBeNumeric => '参数必须为数字。';

  @override
  String get problemPresetCatalogMustBeAJsonObject => '预设目录必须为 JSON 对象。';

  @override
  String get problemPresetEntriesRequireLabelAndExpression => '预设必须包含名称和表达式。';

  @override
  String get problemPresetParameterRangesMustIncrease => '预设参数的终点必须大于起点。';

  @override
  String get problemPresetSecondaryExpressionsMustBeStrings =>
      '预设的第二条表达式必须是文本。';

  @override
  String get problemSparseMatrixDimensionsMustBeBetween1 =>
      '稀疏矩阵的维度必须介于 1 和 10000 之间。';

  @override
  String get problemTheAreaCouldNotBeEvaluated => '无法计算面积。';

  @override
  String get problemTheDerivativeCouldNotBeEvaluated => '无法计算导数。';

  @override
  String get problemTheEquationSolverDidNotConverge => '方程求解未收敛。';

  @override
  String get problemTheExpressionCouldNotBeEvaluated => '无法计算此表达式。';

  @override
  String get problemTheExpressionProducedANonFiniteValue => '表达式的结果不是有限数。';

  @override
  String get problemTheIntersectionsCouldNotBeEvaluated => '无法计算交点。';

  @override
  String get problemTheLimitDoesNotExistOrIs => '极限不存在，或结果不是有限数。';

  @override
  String get problemTheOperationCouldNotBeCompleted => '无法完成本次计算。';

  @override
  String get problemTheSignalContainsANonFiniteSample => '信号中存在非有限采样值，已取消卷积计算。';

  @override
  String get problemThisEigenvalueHelperRequiresA22 => '此特征值计算器只支持 2×2 矩阵。';

  @override
  String get problemVectorDimensionOrFiniteValuesDoNot =>
      '请检查向量维度，以及每个元素是否为有限数值。';

  @override
  String get problemEnterAFiniteXValueForExample =>
      'x 值必须是有效的有限数值（支持输入如 pi/2）。';

  @override
  String get problemInvalidBinomialDistributionParameters => '二项分布参数无效。';

  @override
  String get problemTheIntersectionProbabilityIsInconsistentWithThe =>
      '交集概率与两个事件的概率不相容。';

  @override
  String get problemUseAn816Or32Bit => '位宽必须为 8、16 或 32 位。';

  @override
  String get problemInvalidBondInputs => '债券计算参数无效。';

  @override
  String get problemInvalidFunctionTableParameters => '函数表参数输入无效。';

  @override
  String get problemConvolutionWorkloadTooLarge1 => '卷积计算规模过大。';

  @override
  String get problemConvolutionInputsMustBeFinite => '卷积输入必须为有限数值。';

  @override
  String get problemUseFiniteEndpointsInIncreasingOrder =>
      '参数范围必须为有限数值，且终点大于起点。';

  @override
  String get problemInvalidCompoundInterestInputs => '复利计算参数无效。';

  @override
  String get problemCannotDivideAComplexNumberByZero => '复数除法中除数不能为零。';

  @override
  String get problemInvalidDepreciationInputs => '折旧计算参数无效。';

  @override
  String get problemMismatchedBrackets => '括号不匹配。';

  @override
  String get problemTheFibonacciIndexMustBeBetween0 =>
      '斐波那契序号必须在 0 到 100000 之间。';

  @override
  String get problemCannotEvaluateThisExpressionCheckTheSyntax =>
      '无法计算该表达式，请检查语法或括号匹配。';

  @override
  String get problemUnknownBitwiseOperation => '未知的位运算类型。';

  @override
  String get problemUnknownRegressionModel => '未知的回归模型。';

  @override
  String get problemUnknownComplexOperation => '未知的复数运算类型。';

  @override
  String get problemUnknownTemperatureUnit => '未知的温度单位。';

  @override
  String get problemUnknownPhysicalUnit => '未知的物理单位。';

  @override
  String get problemInvalidPrincipalRateOrNumberOfPeriods => '本金、利率或期数参数无效。';

  @override
  String get problemTheModulusMustBePositiveAndThe => '模数必须为正整数，且指数不能为负。';

  @override
  String get problemTheTotientNeedsAPositiveInteger => '欧拉函数要求输入正整数。';

  @override
  String get problemOnlySquareMatricesCanBeInverted => '求逆仅支持方阵。';

  @override
  String get problemMatrixEntriesMustBeFinite => '矩阵元素必须为有限数字。';

  @override
  String get problemThisMatrixIsSingularAndHasNo => '矩阵奇异（不可逆）。';

  @override
  String get problemMatrixRowsMustHaveTheSameNumber => '矩阵每一行的列数必须相同。';

  @override
  String get problemMatrixDimensionsCannotExceed256 => '矩阵维度上限为 256。';

  @override
  String get problemMatrixDimensionsDoNotMatch => '矩阵维度不匹配。';

  @override
  String get problemMatrixRowsCannotBeEmpty => '矩阵行不能为空。';

  @override
  String get problemEnterSparseEntriesAsRowColumnValue => '稀疏矩阵条目格式应为 行,列,值。';

  @override
  String get problemSparseMatrixIndexOutOfBounds => '稀疏矩阵条目索引越界。';

  @override
  String get problemAtMost64FunctionsCanBeDefined => '自定义函数最多支持 64 个。';

  @override
  String get problemTheDeterminantRequiresASquareMatrix => '行列式仅支持方阵。';

  @override
  String get problemEnterAnExpression => '表达式不能为空。';

  @override
  String get problemTheExpressionIsTooDeeplyNested => '表达式嵌套过深。';

  @override
  String get problemTheExpressionExceeds2048Characters => '表达式过长（最多 2048 字符）。';

  @override
  String get problemTooManyNestedOperations => '表达式运算层数过多。';

  @override
  String get problemTheEvidenceProbabilityPBMustBe => '证据概率 P(B) 必须大于 0。';

  @override
  String get problemEnterADateAsYyyyMmDd => '请使用 YYYY-MM-DD 日期格式。';

  @override
  String get problemChooseMultipleCurvesBeforeFindingIntersections =>
      '请切换到“多曲线”模式后再查找交点。';

  @override
  String get problemUse0RN => '请确保 0 ≤ r ≤ n。';

  @override
  String get problemEnterAtLeastOneConvolutionKernelValue => '请至少输入一个卷积核数值。';

  @override
  String get problemEnterAValueToConvert => '请输入需要转换的数值。';

  @override
  String get problemEnterANonemptyMatrix => '请输入非空矩阵。';

  @override
  String get problemThisDigitIsNotValidInThe => '输入包含超出源进制范围的字符。';

  @override
  String get problemTheInputsDoNotGiveAValid => '输入参数无法产生有效的后验概率。';

  @override
  String get problemInvalidDate => '输入的日期无效。';

  @override
  String get problemChooseABaseBetween2And36 => '进制必须在 2 到 36 之间。';

  @override
  String get problemInvalidRetirementSavingsInputs => '退休储蓄计算参数无效。';

  @override
  String get problemCannotDivideByZero => '除数不能为零。';

  @override
  String get problemZeroCannotBeRaisedToThisPower => '0 不能进行该幂次运算。';

  @override
  String get problemZeroHasNoFinitePrimeFactorization => '0 没有有限质因数分解。';

  @override
  String get problemTheLogarithmOfZeroIsUndefined => '0 的对数无定义。';

  @override
  String get problemNoFiniteIntersectionsWereFound => '未找到坐标有限的交点。';

  @override
  String get inputZReal => 'z₁ 实部';

  @override
  String get inputZImag => 'z₁ 虚部';

  @override
  String get inputZReal1 => 'z₂ 实部';

  @override
  String get inputZImag1 => 'z₂ 虚部';

  @override
  String get inputN => 'n';

  @override
  String get inputM => 'm';

  @override
  String get inputModulus => '模数';

  @override
  String get inputXProbability => 'x / 概率';

  @override
  String get inputPrincipalFace => '本金 / 面值';

  @override
  String get inputAnnualMarketRate => '年利率 / 市场利率';

  @override
  String get inputPeriodsLife => '期数 / 年限';

  @override
  String get inputCompoundsYear => '每年复利次数';

  @override
  String get inputYears => '年数';

  @override
  String get inputCashFlows => '现金流';

  @override
  String get inputSalvageValue => '残值';

  @override
  String get inputYear => '年份';

  @override
  String get inputCouponRate => '票面利率';

  @override
  String get inputBondMarketRate => '债券市场利率';

  @override
  String get inputMonthlyContribution => '每月投入';

  @override
  String get inputRK => 'r / k';

  @override
  String get inputPAPrior => 'P(A) / 先验';

  @override
  String get inputPBLikelihood => 'P(B) / 似然';

  @override
  String get inputPAAndBEvidence => 'P(A 且 B) / 证据';

  @override
  String get inputDays => '天数';

  @override
  String get inputRows => '行数';

  @override
  String get inputColumns => '列数';

  @override
  String get inputVectorB => '向量 b';

  @override
  String get inputInitialX => '初始 x';

  @override
  String get symbolPowerXN => '任意次幂：x^n';

  @override
  String get symbolAbsoluteValue => '绝对值';

  @override
  String get symbolNegateOrSubtract => '取负 / 减法';

  @override
  String get symbolExponentialFunction => '指数函数';

  @override
  String get symbolRoundDown => '向下取整';

  @override
  String get symbolRoundUp => '向上取整';

  @override
  String get symbolRoundToNearestInteger => '四舍五入';

  @override
  String get symbolDropTheFractionalPart => '截断小数部分';

  @override
  String get symbolSmallerOfTwoValues => '两个数的最小值';

  @override
  String get symbolLargerOfTwoValues => '两个数的最大值';

  @override
  String get symbolSineRadians => '正弦（弧度）';

  @override
  String get symbolCosineRadians => '余弦（弧度）';

  @override
  String get symbolTangentRadians => '正切（弧度）';

  @override
  String get symbolInverseSine => '反正弦';

  @override
  String get symbolInverseCosine => '反余弦';

  @override
  String get symbolInverseTangent => '反正切';

  @override
  String get symbolHyperbolicSine => '双曲正弦';

  @override
  String get symbolHyperbolicCosine => '双曲余弦';

  @override
  String get symbolHyperbolicTangent => '双曲正切';

  @override
  String get symbolInverseHyperbolicSine => '反双曲正弦';

  @override
  String get symbolInverseHyperbolicCosine => '反双曲余弦';

  @override
  String get symbolInverseHyperbolicTangent => '反双曲正切';

  @override
  String get symbolDegreesToRadians => '角度转弧度';

  @override
  String get symbolNaturalLogarithm => '自然对数';

  @override
  String get symbolBase10Logarithm => '以 10 为底的对数';

  @override
  String get symbolTenToAPower => '10 的幂';

  @override
  String get symbolAddition => '加法';

  @override
  String get symbolSubtraction => '减法';

  @override
  String get symbolMultiplication => '乘法';

  @override
  String get symbolDivision => '除法';

  @override
  String get symbolPowerOperator => '幂运算符';

  @override
  String get symbolRemainder => '取余';

  @override
  String get symbolSpace => '空格';

  @override
  String get symbolLessThan => '小于';

  @override
  String get symbolGreaterThan => '大于';

  @override
  String get symbolLessThanOrEqual => '小于等于';

  @override
  String get symbolGreaterThanOrEqual => '大于等于';

  @override
  String get symbolNotEqual => '不等于';

  @override
  String get symbolFloor => '向下取整';

  @override
  String get symbolCeiling => '向上取整';

  @override
  String get symbolRound => '四舍五入';

  @override
  String get symbolOpenParenthesisAutoCloses => '左括号（自动补全右括号）';

  @override
  String get symbolOpenBracketAutoCloses => '左方括号（自动补全）';

  @override
  String get symbolCloseBracket => '右方括号';

  @override
  String get symbolOpenBraceAutoCloses => '左花括号（自动补全）';

  @override
  String get symbolCloseBrace => '右花括号';

  @override
  String get symbolArgumentSeparator => '参数分隔符';

  @override
  String get symbolPi => '圆周率';

  @override
  String get symbolGoldenRatio => '黄金比例';

  @override
  String get symbolTau2 => '圆周率的两倍';

  @override
  String get symbolPiOverTwo => '圆周率的一半';

  @override
  String get symbolPiOverThree => '圆周率的三分之一';

  @override
  String get symbolPiOverFour => '圆周率的四分之一';

  @override
  String get symbolPiOverSix => '圆周率的六分之一';

  @override
  String get symbolTwoPi => '两倍圆周率';

  @override
  String get symbolPlotVariableX => '绘图变量 x';

  @override
  String get symbolPlotVariableY => '绘图变量 y';

  @override
  String get symbolParameterTMapsToX => '参数 t（映射为 x）';

  @override
  String get symbolBase2Logarithm => '以 2 为底对数';

  @override
  String get symbolCustomBaseLogarithmLogXBase => '自定义底数对数 log(x, 底)';

  @override
  String get symbolCotangent => '余切';

  @override
  String get symbolSecant => '正割';

  @override
  String get symbolCosecant => '余割';

  @override
  String get symbolEqualTo1Or0 => '等于（返回 1 或 0）';

  @override
  String get symbolGammaFunction => '伽马函数 Γ(x)';

  @override
  String get symbolErrorFunction => '高斯误差函数';

  @override
  String get symbolSincFunctionSinXX => '辛克函数 sin(x)/x';

  @override
  String get symbolSigmoid11EX => 'S 型激活函数';

  @override
  String get symbolUnitStepFunction => '单位阶跃函数';

  @override
  String get symbolSignFunction => '符号函数';

  @override
  String get symbolClampValueToLoHi => '区间限幅 clamp(x, 下限, 上限)';

  @override
  String get symbolHypotenuseAB => '直角斜边 √(a²+b²)';

  @override
  String get symbolCombinationCNR => '组合数 C(n, r)';

  @override
  String get symbolPermutationPNR => '排列数 P(n, r)';

  @override
  String get symbolGreatestCommonDivisor => '最大公约数';

  @override
  String get symbolLeastCommonMultiple => '最小公倍数';

  @override
  String get symbolGaussianBellCurve => '高斯钟形曲线 exp(-x²)';

  @override
  String get symbolDampedOscillation => '阻尼正弦振荡';

  @override
  String get symbolPiecewiseExpression => '条件分段函数模板';

  @override
  String get symbolImplicitCircleR2 => '隐式圆方程 x²+y²-4=0';

  @override
  String get symbol3dRadialWave => '三维径向涟漪曲面';

  @override
  String get symbolLogisticSCurve => '逻辑斯蒂 S 型曲线';

  @override
  String get symbolBasic => '基本';

  @override
  String get symbolFunctions => '函数';

  @override
  String get symbolTrig => '三角';

  @override
  String get symbolLogExp => '对数 / 指数';

  @override
  String get symbolOperators => '运算符';

  @override
  String get symbolCompare => '比较';

  @override
  String get symbolRounding => '取整';

  @override
  String get symbolBrackets => '括号';

  @override
  String get symbolConstants => '常数';

  @override
  String get symbolVariables => '变量';

  @override
  String get symbolAdvanced => '高等函数';

  @override
  String get symbolTemplates => '常用模板';

  @override
  String get plotPresetDampedSine => '阻尼正弦';

  @override
  String get plotPresetFactorial => '阶乘曲线';

  @override
  String get plotPreset3dParaboloid => '三维抛物面';

  @override
  String get plotPreset3dWave => '三维波面';

  @override
  String get plotPreset3dRadialWave => '三维径向涟漪';

  @override
  String get plotPresetFftTwoTones => '双频正弦合成';

  @override
  String get plotPresetFftMixedTones => '混合频率波形';

  @override
  String get plotPresetCircle => '圆';

  @override
  String get plotPresetEllipse => '椭圆';

  @override
  String get plotPresetLissajous => '利萨茹曲线';

  @override
  String get plotPresetSpiral => '阿基米德螺线';

  @override
  String get plotPresetCardioid => '心形线';

  @override
  String get plotPresetHeart => '爱心曲线';

  @override
  String get plotPresetAstroid => '星形线';

  @override
  String get plotPresetHypotrochoid => '内摆线';

  @override
  String get plotPresetButterflySeed => '蝴蝶曲线';

  @override
  String get plotPresetButterfly => '蝴蝶曲线';

  @override
  String get plotPresetRose => '玫瑰线';

  @override
  String get plotPresetRose3 => '三叶玫瑰线';

  @override
  String get plotPresetRose4 => '四叶玫瑰线';

  @override
  String get plotPresetClover => '四叶草线';

  @override
  String get plotPresetStar => '星芒线';

  @override
  String get plotPresetArchimedeanSpiral => '阿基米德螺线';

  @override
  String get plotPresetLemniscate => '伯努利双纽线';

  @override
  String get plotPresetLimacon => '帕斯卡蜗线';

  @override
  String get plotPresetConchoidSeed => '蚌线';

  @override
  String get plotPresetConchoid => '蚌线';

  @override
  String get plotPresetFermatSpiral => '费马螺线';

  @override
  String get plotPresetHyperbola => '双曲线';

  @override
  String get plotPresetParabola => '抛物线';

  @override
  String get plotPresetSaddle => '马鞍面';

  @override
  String get plotPresetFoliumSeed => '笛卡尔叶形线';

  @override
  String get plotPresetFolium => '笛卡尔叶形线';

  @override
  String get plotPresetParaboloid => '抛物面';

  @override
  String get plotPresetGaussian => '高斯曲面';

  @override
  String get plotPresetCircleLevels => '同心圆等高线';

  @override
  String get plotPresetPeaksSeed => '波峰波谷等高线';

  @override
  String get plotPresetPeaks => '波峰波谷等高线';

  @override
  String get plotPresetExponentialGrowth => '指数增长场';

  @override
  String get plotPresetLogistic => '逻辑斯蒂增长';

  @override
  String get plotPresetDampedOscillator => '阻尼振荡场';

  @override
  String get plotPresetLotkaSeed => '洛特卡相图';

  @override
  String get plotPresetSlopeField => '三角斜率场';

  @override
  String get plotPresetLinearField => '线性斜率场';

  @override
  String get plotPresetCubicField => '三次斜率场';

  @override
  String get plotPresetVanDerPolSeed => '范德波尔振荡场';

  @override
  String get plotPresetRotation => '旋转向量场';

  @override
  String get plotPresetSink => '汇点向量场';

  @override
  String get plotPresetSource => '源点向量场';

  @override
  String get plotPresetNonlinearSwirl => '非线性涡旋场';

  @override
  String get plotPresetX2Square => 'x²（平方）';

  @override
  String get plotPresetX3Cube => 'x³（立方）';

  @override
  String get plotPresetXFactorial => 'x!（阶乘）';

  @override
  String get plotPresetFloorXStaircase => 'floor(x)（阶梯）';

  @override
  String get plotPresetCeilXStaircase => 'ceil(x)（上阶梯）';

  @override
  String get plotPresetXMod1Sawtooth => 'x mod 1（锯齿波）';

  @override
  String get symbolEulerSNumber => '自然常数 e';

  @override
  String get symbolBase10OrCustomBaseLogarithm => '常用或指定底数的对数';

  @override
  String get calendarToday => '今天';

  @override
  String get calendarPrevious => '前一天';

  @override
  String get calendarNext => '后一天';

  @override
  String get calendarInvalid => '请检查日期或天数，年份仅支持 1 至 9999。';

  @override
  String get calendarShift => '从日期 1 起算的天数，如 +30 或 -7';

  @override
  String calendarUse(Object date) {
    return '$date · 填入日期 2';
  }

  @override
  String historyDeletePrompt(Object count) {
    return '删除全部 $count 条记录？此操作无法撤销。';
  }
}
