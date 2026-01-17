import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import '../styles.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'hero', [
      div(classes: 'hero-content', [
        h1([.text("Hello, I'm a Mobile Developer")]),
        p(classes: 'tagline', [.text("Building beautiful, performant mobile and web applications with Flutter.")]),
        div(classes: 'cta-group', [
          Link(
            to: '/projects',
            child: button(classes: 'btn primary', [.text('View Projects')]),
          ),
          Link(
            to: '/contact',
            child: button(classes: 'btn secondary', [.text('Contact Me')]),
          ),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.hero').styles(
      display: Display.flex,
      minHeight: 80.vh,
      justifyContent: JustifyContent.center,
      alignItems: AlignItems.center,
      textAlign: TextAlign.center,
    ),
    css('.hero-content').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.center,
      raw: {'gap': '1.5rem'},
    ),
    css('h1').styles(
      margin: Margin.zero,
      color: ThemeColors.textMain,
      fontSize: 3.5.rem,
      fontWeight: FontWeight.w800,
    ),
    css('.tagline').styles(
      maxWidth: 600.px,
      color: ThemeColors.textSub,
      fontSize: 1.25.rem,
      lineHeight: 1.6.em,
    ),
    css('.cta-group').styles(
      display: Display.flex,
      margin: Margin.only(top: 2.rem),
      raw: {'gap': '1.rem'},
    ),
    css('.btn').styles(
      padding: Padding.symmetric(vertical: 0.8.rem, horizontal: 2.rem),
      border: Border.none,
      radius: BorderRadius.all(Radius.circular(LayoutValues.borderRadius)),
      cursor: Cursor.pointer,
      transition: Transition('transform', duration: Duration(milliseconds: 200)),
      fontSize: 1.rem,
      fontWeight: FontWeight.w600,
    ),
    css('.btn:hover').styles(
      transform: Transform.scale(1.05),
    ),
    css('.btn.primary').styles(
      color: Color('#FFFFFF'),
      backgroundColor: ThemeColors.primary,
    ),
    css('.btn.secondary').styles(
      border: Border.all(
        color: ThemeColors.border,
        width: 2.px,
      ),
      color: ThemeColors.textMain,
      backgroundColor: Colors.transparent,
    ),
    css('.btn.secondary:hover').styles(
      backgroundColor: ThemeColors.border,
    ),
  ];
}
