import 'package:jaspr/dom.dart';

// Color Palette
class ThemeColors {
  static const Color primary = Color('#6C63FF');
  static const Color secondary = Color('#2A2D3E');
  static const Color background = Color('#F5F7FA');
  static const Color surface = Color('#FFFFFF');
  static const Color textMain = Color('#212529');
  static const Color textSub = Color('#6C757D');
  static const Color border = Color('#E9ECEF');
}

// Spacing & Layout
class LayoutValues {
  static const Unit maxWidth = Unit.pixels(1200);
  static const Unit padding = Unit.rem(2);
  static const Unit borderRadius = Unit.pixels(12);
}

// Text Styles
mixin TextStyles {
  static Styles get h1 => Styles(
    color: ThemeColors.textMain,
    fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
    fontSize: 3.5.rem,
    fontWeight: FontWeight.w800,
    lineHeight: 1.2.em,
  );

  static Styles get h2 => Styles(
    margin: Margin.only(bottom: 1.rem),
    color: ThemeColors.textMain,
    fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
    fontSize: 2.5.rem,
    fontWeight: FontWeight.w700,
  );

  static Styles get h3 => Styles(
    color: ThemeColors.textMain,
    fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
    fontSize: 1.75.rem,
    fontWeight: FontWeight.w600,
  );

  static Styles get body => Styles(
    color: ThemeColors.textSub,
    fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
    fontSize: 1.125.rem,
    lineHeight: 1.6.em,
  );

  static Styles get link => Styles(
    color: ThemeColors.primary,
    fontWeight: FontWeight.w500,
    textDecoration: TextDecoration.none,
  );
}

// Global Styles List
List<StyleRule> get globalStyles => [
  css('html, body').styles(
    padding: Padding.zero,
    margin: Margin.zero,
    color: ThemeColors.textMain,
    fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
    backgroundColor: ThemeColors.background,
    raw: {'scroll-behavior': 'smooth'},
  ),
  css('*').styles(
    boxSizing: BoxSizing.borderBox,
  ),
  css('a').styles(
    cursor: Cursor.pointer,
    textDecoration: TextDecoration.none,
    raw: {'color': 'inherit'},
  ),
  css('button').styles(
    cursor: Cursor.pointer,
  ),
];
