// Hand-drawn Dial glyphs on the Prism 24-unit grid. Each path is a
// stroke centreline, not a Material codepoint; all rendering is local.
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/prism_ui.dart' as p;
import 'package:prism_ui/icons/icons.dart' as g;

typedef DialSymbol = g.Glyph;

/// Explicit sizing and inherited paint without a platform font dependency.
class DialIcon extends StatelessWidget {
  const DialIcon(
    this.glyph, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });
  final DialSymbol? glyph;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final side = size ?? theme.size ?? 22;
    if (glyph == null) return SizedBox.square(dimension: side);
    final icon = g.GlyphIcon(
      glyph!,
      size: side,
      color: color ?? theme.color ?? Theme.of(context).colorScheme.onSurface,
    );
    return semanticLabel == null
        ? icon
        : Semantics(image: true, label: semanticLabel, child: icon);
  }
}

/// Never let a card's ambient accent become foreground-on-accent. All four
/// plot controls and secondary curve actions resolve a concrete color pair.
class DialAction extends StatelessWidget {
  const DialAction({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });
  final DialSymbol icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    final bg = onPressed == null ? s.surfaceContainerHighest : s.primary;
    final given = onPressed == null ? s.onSurfaceVariant : s.onPrimary;
    final l = bg.computeLuminance();
    final f = given.computeLuminance();
    final ratio = f > l ? (f + .05) / (l + .05) : (l + .05) / (f + .05);
    final paint = ratio >= 4.5
        ? given
        : (l > .18 ? Colors.black : Colors.white);
    return p.IconButton.filled(
      tooltip: tooltip,
      onPressed: onPressed,
      style: p.ButtonStyle.from(
        backgroundColor: bg,
        foregroundColor: paint,
        disabledForegroundColor: paint,
        disabledBackgroundColor: bg,
        minimumSize: const Size.square(48),
      ),
      icon: DialIcon(icon, color: paint, size: 22),
    );
  }
}

