import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';

class Contact extends StatelessComponent {
  const Contact({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'contact-page', [
      div(classes: 'contact-container', [
        h1([text("Get In Touch")]),
        p([text("Have a project in mind or just want to say hi? Feel free to reach out!")]),

        form(classes: 'contact-form', [
          div(classes: 'form-group', [
            label(htmlFor: 'name', [text('Name')]),
            input(id: 'name', attributes: {'type': 'text', 'placeholder': 'Your Name'}),
          ]),
          div(classes: 'form-group', [
            label(htmlFor: 'email', [text('Email')]),
            input(id: 'email', attributes: {'type': 'email', 'placeholder': 'your@email.com'}),
          ]),
          div(classes: 'form-group', [
            label(htmlFor: 'message', [text('Message')]),
            textarea(id: 'message', attributes: {'placeholder': 'Your Message', 'rows': '5'}, []),
          ]),
          button(classes: 'submit-btn', [text('Send Message')]),
        ]),

        div(classes: 'contact-info', [
          p([text('Or email me directly at: ')]),
          a(href: 'mailto:hello@example.com', [text('hello@example.com')]),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.contact-page').styles(
      display: Display.flex,
      padding: Padding.symmetric(vertical: 4.rem),
      justifyContent: JustifyContent.center,
    ),
    css('.contact-container').styles(
      width: 100.percent,
      maxWidth: 600.px,
      textAlign: TextAlign.center,
    ),
    css('h1').styles(
      margin: Margin.only(bottom: 0.5.rem),
      color: ThemeColors.textMain,
      fontSize: 3.rem,
      fontWeight: FontWeight.w800,
    ),
    css('p').styles(
      margin: Margin.only(bottom: 2.rem),
      color: ThemeColors.textSub,
      fontSize: 1.125.rem,
    ),
    css('.contact-form').styles(
      display: Display.flex,
      margin: Margin.only(bottom: 3.rem),
      flexDirection: FlexDirection.column,
      textAlign: TextAlign.left,
      raw: {'gap': '1.5rem'},
    ),
    css('.form-group').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      raw: {'gap': '0.5rem'},
    ),
    css('label').styles(
      color: ThemeColors.textMain,
      fontSize: 0.9.rem,
      fontWeight: FontWeight.w600,
    ),
    css('input, textarea').styles(
      padding: Padding.all(0.75.rem),
      border: Border.all(color: ThemeColors.border),
      radius: BorderRadius.all(Radius.circular(LayoutValues.borderRadius)),
      transition: Transition('border-color', duration: Duration(milliseconds: 200)),
      fontFamily: const FontFamily.list([FontFamily('Inter'), FontFamily('sans-serif')]),
      fontSize: 1.rem,
      raw: {'outline': 'none'},
    ),
    css('input:focus, textarea:focus').styles(
      border: Border.all(color: ThemeColors.primary),
    ),
    css('.submit-btn').styles(
      padding: Padding.symmetric(vertical: 1.rem),
      border: Border.none,
      radius: BorderRadius.all(Radius.circular(LayoutValues.borderRadius)),
      cursor: Cursor.pointer,
      transition: Transition('opacity', duration: Duration(milliseconds: 200)),
      color: Color('#FFFFFF'),
      fontSize: 1.rem,
      fontWeight: FontWeight.w600,
      backgroundColor: ThemeColors.primary,
    ),
    css('.submit-btn:hover').styles(
      opacity: 0.9,
    ),
    css('.contact-info a').styles(
      color: ThemeColors.primary,
      fontWeight: FontWeight.w600,
    ),
  ];
}
