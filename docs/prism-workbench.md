# Prism 工作台：接入范围、构建与验收

> 本文保留首次集成时的基线。后续计算工作台、Dial 路径图标、输入与后端的变更见 [8.0.0 说明](reports/supercalculator-v8.md)。

主产品是 `flutter/lib/main.dart`。它读取原有偏好，启动一个 Riverpod 容器、一套
`GoRouter` 和一个 `MaterialApp.router`。没有第二个应用、第二套返回分发或外置 WebView。

## 来源与依赖

- 基线：[SuperCalculator 的 GitHub master 3e7a5ae](https://github.com/Hotsteel2901/SuperCalculator_Next-Era/commit/3e7a5aea820471e45025f8c54a41375cf948920c)。
- 依据 [FlClash 3a20990 的 plugins 目录](https://github.com/concord-net/FlClash/tree/3a209900f81149df978c3daa5052bc05b38975d1/plugins)
  中 `prism_ui` 的 gitlink 锁定 [chen08209/prism_ui cae9a43](https://github.com/chen08209/prism_ui/tree/cae9a43572bddb9b20b9350ef7fde3f434a758c7)，版本 0.1.3。不是跟踪其分支最新值。
- 以本地包形式带入 [Prism 的运行时、生成源码和着色器](../flutter/third_party/prism_ui/)，无需初始化子模块。上游库保留
  [GPL](../flutter/third_party/prism_ui/LICENSE)、[原始 NOTICE](../flutter/third_party/prism_ui/NOTICE)
  和[兼容修改及其余许可文本](../flutter/third_party/prism_ui/NOTICE.supercalculator)。关于页可离线查看。项目自身保持 [AGPL-3.0-or-later](../LICENSE)。
- 兼容 Flutter 3.47.6：两处显式导入 `ScrollCacheExtent`，键盘路径改用跨平台判断，
  Web 的 `pushClipRSuperellipse` 显式传入裁剪模式；生成文件只移除一行行尾空白。
  锁文件使用标准 pub.dev，新增本地 Prism 和 `path_parsing`，`test_api` 使用 SDK 要求的 0.7.12。
- [Web 本地字体](../flutter/assets/fonts/NOTICE.txt) 来自 Noto Sans CJK SC、Noto Sans Math 和 Noto Sans 的重命名字集（SIL OFL 1.1）。覆盖内置界面与常用数学符号，不声称覆盖用户能输入的所有 Unicode 字形。
  [字集重建脚本](../tool/subset_workbench_fonts.py) 校验输入 SHA-256，不是编译前置条件。加入新的中文词条后更新字集。
  App 通过 `LicenseRegistry` 注册 Prism 和字体信息。

## 三个独立层次

1. **界面**：[PrismHost](../flutter/lib/app/theme/prism_host.dart) 注入真实的
   `Theme / ViewScope / MeasureScope / LiquidGlassScope / SurfaceScope` 与中英本地化。
   页面沿用 Monet 与无障碍参数，绘图及阅读表面不折射背景。底部 `NavigationDock` 与
   侧栏 `NavigationSidebar` 共用同一导航器；卡片、列表、输入、选择器、开关、滑块、
   工具提示、按钮、进度、确认内容使用 Prism。框架保留可折叠标题、脚手架、弹层/
   键盘与文本选择、系统消息等机制；数学图形继续用原交互画布，不改采样与求值器。
   [路由表](../flutter/lib/app/router.dart) 覆盖首页、绘图、微积分、方程、微分方程、
   信号、数据分析、统计、线性代数、工具、高级工具、历史、设置、关于，以及“更多”。
2. **按压和共享转场**：[PressableScale](../flutter/lib/core/ui/expressive/motion.dart)
   带当前速度反转弹簧，支持松手、取消、滚动、键盘及语义激活。
   [FlightAnchor](../flutter/lib/core/ui/flight.dart) 绑定实例及其当次身份，而非标题或 URL。
   首页十张模块卡、绘图快捷入口、速算发送、历史与最近表达式、筛选后的“更多”、
   设置到关于、许可说明、历史详情和可放大图表均打开真实内容。只截取来源小区域，目标始终是
   活的页面；正向、退回和取消使用同一函数，每次绘制按当前布局重新换算。
   原项被删、回收、完全离屏、深链/冷启动没有来源时不找同名替身，直接过渡。
   纯操作按键、模式选择、预设和外部链接不伪造详情页。无视频播放器。
3. **返回**：[WorkbenchBack](../flutter/lib/core/ui/back_layers.dart) 监听 Flutter
   Android 返回事件，跟踪根与 shell 两层的当前路由。优先消化最上层的搜索、输入历史或
   停靠面板，再处理对话框、选择器、全屏或模块页。拖到 100% 仍可取消；提交从当前值
   反转一次，而不是先重放再弹栈。未保存的数学页输入用 `PopScope` 提前阻止离开，
   通过确认后才放行；仅预览不会丢值。设置自动保存、绘图实时同步，不重复询问。
   减弱动态和硬件按键走普通单层返回，根页交还系统。无自制 Android 屏幕边缘识别器，
   不抢绘图区或系统输入法的手势。

## 构建与分发

```bash
cd flutter
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build web --release --no-web-resources-cdn --base-href /SuperCalculator_Next-Era/
```

GitHub Pages 使用 [deploy-flutter-pages.yml](../.github/workflows/deploy-flutter-pages.yml)，
其部署前缀来自 Pages，不写死为本例。上传的是 `flutter/build/web`。根目录静态
`index.html` 是旧版对照；不是新 UI 的入口，也不是用 CSS 伪装的 Prism。
旧 Python/Tk 与 `android/` Java/JNI 应用已保留，旧的 Windows EXE/Android APK
独立工作流仍打包旧界面，不能用来验证本次 Flutter 修改。计算、CLI、FFI、JNI
没有随界面迁移而重写。

Android 使用已配置并获许可的 SDK、JDK 和 NDK。宿主不入库。
[本地全平台初始化](../tool/bootstrap_flutter_platforms.sh) 和
[Flutter Platform Builds](../.github/workflows/flutter-platform-builds.yml) 的 Android 任务
会在 `flutter create` 后执行 [宿主修补脚本](../tool/prepare_flutter_android.py)。
如只生成 Android，请在干净工作副本的 `flutter/` 下执行：

```bash
flutter create --no-pub --platforms=android --org com.supercalc --project-name supercalculator_next_era .
python3 ../tool/prepare_flutter_android.py
python3 ../tool/apply_launch_art.py
python3 ../tool/apply_launch_art.py --check
flutter pub get
flutter gen-l10n
flutter build apk --release
```

上述本地命令用于 UI/回退计算路径。若要同时打包 arm64 C 核心和品牌图标，
采用 Flutter Platform Builds 的图标复制与 NDK 步骤；不要改仓库根目录的旧版 manifest。
脚本仅处理 Flutter embedding v2，显式开启 `android:enableOnBackInvokedCallback`，可重复运行。
Flutter 的 `NavigationNotification` 决定何时由框架接手；开启 manifest 标志本身并不能证明跟手返回。

## 验收

```bash
cd flutter
flutter test test/prism_navigation_test.dart --reporter expanded
SC_CAPTURE="$PWD/build/prism-proof" SC_VIDEO=1 flutter test test/visual/prism_capture.dart
ffmpeg -framerate 30 -i build/prism-proof/sequence/%04d.png -c:v libx264 -pix_fmt yuv420p -crf 16 build/prism-proof/demo.mp4
```

普通测试由 [系统通道辅助代码](../flutter/test/support/workbench.dart) 投递真实的
`flutter/backgesture` 方法调用，而不是直接调用业务方法。可选截图测试用 Flutter
引擎逐帧渲染，默认用包内字集代替测试环境的占位字体；`SC_TEXT_FONT` 可指定另一个
本地字体。离线运行时将 Flutter SDK 根目录导出为 `FLUTTER_ROOT` 以加载 Material 图标。
这不是手机录屏，也不是帧率基准。

真机另验：Android 14 开启预测返回选项或使用支持该功能的 Android 15+ 手势导航。
测试两侧起手、缓慢拖动、反向松手、提交一次、三键普通返回；依次经过“更多”筛选、
数值编辑/放弃确认、绘图全屏、键盘/底部面板、设置搜索。旋转或分屏后验证未串卡。
核对手势取消保留编辑和缩放、根页面退出系统、TalkBack 朗读与实体键盘焦点。
其他原生平台也需在对应机器上做宿主级验证。