abstract final class Dial {
  static const home = g.Glyph([
    g.GlyphPath(
      'M3 11L11 4Q12 3 13 4L21 11M5 10V19Q5 21 7 21H10V15H14V21H17Q19 21 19 19V10',
      role: g.GlyphRole.line,
    ),
  ]);
  static const showChart = g.Glyph([
    g.GlyphPath(
      'M3 17C6 17 6 5 10 6S14 22 18 13L21 6M3 21H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const functions = g.Glyph([
    g.GlyphPath(
      'M6 19C11 23 11 16 12 9Q13 1 18 4M7 10H17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const accountTree = g.Glyph([
    g.GlyphPath(
      'M4 4H10V9H4ZM14 15H20V20H14ZM7 9V17H14M10 7H18V11',
      role: g.GlyphRole.line,
    ),
  ]);
  static const deviceHub = g.Glyph([
    g.GlyphPath(
      'M9 12A3 3 0 1 0 15 12A3 3 0 1 0 9 12M12 9V3M4 18L10 14M14 14L20 18M10 3H14M3 17L5 20M19 20L21 17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const graphicEq = g.Glyph([
    g.GlyphPath(
      'M3 11V13M7 7V17M11 3V21M15 8V16M19 5V19M22 11V13',
      role: g.GlyphRole.line,
    ),
  ]);
  static const insights = g.Glyph([
    g.GlyphPath(
      'M4 20V16M10 20V13M16 20V10M4 11L10 8L13 9L20 3M15 3H20V8',
      role: g.GlyphRole.line,
    ),
  ]);
  static const barChart = g.Glyph([
    g.GlyphPath(
      'M3 20H21M5 17V11H8V17M11 17V4H14V17M17 17V8H20V17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const grid4x4 = g.Glyph([
    g.GlyphPath(
      'M3 3H21V21H3ZM9 3V21M15 3V21M3 9H21M3 15H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const build = g.Glyph([
    g.GlyphPath(
      'M12 8Q12 2 18 3L15 6L18 9L21 6Q22 12 16 12L8 20Q5 22 3 19Q2 17 4 15Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const science = g.Glyph([
    g.GlyphPath(
      'M9 3H15M10 3V10L4 19Q3 21 6 21H18Q21 21 20 19L14 10V3M8 14H16M11 17H12',
      role: g.GlyphRole.line,
    ),
  ]);
  static const history = g.Glyph([
    g.GlyphPath(
      'M4 10A8 8 0 1 1 5 17M3 5L4 10H9M12 7V12L16 14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const settings = g.Glyph([
    g.GlyphPath(
      'M4 6H9M13 6H20M4 12H14M18 12H20M4 18H6M10 18H20M9 6A2 2 0 1 0 13 6A2 2 0 1 0 9 6M14 12A2 2 0 1 0 18 12A2 2 0 1 0 14 12M6 18A2 2 0 1 0 10 18A2 2 0 1 0 6 18',
      role: g.GlyphRole.line,
    ),
  ]);
  static const gridView = g.Glyph([
    g.GlyphPath(
      'M4 4H10V10H4ZM14 4H20V10H14ZM4 14H10V20H4ZM14 17H20M17 14V20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const calculate = g.Glyph([
    g.GlyphPath(
      'M7 3H17Q20 3 20 6V18Q20 21 17 21H7Q4 21 4 18V6Q4 3 7 3ZM8 7H16M8 14H12M10 12V16M15 13H16M15 16H16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const add = g.Glyph([
    g.GlyphPath('M4 12H20M12 4V20', role: g.GlyphRole.line),
  ]);
  static const remove = g.Glyph([
    g.GlyphPath('M4 12H20', role: g.GlyphRole.line),
  ]);
  static const fitScreen = g.Glyph([
    g.GlyphPath(
      'M3 9V4H8M16 4H21V9M21 15V20H16M8 20H3V15M7 14L10 10L14 14L17 10',
      role: g.GlyphRole.line,
    ),
  ]);
  static const centerFocusStrong = g.Glyph([
    g.GlyphPath(
      'M5 8A8 8 0 1 1 4 14M4 3L5 8L10 7M9 13H15M12 10V16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const fullscreen = g.Glyph([
    g.GlyphPath(
      'M4 10V4H10M14 4H20V10M20 14V20H14M10 20H4V14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const zoomInMap = g.Glyph([
    g.GlyphPath(
      'M3 8H8V3M16 3V8H21M21 16H16V21M8 21V16H3',
      role: g.GlyphRole.line,
    ),
  ]);
  static const arrowForward = g.Glyph([
    g.GlyphPath('M3 12H21M14 5L21 12L14 19', role: g.GlyphRole.line),
  ]);
  static const arrowBack = g.Glyph([
    g.GlyphPath('M21 12H3M10 5L3 12L10 19', role: g.GlyphRole.line),
  ]);
  static const arrowOutward = g.Glyph([
    g.GlyphPath('M5 19L19 5M8 5H19V16', role: g.GlyphRole.line),
  ]);
  static const arrowUpward = g.Glyph([
    g.GlyphPath('M12 21V3M5 10L12 3L19 10', role: g.GlyphRole.line),
  ]);
  static const arrowDownward = g.Glyph([
    g.GlyphPath('M12 3V21M5 14L12 21L19 14', role: g.GlyphRole.line),
  ]);
  static const northEast = g.Glyph([
    g.GlyphPath('M5 19L19 5M10 5H19V14', role: g.GlyphRole.line),
  ]);
  static const northWest = g.Glyph([
    g.GlyphPath('M19 19L5 5M14 5H5V14', role: g.GlyphRole.line),
  ]);
  static const chevronLeft = g.Glyph([
    g.GlyphPath('M15 5L8 12L15 19', role: g.GlyphRole.line),
  ]);
  static const chevronRight = g.Glyph([
    g.GlyphPath('M9 5L16 12L9 19', role: g.GlyphRole.line),
  ]);
  static const check = g.Glyph([
    g.GlyphPath('M4 12L10 18L20 6', role: g.GlyphRole.line),
  ]);
  static const checkCircle = g.Glyph([
    g.GlyphPath(
      'M21 12A9 9 0 1 1 16 4M8 12L12 16L21 5',
      role: g.GlyphRole.line,
    ),
  ]);
  static const circle = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 1 12 21A9 9 0 1 1 12 3Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const close = g.Glyph([
    g.GlyphPath('M5 5L19 19M19 5L5 19', role: g.GlyphRole.line),
  ]);
  static const restartAlt = g.Glyph([
    g.GlyphPath('M5 8A8 8 0 1 1 4 15M4 3L5 8H10', role: g.GlyphRole.line),
  ]);
  static const sync = g.Glyph([
    g.GlyphPath(
      'M4 12A8 8 0 0 1 18 7L20 10M20 5V10H15M20 14A8 8 0 0 1 6 17L4 14M4 19V14H9',
      role: g.GlyphRole.line,
    ),
  ]);
  static const undo = g.Glyph([
    g.GlyphPath(
      'M4 10H14C22 10 22 19 16 20M10 4L4 10L10 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const redo = g.Glyph([
    g.GlyphPath(
      'M20 10H10C2 10 2 19 8 20M14 4L20 10L14 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const backspace = g.Glyph([
    g.GlyphPath(
      'M3 12L8 5H19Q21 5 21 7V17Q21 19 19 19H8ZM11 9L17 15M17 9L11 15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const deleteSweep = g.Glyph([
    g.GlyphPath(
      'M3 6H15M7 3H11M5 9L6 20H12L13 9M9 10V16M16 11H21M16 15H19',
      role: g.GlyphRole.line,
    ),
  ]);
  static const cleaningServices = g.Glyph([
    g.GlyphPath(
      'M4 19H17Q15 17 16 13L11 8Q6 9 4 19ZM9 10L15 16M13 10L20 3M8 19L9 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const copy = g.Glyph([
    g.GlyphPath(
      'M9 9Q9 7 11 7H18Q20 7 20 9V19Q20 21 18 21H11Q9 21 9 19ZM5 16H4V5Q4 3 6 3H14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const contentCopy = g.Glyph([
    g.GlyphPath('M8 8H19V21H8ZM5 16H4V3H14V4', role: g.GlyphRole.line),
  ]);
  static const copyAll = g.Glyph([
    g.GlyphPath(
      'M9 8H20V21H9ZM5 17H4V14M4 10V6M4 3H8M12 3H15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const edit = g.Glyph([
    g.GlyphPath(
      'M4 20L5 15L17 3L21 7L9 19ZM14 6L18 10',
      role: g.GlyphRole.line,
    ),
  ]);
  static const draw = g.Glyph([
    g.GlyphPath(
      'M3 18Q5 12 8 15T13 18M9 12L18 3L21 6L12 15M15 20H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const openInNew = g.Glyph([
    g.GlyphPath(
      'M11 4H6Q4 4 4 6V18Q4 20 6 20H18Q20 20 20 18V13M11 13L21 3M15 3H21V9',
      role: g.GlyphRole.line,
    ),
  ]);
  static const search = g.Glyph([
    g.GlyphPath(
      'M10 3A7 7 0 1 0 10 17A7 7 0 1 0 10 3ZM15 15L21 21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const searchOff = g.Glyph([
    g.GlyphPath(
      'M5 5L20 20M9 3A7 7 0 0 1 17 11M3 9A7 7 0 0 0 14 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const filterAlt = g.Glyph([
    g.GlyphPath('M3 4H21L14 12V19L10 21V12Z', role: g.GlyphRole.line),
  ]);
  static const info = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM12 8V8.4M10 12H12V16H14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const error = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM12 7V13M12 16V16.5',
      role: g.GlyphRole.line,
    ),
  ]);
  static const warningAmber = g.Glyph([
    g.GlyphPath(
      'M10 5Q12 2 14 5L21 18Q22 20 19 20H5Q2 20 3 18ZM12 9V13M12 16V16.4',
      role: g.GlyphRole.line,
    ),
  ]);
  static const verified = g.Glyph([
    g.GlyphPath(
      'M12 3L15 5H19V9L21 12L19 15V19H15L12 21L9 19H5V15L3 12L5 9V5H9ZM8 12L11 15L16 9',
      role: g.GlyphRole.line,
    ),
  ]);
  static const person = g.Glyph([
    g.GlyphPath(
      'M12 3A4 4 0 1 1 12 11A4 4 0 1 1 12 3ZM4 21Q4 15 12 15Q20 15 20 21Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const historyToggleOff = g.Glyph([
    g.GlyphPath(
      'M5 7A8 8 0 0 1 20 12M3 5L20 21M4 12A8 8 0 0 0 12 20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const bookmarkAdd = g.Glyph([
    g.GlyphPath(
      'M5 4H13M5 4V21L12 17L19 21V13M18 3V9M15 6H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const star = g.Glyph([
    g.GlyphPath(
      'M12 3L15 9L21 10L16.5 14L18 21L12 18L6 21L7.5 14L3 10L9 9ZM10 13L12 11L14 13',
      role: g.GlyphRole.line,
    ),
  ]);
  static const starBorder = g.Glyph([
    g.GlyphPath(
      'M12 3L15 9L21 10L16.5 14L18 21L12 18L6 21L7.5 14L3 10L9 9Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const speed = g.Glyph([
    g.GlyphPath(
      'M3 17A9 9 0 1 1 21 17M7 17H17M12 14L18 7M6 11L8 12',
      role: g.GlyphRole.line,
    ),
  ]);
  static const timeline = g.Glyph([
    g.GlyphPath('M3 18L9 10L14 14L20 5M3 16V20M20 3V7', role: g.GlyphRole.line),
  ]);
  static const trendingUp = g.Glyph([
    g.GlyphPath('M3 18L9 11L14 15L21 5M15 5H21V11', role: g.GlyphRole.line),
  ]);
  static const autoGraph = g.Glyph([
    g.GlyphPath(
      'M3 18L9 11L14 15L21 6M6 3V9M3 6H9M14 4V6M13 5H15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const addChart = g.Glyph([
    g.GlyphPath(
      'M4 4V20H20M8 16V12M12 16V9M16 16V14M18 3V9M15 6H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const areaChart = g.Glyph([
    g.GlyphPath(
      'M3 20V5L10 12L15 7L21 14V20ZM3 13L10 17L21 10',
      role: g.GlyphRole.line,
    ),
  ]);
  static const scatterPlot = g.Glyph([
    g.GlyphPath(
      'M4 18H6V20H4ZM9 11H11V13H9ZM15 14H17V16H15ZM18 4H20V6H18ZM5 6H7V8H5Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const stackedBarChart = g.Glyph([
    g.GlyphPath(
      'M4 20V10H8V20ZM4 15H8M11 20V4H15V20ZM11 12H15M18 20V8H21V20ZM18 15H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const multilineChart = g.Glyph([
    g.GlyphPath(
      'M3 17C7 17 6 5 12 6S17 18 21 8M3 10C8 10 8 20 13 19S18 12 21 14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const terrain = g.Glyph([
    g.GlyphPath(
      'M2 19L9 6L13 12L16 8L22 19ZM7 10L10 13L12 11',
      role: g.GlyphRole.line,
    ),
  ]);
  static const waves = g.Glyph([
    g.GlyphPath(
      'M3 7Q6 4 9 7T15 7T21 7M3 12Q6 9 9 12T15 12T21 12M3 17Q6 14 9 17T15 17T21 17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const radar = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 21 12M12 7A5 5 0 1 0 17 12M12 12L20 4',
      role: g.GlyphRole.line,
    ),
  ]);
  static const mergeType = g.Glyph([
    g.GlyphPath(
      'M4 20L12 12L20 20M12 12V3M7 8L12 3L17 8',
      role: g.GlyphRole.line,
    ),
  ]);
  static const compareArrows = g.Glyph([
    g.GlyphPath('M3 8H19L15 4M21 16H5L9 20', role: g.GlyphRole.line),
  ]);
  static const swapHoriz = g.Glyph([
    g.GlyphPath(
      'M3 8H20M15 3L20 8L15 12M21 16H4M9 12L4 16L9 21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const tune = g.Glyph([
    g.GlyphPath(
      'M3 6H8M12 6H21M3 12H14M18 12H21M3 18H6M10 18H21M8 4H12V8H8ZM14 10H18V14H14ZM6 16H10V20H6Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const equalizer = g.Glyph([
    g.GlyphPath(
      'M5 21V15M5 10V3M3 11H7V15H3ZM12 3V6M10 6H14V10H10ZM12 10V21M19 3V14M17 14H21V18H17ZM19 18V21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const grid3x3 = g.Glyph([
    g.GlyphPath('M8 3V21M16 3V21M3 8H21M3 16H21', role: g.GlyphRole.line),
  ]);
  static const gridOn = g.Glyph([
    g.GlyphPath('M4 4H20V20H4ZM4 12H20M12 4V20', role: g.GlyphRole.line),
  ]);
  static const tableChart = g.Glyph([
    g.GlyphPath('M4 4H20V20H4ZM4 9H20M9 9V20M15 9V20', role: g.GlyphRole.line),
  ]);
  static const tableView = g.Glyph([
    g.GlyphPath('M4 4H20V20H4ZM4 9H20M4 15H20M10 4V20', role: g.GlyphRole.line),
  ]);
  static const listAlt = g.Glyph([
    g.GlyphPath(
      'M4 5H6V7H4ZM4 11H6V13H4ZM4 17H6V19H4ZM10 6H20M10 12H20M10 18H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const dataArray = g.Glyph([
    g.GlyphPath(
      'M8 3H4V21H8M16 3H20V21H16M9 12H10M14 12H15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const dataObject = g.Glyph([
    g.GlyphPath(
      'M9 3Q6 3 6 7Q6 12 3 12Q6 12 6 17Q6 21 9 21M15 3Q18 3 18 7Q18 12 21 12Q18 12 18 17Q18 21 15 21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const code = g.Glyph([
    g.GlyphPath('M9 5L3 12L9 19M15 5L21 12L15 19', role: g.GlyphRole.line),
  ]);
  static const tag = g.Glyph([
    g.GlyphPath('M3 4H12L21 13L13 21L3 11ZM7 8H8V9H7Z', role: g.GlyphRole.line),
  ]);
  static const numbers = g.Glyph([
    g.GlyphPath('M9 3L6 21M18 3L15 21M4 8H21M3 16H20', role: g.GlyphRole.line),
  ]);
  static const percent = g.Glyph([
    g.GlyphPath(
      'M5 19L19 5M4 7A3 3 0 1 0 10 7A3 3 0 1 0 4 7M14 17A3 3 0 1 0 20 17A3 3 0 1 0 14 17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const layers = g.Glyph([
    g.GlyphPath(
      'M3 8L12 3L21 8L12 13ZM3 12L12 17L21 12M3 16L12 21L21 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const storage = g.Glyph([
    g.GlyphPath(
      'M4 6C4 2 20 2 20 6C20 10 4 10 4 6ZM4 6V18C4 22 20 22 20 18V6M4 12C4 16 20 16 20 12',
      role: g.GlyphRole.line,
    ),
  ]);
  static const straighten = g.Glyph([
    g.GlyphPath(
      'M3 15L15 3L21 9L9 21ZM7 11L10 14M10 8L12 10M13 5L16 8',
      role: g.GlyphRole.line,
    ),
  ]);
  static const linearScale = g.Glyph([
    g.GlyphPath(
      'M3 12H21M3 8V16M8 10V14M12 8V16M16 10V14M21 8V16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const lineWeight = g.Glyph([
    g.GlyphPath(
      'M4 5H20M4 10H20V11H4ZM4 16H20V19H4ZM4 17H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const transform = g.Glyph([
    g.GlyphPath(
      'M4 8V4H8M16 4H20V8M20 16V20H16M8 20H4V16M8 8H16V16H8ZM15 9L20 4',
      role: g.GlyphRole.line,
    ),
  ]);
  static const unfoldMore = g.Glyph([
    g.GlyphPath('M7 8L12 3L17 8M7 16L12 21L17 16', role: g.GlyphRole.line),
  ]);
  static const verticalAlignTop = g.Glyph([
    g.GlyphPath('M4 4H20M12 21V8M7 13L12 8L17 13', role: g.GlyphRole.line),
  ]);
  static const verticalAlignBottom = g.Glyph([
    g.GlyphPath('M4 20H20M12 3V16M7 11L12 16L17 11', role: g.GlyphRole.line),
  ]);
  static const cropSquare = g.Glyph([
    g.GlyphPath(
      'M6 4H18Q20 4 20 6V18Q20 20 18 20H6Q4 20 4 18V6Q4 4 6 4Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const rotate90DegreesCcw = g.Glyph([
    g.GlyphPath(
      'M4 9A9 9 0 0 1 21 12M3 4L4 9L9 8M11 10L17 16L12 21L6 15Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const callMissed = g.Glyph([
    g.GlyphPath('M4 5L12 14L21 5M4 12V5H11M4 19H20', role: g.GlyphRole.line),
  ]);
  static const accountBalance = g.Glyph([
    g.GlyphPath(
      'M3 9L12 3L21 9ZM6 12V17M12 12V17M18 12V17M3 20H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const payments = g.Glyph([
    g.GlyphPath(
      'M3 6H21V18H3ZM9 12A3 3 0 1 0 15 12A3 3 0 1 0 9 12M6 11V13M18 11V13',
      role: g.GlyphRole.line,
    ),
  ]);
  static const calendarMonth = g.Glyph([
    g.GlyphPath(
      'M4 5H20V20H4ZM4 10H20M8 3V7M16 3V7M8 14H9M14 14H15M8 17H9M14 17H15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const eventAvailable = g.Glyph([
    g.GlyphPath(
      'M4 5H20V20H4ZM4 10H20M8 3V7M16 3V7M8 15L11 17L16 13',
      role: g.GlyphRole.line,
    ),
  ]);
  static const gavel = g.Glyph([
    g.GlyphPath(
      'M12 3L20 11L16 15L8 7ZM12 11L4 19M11 20H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const autoAwesome = g.Glyph([
    g.GlyphPath(
      'M11 3L13 10L20 12L13 14L11 21L9 14L2 12L9 10ZM18 3V7M16 5H20M18 17V21M16 19H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const autoFixHigh = g.Glyph([
    g.GlyphPath(
      'M4 17L15 6L18 9L7 20ZM11 10L14 13M6 3V9M3 6H9M19 13V19M16 16H22',
      role: g.GlyphRole.line,
    ),
  ]);
  static const bolt = g.Glyph([
    g.GlyphPath('M14 3L5 13H11L9 21L19 10H13Z', role: g.GlyphRole.line),
  ]);
  static const animation = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 1 3 12M10 7A7 7 0 0 1 17 14M6 17A4 4 0 1 0 14 17A4 4 0 1 0 6 17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const brightness6 = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 1 12 21A9 9 0 1 1 12 3ZM12 3V21M16 7V17M19 10V14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const brightnessAuto = g.Glyph([
    g.GlyphPath(
      'M4 19L10 5H14L20 19M7 13H17M19 3V7M17 5H21',
      role: g.GlyphRole.line,
    ),
  ]);
  static const lightMode = g.Glyph([
    g.GlyphPath(
      'M12 3V5M12 19V21M3 12H5M19 12H21M5 5L7 7M17 17L19 19M5 19L7 17M17 7L19 5M7 12A5 5 0 1 0 17 12A5 5 0 1 0 7 12',
      role: g.GlyphRole.line,
    ),
  ]);
  static const darkMode = g.Glyph([
    g.GlyphPath(
      'M19 16A9 9 0 0 1 9 3A9 9 0 1 0 19 16ZM17 3V9M14 6H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const contrast = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 1 12 21A9 9 0 1 1 12 3ZM12 3V21M12 8H20M12 12H21M12 16H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const palette = g.Glyph([
    g.GlyphPath(
      'M4 8C8 0 20 2 21 10Q21 15 15 14Q12 14 14 18Q16 22 9 20Q1 17 4 8ZM7 11H8M10 7H11M15 8H16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const colorLens = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM8 9H9M14 7H15M16 12H17M8 15H9',
      role: g.GlyphRole.line,
    ),
  ]);
  static const formatBold = g.Glyph([
    g.GlyphPath(
      'M7 4H12Q18 4 17 8Q17 12 12 12H7M7 12H13Q19 12 18 16Q18 20 13 20H7ZM7 4V12M9 4V20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const formatSize = g.Glyph([
    g.GlyphPath(
      'M3 7V4H15V7M9 4V20M6 20H12M15 12H21M18 12V20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const touchApp = g.Glyph([
    g.GlyphPath(
      'M9 12V6Q9 3 12 4Q13 5 13 7V10L18 12Q20 13 19 16L17 21H10L4 14Q4 11 7 12L9 14ZM5 8Q4 4 8 2',
      role: g.GlyphRole.line,
    ),
  ]);
  static const adsClick = g.Glyph([
    g.GlyphPath(
      'M4 12A8 8 0 0 1 18 7M4 15Q5 18 9 20M8 12A4 4 0 0 1 14 8M12 12L21 15L17 17L15 21Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const gesture = g.Glyph([
    g.GlyphPath(
      'M3 12Q2 7 7 8T10 15Q7 23 5 19Q3 16 10 13Q18 10 16 5Q15 2 13 6Q11 16 21 18',
      role: g.GlyphRole.line,
    ),
  ]);
  static const vibration = g.Glyph([
    g.GlyphPath(
      'M8 4H16V20H8ZM5 8V16M19 8V16M2 10V14M22 10V14',
      role: g.GlyphRole.line,
    ),
  ]);
  static const wallpaper = g.Glyph([
    g.GlyphPath(
      'M4 3H20V21H4ZM4 17L9 12L13 16L16 13L20 17M13 8A2 2 0 1 0 17 8A2 2 0 1 0 13 8',
      role: g.GlyphRole.line,
    ),
  ]);
  static const blurCircular = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 1 12 21A9 9 0 1 1 12 3ZM8 10H9M13 8H14M12 12H13M8 15H9M14 16H15',
      role: g.GlyphRole.line,
    ),
  ]);
  static const blurOn = g.Glyph([
    g.GlyphPath(
      'M6 6H7M11 6H12M16 6H17M3 12H4M8 12H9M13 12H14M18 12H19M6 18H7M11 18H12M16 18H17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const grain = g.Glyph([
    g.GlyphPath(
      'M4 6H5M10 4H11M17 7H18M5 14H6M13 13H14M8 20H9M18 18H19',
      role: g.GlyphRole.line,
    ),
  ]);
  static const texture = g.Glyph([
    g.GlyphPath(
      'M4 9L9 4M4 15L15 4M4 21L21 4M10 21L21 10M16 21L21 16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const donutLarge = g.Glyph([
    g.GlyphPath(
      'M9 4A9 9 0 1 0 20 15H15A4 4 0 1 1 9 9ZM13 3V11H21Q20 4 13 3Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const explore = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM16 8L14 14L8 16L10 10Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const place = g.Glyph([
    g.GlyphPath(
      'M12 21Q4 14 5 9A7 7 0 0 1 19 9Q19 14 12 21ZM10 10A2 2 0 1 0 14 10A2 2 0 1 0 10 10',
      role: g.GlyphRole.line,
    ),
  ]);
  static const keyboard = g.Glyph([
    g.GlyphPath(
      'M3 5H21V19H3ZM6 9H7M11 9H12M16 9H17M6 12H7M11 12H12M16 12H17M8 16H16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const keyboardAlt = g.Glyph([
    g.GlyphPath(
      'M3 5H21V19H3ZM7 9H8M11 9H12M15 9H16M7 14H17',
      role: g.GlyphRole.line,
    ),
  ]);
  static const dialpad = g.Glyph([
    g.GlyphPath(
      'M6 5H7M11 5H12M16 5H17M6 10H7M11 10H12M16 10H17M6 15H7M11 15H12M16 15H17M11 20H12',
      role: g.GlyphRole.line,
    ),
  ]);
  static const keyboardCommandKey = g.Glyph([
    g.GlyphPath(
      'M8 8H5A2.5 2.5 0 1 1 8 5V19A2.5 2.5 0 1 1 5 16H19A2.5 2.5 0 1 1 16 19V5A2.5 2.5 0 1 1 19 8Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const keyboardReturn = g.Glyph([
    g.GlyphPath('M20 5V14H4M10 8L4 14L10 20', role: g.GlyphRole.line),
  ]);
  static const playArrow = g.Glyph([
    g.GlyphPath('M6 4L20 12L6 20Z', role: g.GlyphRole.line),
  ]);
  static const playCircle = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM10 8L16 12L10 16Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const pauseCircle = g.Glyph([
    g.GlyphPath(
      'M12 3A9 9 0 1 0 12 21A9 9 0 1 0 12 3ZM9 8V16M15 8V16',
      role: g.GlyphRole.line,
    ),
  ]);
  static const widgets = g.Glyph([
    g.GlyphPath(
      'M4 4H10V10H4ZM14 7L17 4L20 7L17 10ZM4 14H10V20H4ZM14 14H20V20H14Z',
      role: g.GlyphRole.line,
    ),
  ]);
  static const share = g.Glyph([
    g.GlyphPath(
      'M5 10A2 2 0 1 0 5 14A2 2 0 1 0 5 10M18 3A2 2 0 1 0 18 7A2 2 0 1 0 18 3M18 17A2 2 0 1 0 18 21A2 2 0 1 0 18 17M7 11L16 6M7 13L16 18',
      role: g.GlyphRole.line,
    ),
  ]);
  static const paste = g.Glyph([
    g.GlyphPath(
      'M8 5H5V21H19V5H16M9 3H15V7H9ZM9 11H15M9 15H13',
      role: g.GlyphRole.line,
    ),
  ]);
  static const memory = g.Glyph([
    g.GlyphPath('M5 17V7L12 14L19 7V17M9 21H15', role: g.GlyphRole.line),
  ]);
  static const fraction = g.Glyph([
    g.GlyphPath(
      'M6 19L18 5M5 8L8 5V11M16 14H20L16 20H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const nextSlot = g.Glyph([
    g.GlyphPath('M5 12H15M10 7L15 12L10 17M19 5V19', role: g.GlyphRole.line),
  ]);
  static const switchMode = g.Glyph([
    g.GlyphPath(
      'M4 6H19L16 3M20 18H5L8 21M4 12H7M11 12H13M17 12H20',
      role: g.GlyphRole.line,
    ),
  ]);
  static const catalogue = <String, DialSymbol>{
    'home': home,
    'showChart': showChart,
    'functions': functions,
    'accountTree': accountTree,
    'deviceHub': deviceHub,
    'graphicEq': graphicEq,
    'insights': insights,
    'barChart': barChart,
    'grid4x4': grid4x4,
    'build': build,
    'science': science,
    'history': history,
    'settings': settings,
    'gridView': gridView,
    'calculate': calculate,
    'add': add,
    'remove': remove,
    'fitScreen': fitScreen,
    'centerFocusStrong': centerFocusStrong,
    'fullscreen': fullscreen,
    'zoomInMap': zoomInMap,
    'arrowForward': arrowForward,
    'arrowBack': arrowBack,
    'arrowOutward': arrowOutward,
    'arrowUpward': arrowUpward,
    'arrowDownward': arrowDownward,
    'northEast': northEast,
    'northWest': northWest,
    'chevronLeft': chevronLeft,
    'chevronRight': chevronRight,
    'check': check,
    'checkCircle': checkCircle,
    'circle': circle,
    'close': close,
    'restartAlt': restartAlt,
    'sync': sync,
    'undo': undo,
    'redo': redo,
    'backspace': backspace,
    'deleteSweep': deleteSweep,
    'cleaningServices': cleaningServices,
    'copy': copy,
    'contentCopy': contentCopy,
    'copyAll': copyAll,
    'edit': edit,
    'draw': draw,
    'openInNew': openInNew,
    'search': search,
    'searchOff': searchOff,
    'filterAlt': filterAlt,
    'info': info,
    'error': error,
    'warningAmber': warningAmber,
    'verified': verified,
    'person': person,
    'historyToggleOff': historyToggleOff,
    'bookmarkAdd': bookmarkAdd,
    'star': star,
    'starBorder': starBorder,
    'speed': speed,
    'timeline': timeline,
    'trendingUp': trendingUp,
    'autoGraph': autoGraph,
    'addChart': addChart,
    'areaChart': areaChart,
    'scatterPlot': scatterPlot,
    'stackedBarChart': stackedBarChart,
    'multilineChart': multilineChart,
    'terrain': terrain,
    'waves': waves,
    'radar': radar,
    'mergeType': mergeType,
    'compareArrows': compareArrows,
    'swapHoriz': swapHoriz,
    'tune': tune,
    'equalizer': equalizer,
    'grid3x3': grid3x3,
    'gridOn': gridOn,
    'tableChart': tableChart,
    'tableView': tableView,
    'listAlt': listAlt,
    'dataArray': dataArray,
    'dataObject': dataObject,
    'code': code,
    'tag': tag,
    'numbers': numbers,
    'percent': percent,
    'layers': layers,
    'storage': storage,
    'straighten': straighten,
    'linearScale': linearScale,
    'lineWeight': lineWeight,
    'transform': transform,
    'unfoldMore': unfoldMore,
    'verticalAlignTop': verticalAlignTop,
    'verticalAlignBottom': verticalAlignBottom,
    'cropSquare': cropSquare,
    'rotate90DegreesCcw': rotate90DegreesCcw,
    'callMissed': callMissed,
    'accountBalance': accountBalance,
    'payments': payments,
    'calendarMonth': calendarMonth,
    'eventAvailable': eventAvailable,
    'gavel': gavel,
    'autoAwesome': autoAwesome,
    'autoFixHigh': autoFixHigh,
    'bolt': bolt,
    'animation': animation,
    'brightness6': brightness6,
    'brightnessAuto': brightnessAuto,
    'lightMode': lightMode,
    'darkMode': darkMode,
    'contrast': contrast,
    'palette': palette,
    'colorLens': colorLens,
    'formatBold': formatBold,
    'formatSize': formatSize,
    'touchApp': touchApp,
    'adsClick': adsClick,
    'gesture': gesture,
    'vibration': vibration,
    'wallpaper': wallpaper,
    'blurCircular': blurCircular,
    'blurOn': blurOn,
    'grain': grain,
    'texture': texture,
    'donutLarge': donutLarge,
    'explore': explore,
    'place': place,
    'keyboard': keyboard,
    'keyboardAlt': keyboardAlt,
    'dialpad': dialpad,
    'keyboardCommandKey': keyboardCommandKey,
    'keyboardReturn': keyboardReturn,
    'playArrow': playArrow,
    'playCircle': playCircle,
    'pauseCircle': pauseCircle,
    'widgets': widgets,
    'share': share,
    'paste': paste,
    'memory': memory,
    'fraction': fraction,
    'nextSlot': nextSlot,
    'switchMode': switchMode,
  };
}
