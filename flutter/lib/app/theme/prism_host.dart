import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;

/// Offline Web fallbacks for the app's Chinese strings and math symbols.
/// Native targets keep their platform's full system font cascade.
const workbenchFontFallback = kIsWeb
    ? ['SCWorkbench', 'SCMath', 'SCIndices']
    : null;

/// A single router, locale, accessibility tree and compositor. PrismApp itself
/// owns a Navigator 1.0 app; nesting that under MaterialApp.router would split
/// back dispatch and restoration. Mount Prism's actual inherited layers instead.
class PrismHost extends StatelessWidget {
  const PrismHost({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final m = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final theme = p.ThemeData(
      colorScheme: _roles(m.colorScheme),
      scaffoldBackgroundColor: m.scaffoldBackgroundColor,
      platform: m.platform,
      fontFamilyFallback: workbenchFontFallback,
      tapTargetSize: p.TapTargetSize.padded,
      visualDensity: p.VisualDensity.standard,
    );
    return p.Theme(
      data: theme,
      child: p.ViewScope(
        size: size,
        isMobile: size.width < 760,
        child: Builder(
          builder: (context) => p.MeasureScope(
            measure: p.Measure.of(context, textScale),
            child: p.LiquidGlassScope(
              // Use Prism's opaque, non-refracting surfaces under plots.
              // Refraction makes graph lines and tick labels harder to read.
              enabled: false,
              child: p.SurfaceScope(level: p.SurfaceLevel.page, child: child),
            ),
          ),
        ),
      ),
    );
  }

  // Use the same interpolated Monet/high-contrast roles for both libraries.
  p.ColorScheme _roles(ColorScheme c) => p.ColorScheme(
    brightness: c.brightness,
    primary: c.primary,
    onPrimary: c.onPrimary,
    primaryContainer: c.primaryContainer,
    onPrimaryContainer: c.onPrimaryContainer,
    secondary: c.secondary,
    onSecondary: c.onSecondary,
    secondaryContainer: c.secondaryContainer,
    onSecondaryContainer: c.onSecondaryContainer,
    tertiary: c.tertiary,
    onTertiary: c.onTertiary,
    tertiaryContainer: c.tertiaryContainer,
    onTertiaryContainer: c.onTertiaryContainer,
    error: c.error,
    onError: c.onError,
    errorContainer: c.errorContainer,
    onErrorContainer: c.onErrorContainer,
    surface: c.surface,
    onSurface: c.onSurface,
    surfaceDim: c.surfaceDim,
    surfaceBright: c.surfaceBright,
    surfaceContainerLowest: c.surfaceContainerLowest,
    surfaceContainerLow: c.surfaceContainerLow,
    surfaceContainer: c.surfaceContainer,
    surfaceContainerHigh: c.surfaceContainerHigh,
    surfaceContainerHighest: c.surfaceContainerHighest,
    onSurfaceVariant: c.onSurfaceVariant,
    outline: c.outline,
    outlineVariant: c.outlineVariant,
    shadow: c.shadow,
    scrim: c.scrim,
    inverseSurface: c.inverseSurface,
    onInverseSurface: c.onInverseSurface,
    inversePrimary: c.inversePrimary,
    surfaceTint: c.surfaceTint,
  );
}

const prismNotice = 'third_party/prism_ui/NOTICE.supercalculator';

void registerWorkbenchLicenses() {
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString('assets/fonts/NOTICE.txt');
    yield LicenseEntryWithLineBreaks(const [
      'SCWorkbench',
      'SCMath',
      'SCIndices',
    ], text);
  });
  LicenseRegistry.addLicense(() async* {
    final text = await rootBundle.loadString(prismNotice);
    yield LicenseEntryWithLineBreaks(const ['prism_ui'], text);
  });
}

class PrismStringsDelegate extends LocalizationsDelegate<p.UiLocalizations> {
  const PrismStringsDelegate();
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<p.UiLocalizations> load(Locale locale) =>
      SynchronousFuture<p.UiLocalizations>(
        _Strings(locale.languageCode == 'zh'),
      );
  @override
  bool shouldReload(PrismStringsDelegate old) => false;
}

class _Strings implements p.UiLocalizations {
  const _Strings(this.zh);
  final bool zh;
  @override
  String get back => zh ? '返回' : 'Back';
  @override
  String get cancel => zh ? '取消' : 'Cancel';
  @override
  String get clearSearch => zh ? '清空搜索' : 'Clear search';
  @override
  String get close => zh ? '关闭' : 'Close';
  @override
  String get copy => zh ? '复制' : 'Copy';
  @override
  String get cut => zh ? '剪切' : 'Cut';
  @override
  String get dialog => zh ? '对话框' : 'Dialog';
  @override
  String get hidePassword => zh ? '隐藏密码' : 'Hide password';
  @override
  String get more => zh ? '更多' : 'More';
  @override
  String get noSearchResults => zh ? '无匹配结果' : 'No matches';
  @override
  String get paste => zh ? '粘贴' : 'Paste';
  @override
  String get reset => zh ? '重置' : 'Reset';
  @override
  String get select => zh ? '选择' : 'Select';
  @override
  String get search => zh ? '搜索' : 'Search';
  @override
  String get selectAll => zh ? '全选' : 'Select all';
  @override
  String get showLess => zh ? '收起' : 'Show less';
  @override
  String get showMore => zh ? '展开' : 'Show more';
  @override
  String get showPassword => zh ? '显示密码' : 'Show password';
  @override
  String get sort => zh ? '排序' : 'Sort';
  @override
  String get submit => zh ? '提交' : 'Submit';
}
