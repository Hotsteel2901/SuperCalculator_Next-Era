# 统一绘图、拟合和统计工作台 / Unified graphing, fitting and statistics

## 中文
- **绘图 → 大杂烩**：每行一个独立图层。支持 `y=sin(x)`、`x^2/16+y^2/4=1`、`x^2=4*y`、`x^2/4-y^2/9=1`、`(3*cos(t),2*sin(t))`、`r=2*cos(3*theta)`、`(2,1)`、`z=sin(x)*cos(y)`、`vector(-y,x)`、`slope(x-y)`。可指定类型，逐层隐藏或全部显示；错误只影响对应图层。普通滚轮滚动桌面表单；按住 Ctrl/Cmd 在内嵌图上缩放，独立全屏图可直接滚轮缩放。普通绘图模式分别保留各自表达式和参数草稿。交互 3D 曲面仍在独立曲面模式，不伪装成可混合的 2D 图层。混合参数曲线及极坐标默认使用 [0, 2π] 弧度区间，其他参数区间可在专用模式选择。
- **数据分析**：粘贴 `x,y` 两列（接受 x,y 标题、逗号、制表符），选择线性、多项式、指数、幂或对数。多项式模式才会显示次数；输入不合定义域时说明具体数据点。结果包括拟合公式、R²、RMSE、散点与拟合曲线、残差图，以及带残差 CSV。常量响应的 R² 显示为未定义。
- **统计**：输入逗号或空白分隔的有限数值。频数直方图、等宽频率密度直方图、频数条形图、扇形图、累计频率图可单独选择或全部显示。条形图和扇形图按相同观测值计数；超过九类时余下合并为“其他”。频率密度为组频率除以组宽。每张图可放大。备注：“平布直方图”尚不是明确的图种名称，本轮明确提供“等宽频率密度直方图”。
- **设置 → 外观 → 液态玻璃底栏**：启用真实 Prism NavigationDock 玻璃效果；高对比度或减少动效时保持实色。宽桌面使用侧栏，短窗口和软键盘打开时让出空间。绘图表面不折射。
- **高级工具 → 概率分布**：观察值 x 和分位数概率 p 是独立草稿；各分布会显示自己的参数名和示例。

## English
- **Plotting → Mixed plot** overlays independent, auto-detected layers on a 2D canvas: explicit functions, implicit relationships/conics, parametric pairs, polar curves, points, contours, direction fields, and vector fields. The examples above can be pasted directly. Override any layer type, toggle its visibility, or show all. Ordinary wheel scrolls the page; Ctrl/Cmd+wheel zooms the preview. A full-screen chart takes the wheel directly. 3D surfaces remain in the dedicated interactive surface mode. Mixed parametric/polar layers use the default parameter interval [0, 2π]; dedicated modes support custom parameter ranges.
- **Data analysis** accepts pasted two-column data and reports row/domain errors instead of silently dropping data. The selected model controls which inputs appear. Exact model predictions provide residuals, R², RMSE, a fitted-curve overlay and CSV.
- **Statistics** offers count and equal-width relative-density histograms, a frequency bar chart, a pie chart, and a cumulative-frequency chart. Select one or all; each can be enlarged. The categorical charts combine observation values after the nine most frequent into “Other”.
- **Settings → Appearance → Liquid glass dock** enables Prism’s glass dock, with solid fallback for high contrast or reduced motion. Wider desktop layouts use the sidebar; compact full-screen graphs reserve space for the canvas.
- **Advanced tools → Probability distributions** displays mode-specific x or p input and distribution parameters.

Reproduce: run `flutter test test/mixed_plot_test.dart test/mixed_plot_workbench_test.dart test/workbench_upgrade_test.dart` from `flutter/`. Platform-host behavior still requires verification on each native operating system.
