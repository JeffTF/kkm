import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';

class TimelineItem extends StatelessComponent {
  const TimelineItem({
    super.key,
    required this.role,
    required this.company,
    required this.duration,
    required this.description,
    this.isLast = false,
  });

  final String role;
  final String company;
  final String duration;
  final String description;
  final bool isLast;

  @override
  Component build(BuildContext context) {
    return div(classes: 'timeline-item', [
      div(classes: 'timeline-marker', [
        div(classes: 'dot', []),
        if (!isLast) div(classes: 'line', []),
      ]),
      div(classes: 'timeline-content', [
        h3(classes: 'role', [text(role)]),
        div(classes: 'meta', [
          span(classes: 'company', [text(company)]),
          span(classes: 'duration', [text(duration)]),
        ]),
        p(classes: 'description', [text(description)]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.timeline-item').styles(
      display: Display.flex,
      raw: {'gap': '1.5rem'},
      width: 100.percent,
      maxWidth: 800.px,
      textAlign: TextAlign.left,
    ),
    css('.timeline-marker').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.center,
      minWidth: 2.rem,
    ),
    css('.dot').styles(
      width: 12.px,
      height: 12.px,
      radius: BorderRadius.all(Radius.circular(50.percent)),
      backgroundColor: ThemeColors.primary,
      margin: Margin.only(top: 0.5.rem),
    ),
    css('.line').styles(
      flex: Flex(grow: 1),
      width: 2.px,
      backgroundColor: ThemeColors.border,
      margin: Margin.symmetric(vertical: 0.5.rem),
    ),
    css('.timeline-content').styles(
      flex: Flex(grow: 1),
      padding: Padding.only(bottom: 2.5.rem),
    ),
    css('.role').styles(
      fontSize: 1.25.rem,
      fontWeight: FontWeight.w700,
      color: ThemeColors.textMain,
      margin: Margin.zero,
    ),
    css('.meta').styles(
      display: Display.flex,
      justifyContent: JustifyContent.spaceBetween,
      margin: Margin.only(bottom: 0.75.rem),
      fontSize: 0.9.rem,
      color: ThemeColors.textSub,
      fontWeight: FontWeight.w500,
    ),
    css('.company').styles(
      color: ThemeColors.primary,
    ),
    css('.description').styles(
      color: ThemeColors.textSub,
      lineHeight: 1.6.em,
      margin: Margin.zero,
    ),
  ];
}
