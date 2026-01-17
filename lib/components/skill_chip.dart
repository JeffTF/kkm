import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';

class SkillChip extends StatelessComponent {
  const SkillChip({super.key, required this.label, this.iconUrl});

  final String label;
  final String? iconUrl;

  @override
  Component build(BuildContext context) {
    return div(classes: 'skill-chip', [
      if (iconUrl != null) img(src: iconUrl!, width: 20, height: 20),
      text(label),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.skill-chip').styles(
      display: Display.inlineFlex,
      alignItems: AlignItems.center,
      raw: {'gap': '0.5rem'},
      padding: Padding.symmetric(vertical: 0.5.rem, horizontal: 1.rem),
      backgroundColor: ThemeColors.surface,
      border: Border.all(color: ThemeColors.border),
      radius: BorderRadius.all(Radius.circular(50.px)),
      fontSize: 0.9.rem,
      fontWeight: FontWeight.w500,
      color: ThemeColors.textMain,
      transition: Transition('transform', duration: Duration(milliseconds: 200)),
    ),
    css('.skill-chip:hover').styles(
      transform: Transform.scale(1.05),
      border: Border.all(color: ThemeColors.primary),
      color: ThemeColors.primary,
    ),
  ];
}
