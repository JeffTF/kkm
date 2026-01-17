import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'footer', [
      div(classes: 'footer-content', [
        div([
          text('© ${DateTime.now().year} Portfolio. Built with '),
          a(href: 'https://docs.jaspr.site', target: Target.blank, [text('Jaspr')]),
          text(' & '),
          a(href: 'https://dart.dev', target: Target.blank, [text('Dart')]),
          text('.'),
        ]),
        div(classes: 'social-links', [
          a(href: '#', [text('GitHub')]),
          a(href: '#', [text('Twitter')]),
          a(href: '#', [text('LinkedIn')]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.footer').styles(
      width: 100.percent,
      padding: Padding.symmetric(vertical: 2.rem),
      backgroundColor: ThemeColors.surface,
      border: Border.only(top: BorderSide(color: ThemeColors.border)),
      margin: Margin.only(top: 4.rem),
      display: Display.flex,
      justifyContent: JustifyContent.center,
    ),
    css('.footer-content').styles(
      width: 100.percent,
      maxWidth: LayoutValues.maxWidth,
      padding: Padding.symmetric(horizontal: LayoutValues.padding),
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      alignItems: AlignItems.center,
      color: ThemeColors.textSub,
      fontSize: 0.9.rem,
    ),
    css('.footer-content a').styles(
      color: ThemeColors.textMain,
      fontWeight: FontWeight.w600,
    ),
    css('.footer-content a:hover').styles(
      color: ThemeColors.primary,
    ),
    css('.social-links').styles(
      display: Display.flex,
      raw: {'gap': '1.5rem'},
    ),
    css('@media (max-width: 768px)', [
      css('.footer-content').styles(
        flexDirection: FlexDirection.column,
        raw: {'gap': '1rem'},
        textAlign: TextAlign.center,
      ),
    ]),
  ];
}
