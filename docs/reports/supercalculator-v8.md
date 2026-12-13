# 8.0.0 · 计算器工作台与验收边界

主产品入口为 [Flutter](../../flutter/lib/main.dart)，[Prism 固定来源、许可证及路由说明](../prism-workbench.md) 延续。开发基于 [GitHub master c012230](https://github.com/Hotsteel2901/SuperCalculator_Next-Era/commit/c012230e686d798a554a0ccae279d0af5b5394d3)。主产品版本由 `6.0.0+60000` 升到 `8.0.0+80000`。宿主仍是 `com.supercalc.supercalculator_next_era`，使用 Flutter 生成的 versionName 与 versionCode；是否能覆盖安装还取决于签名、设备、ABI 和已装包版本。仓库根目录的静态 HTML、Python/CLI、原生 Android 与 JNI 仍作为兼容入口，不是新工作台，不能用旧 Android 构建任务验证新界面。

## 怎么用

- 首页第一张卡片进入 **普通计算器**，也可从「更多」或设置里的启动页进入。直接访问 Flutter Web 的 `#/calculator`。左上切普通/科学，保留当前算式。右上是程序员、统计、日期及快捷键说明，以及历史回填。
- **普通逐键**：`2 + 3 × 4 =` 为 20；`200 + 10 % =` 为 220，重复一次等号得 240。百分比先换算为当前操作数，故历史显示可重算的 `200+20` 和 `(220)+(20)`。乘除时百分比只除以 100。AC 清空、CE 清当前数、退格删除、± 改符号。按「(」成对插入，在右括号前按同一位置即可越过它。
- **科学和完整表达式**（包括整段粘贴、智能输入面板）：按优先级求值，`2+3*4` 为 14；`3+50%` 为 3.5。该面板与计算器里的 % 是后缀百分数；求余用 `mod(a,b)`，绘图沿用原有中缀 %。幂右结合：`-2^2 = -4`、`2^3^2 = 512`。`DEG` 下 `sin(30)+sqrt(81) = 9.5`；改 `RAD` 再算，角度制不会被猜测。三角/反三角按角度制，双曲函数与指数不换角度。横向滑动短屏函数栏、工具栏和分组以取用额外项目。
- **记忆**：MC 清记忆、MR 读取、MS 覆盖存入、M+ / M− 累加与累减。点历史算式继续编辑，或点右侧图标取结果。关闭自动保存后不写入新记录；已存记忆与角度偏好仍独立保留。草稿和撤销栈不会在应用关闭后恢复。浏览器的无痕/清理数据会影响保留。
- **快捷输入**：点点阵键，或 `Ctrl+I`。数字页有 0 至 9、小数、正负、科学计数 E、分数模板、π、幂和下一参数。选中文字再点函数可包住选区；点 `下一参数` 或合适位置的 Tab 移到下一个参数或右括号。符号页保留收藏、最近使用、函数与模板。绘图可用与模式有关的 x、y、t、θ；普通计算器不虚构变量取值。
- **纠错示例**：键入 `sqtr(16)`，查看标出的第 1–4 位与替换后的 `sqrt(16)`，点候选或按 `Alt+1`，`Ctrl+Z` 可一次撤销，`Ctrl+Y` 重做。`pow(2 3)`、`2+*3`、`6.3.1` 和错配括号有歧义时提供解释和候选；`sqrt(-1)`、除以零、角度极点不造数值。选中位置不提交。接受前不会计算另一条猜测出来的算式。统一全角数字、标点和数学符号，不将函数名、变量和单位当普通文本翻译。
- **物理键盘**：回车或 = 计算，F9 改符号，Backspace 退格、Delete 清当前数、Esc 清空，Ctrl+C/V 复制/粘贴，Ctrl+Z/Y 撤销/重做。系统或输入法正在组词时不会代为提交。分享只在主动点击后交给系统；没有可用目标时提示或回退复制。不能用本地测试代替真实接收应用验收。

## 功能对照

以下仅是选择常见功能的依据；不复刻厂商界面或素材，也不声称覆盖每家产品的全部功能。

| 参考资料 | 实现及验证入口 | 明确边界 |
| --- | --- | --- |
| [Windows 计算器](https://support.microsoft.com/en-us/windows/apps/use-the-calculator-in-windows) | 普通、科学、内存、历史、日期差和位运算由 `features/pocket` 提供。绘图、进制/单位换算、财务等继续走原工作台 | 不接实时汇率；位运算为 8/16/32/64 位有符号整数，十六进制等可输入补码，不是任意精度编程语言 |
| [iPhone 基本计算](https://support.apple.com/guide/iphone/use-the-basic-calculator-iph1ac0b5cc/27/ios/27) 与 [科学计算](https://support.apple.com/en-tm/guide/iphone/iphb977c4c0e/ios) | 逐步结算、重复等号、取消、改符号、百分比、历史、角度、科学函数，见 `pocket_engine_test.dart` 和 `pocket_ui_test.dart` | 普通模式重复上一步的已换算操作数；不是厂商特有的笔记、同步、摄像头或手写系统 |
| [GNOME 科学计算](https://help.gnome.org/gnome-calculator/scientific.html)、[显示](https://help.gnome.org/gnome-calculator/number-display.html) 与 [程序员模式](https://help.gnome.org/gnome-calculator/mode-programming.html) | 三角、反三角、双曲、幂和根、阶乘、指数对数、排列组合、常量、科学计数、分数、进制转换、与/或/异或/非及移位 | 有限实数为主，复数与高等计算仍有独立入口。统计提供总数、和、均值、中位数、极值及两类标准差，日期用 UTC 公历民用日，支持 1 至 9999 年 |
| 真实手机显示反馈 | `SettingsTile` 按控制类型分行；普通开关与箭头始终占同一行的 Prism 尾槽。绘图缩小、放大、适配曲线、复位为显式对比度的路径按钮 | 以 Chromium 生产版帧像素和真实事件、Flutter 几何与系统通道验证；模拟视窗不是 Android 实物 |

## 代码与边界

1. `core/compute/local_assistant.dart`：本地前缀索引、语法上下文、函数参数数目、编辑距离与相邻字符互换，按光标/选区给出有界候选。最多显示 18 个不同建议、每个修复最多 3 个选项；不做联网推理，不保证识别任意数学意图。诊断范围使用 Dart/Flutter 的 UTF-16 位置。键盘与点按使用相同编辑值，保护输入法 composing 区间。数字页短横屏为左右分栏，放大文字和极短可用高度允许滚动。
2. `computation.dart` 与 `pocket_numbers.dart`：普通/科学使用同一组 Dart 词法、语法和表达式树。编译阶段只折叠安全常量，不改浮点运算顺序，保留原树给有理数回溯。常见坐标积走预编译路径；超过有理数范围或超越函数按有限双精度显示，近似值标注 ≈，不把格式化值伪装成精确结果。数值编辑限 1024，绘图输入及规范化后限 2048，解析深度 128，自定义函数求值预算 4096；工作台撤销 64 步。基于原始算式的历史回填避免先把显示文本截短。
3. `calc_core.c` 在原有 RPN 路径折叠相邻字面量子树，出错保留原指令，隔离错误和回调计数。平方路径、正切奇点防护及 FFI 计划缓存同时落地，没有改 JNI 签名。`FfiCalcBackend` 仍负责适用的高级模块，编译计划按输入缓存至 96 项。Web 与普通/科学工作台使用 Dart；扩展表达式按现有 FFI 契约选择 Dart，不把其结果冒称全部由 C 求出。C ABI 覆盖子集，不承诺跨平台逐位相同。
4. `l10n/app_zh.arb`、`app_en.arb` 和 `math_strings.dart` 将菜单、模块、读屏操作、诊断、图例、动态数值及历史显示与可计算表达式分开。保留标准数学、单位、专有名词、授权原文和用户本人的数据。新旧术语映射对已知错误回归；意外第三方异常可能仍含原文。
5. `core/ui/dial.dart` 提供 144 个原创 24 单位 Prism 路径；工具、底栏、模块和绘图不再以旧 Material 字体码位识别。平台或框架自带的系统菜单、权限、文本选择、分享面板等不属于自绘资源。应用标识母版为 `flutter/assets/branding/supercalculator-mark.svg`；可用 `python3 tool/render_dial_icons.py` 和 CairoSVG 2.8.2 重建移动图标、Win ICO、Apple 资源、Web 和启动矢量。分发时保留项目、Prism、字体及依赖的版权和许可声明。
6. 未引入账户、云端存储或统计上报。计算器独立的本地记忆、模式和角度存储键为 `supercalculator.dial.v8`，现有历史和设置使用原键，读取异常不阻断计算。不要在含敏感数据的共享设备上依赖浏览器本地存储的保密性。

## 在源码根目录复核

Linux，Flutter 3.47.6 / Dart 3.13.5。先安装匹配工具链和依赖；编译出的 Web 运行时不依赖 CDN。命令为 POSIX shell：

```sh
python3 tool/ci/validate_repo.py
node tool/ci/test_legacy_web.cjs
python3 tool/ci/test_backend.py
mkdir -p /tmp/sc8-test
gcc -std=c11 -Wall -Wextra -Wpedantic -O2 -fPIC \
  -DSUPERCALC_CORE_BUILD -shared -I native/calc_core/include \
  calc_core.c native/calc_core/src/supercalc_core.c -lm \
  -o /tmp/sc8-test/libsupercalc_core.so
gcc -std=c11 -O2 -I native/calc_core/include native/calc_core/tests/smoke_test.c \
  -L/tmp/sc8-test -Wl,-rpath,/tmp/sc8-test -lsupercalc_core -o /tmp/sc8-test/smoke
/tmp/sc8-test/smoke
cd flutter
flutter pub get
flutter gen-l10n
flutter analyze
export LD_LIBRARY_PATH=/tmp/sc8-test
export SUPERCALC_TEST_NATIVE=1
flutter test --concurrency=2 --reporter expanded
flutter test test/bench/expression_bench.dart --reporter expanded
flutter build web --release --no-web-resources-cdn --base-href /SuperCalculator_Next-Era/
```

在 `flutter/` 下，安装 Playwright Python、Pillow 和兼容 Chromium 后，运行以下可选验收。脚本只服务回环地址，全部外站请求会被拦截且判失败。每次用新的输出目录；可用 `SC_CASES=settings360,graph390` 指定分组。

```sh
CHROMIUM=/usr/bin/chromium SC_WEB="$PWD/build/web" SC_BROWSER=/tmp/sc8-browser \
  python3 ../tool/ci/v8_browser.py
SC_CAPTURE=/tmp/sc8-film SC_VIDEO=1 flutter test test/visual/prism_capture.dart \
  --plain-name 'Dial v8:'
```

Android 使用原仓库的 [Flutter Platform Builds](../../.github/workflows/flutter-platform-builds.yml) 或 `tool/bootstrap_flutter_platforms.sh` 生成宿主并复写图标、启动页和预测性返回标志。建议再检查 `python3 tool/apply_launch_art.py --check`。涉及自动签名或正式分发时必须自行确认包签名与许可证。运行时请使用 Android 13–16 真机检查手势预览、中途取消、单层提交、输入法、内嵌栈及分享。桌面和 Apple 运行时也要在对应平台复测。
