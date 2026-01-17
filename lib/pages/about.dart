import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';
import '../components/skill_chip.dart';

class About extends StatelessComponent {
  const About({super.key});

  @override
  Component build(BuildContext context) {
    final skills = ['Flutter', 'Dart', 'Firebase', 'Jaspr', 'HTML/CSS', 'Git', 'CI/CD', 'UI/UX Design', 'Rest API'];

    return div(classes: 'about-page', [
      section(classes: 'bio-section', [
        h1([text('About Me')]),
        p([
          text(
            "I'm a passionate software developer specializing in cross-platform mobile application development with Flutter. I love creating elegant, efficient, and user-friendly solutions that solve real-world problems. With a strong foundation in Dart and component-based architectures, I strive to write clean, maintainable code.",
          ),
        ]),
      ]),

      div(classes: 'divider', []),

      section(classes: 'skills-section', [
        h2([text('My Toolbox')]),
        div(classes: 'skills-grid', [
          for (var skill in skills) SkillChip(label: skill),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    ...SkillChip.styles,
    css('.about-page').styles(
      padding: Padding.symmetric(vertical: 4.rem),
      maxWidth: 800.px,
      margin: Margin.symmetric(horizontal: Unit.auto),
    ),
    css('.bio-section').styles(
      textAlign: TextAlign.center,
      margin: Margin.only(bottom: 3.rem),
    ),
    css('h1').styles(
      fontSize: 3.rem,
      fontWeight: FontWeight.w800,
      color: ThemeColors.textMain,
      margin: Margin.only(bottom: 1.5.rem),
    ),
    css('p').styles(
      fontSize: 1.125.rem,
      lineHeight: 1.8.em,
      color: ThemeColors.textSub,
    ),
    css('.divider').styles(
      height: 1.px,
      width: 100.px,
      backgroundColor: ThemeColors.border,
      raw: {'margin': '3rem auto'},
    ),
    css('.skills-section').styles(
      textAlign: TextAlign.center,
    ),
    css('h2').styles(
      fontSize: 2.rem,
      fontWeight: FontWeight.w700,
      margin: Margin.only(bottom: 2.rem),
    ),
    css('.skills-grid').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      justifyContent: JustifyContent.center,
      raw: {'gap': '1rem'},
    ),
  ];
}
