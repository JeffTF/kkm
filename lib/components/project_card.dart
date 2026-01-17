import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';

class ProjectCard extends StatelessComponent {
  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.tags,
    this.link,
  });

  final String title;
  final String description;
  final List<String> tags;
  final String? link;

  @override
  Component build(BuildContext context) {
    return div(classes: 'project-card', [
      div(classes: 'card-content', [
        h3(classes: 'project-title', [text(title)]),
        p(classes: 'project-desc', [text(description)]),
        div(classes: 'tags-container', [
          for (var tag in tags) span(classes: 'tag', [text(tag)]),
        ]),
        if (link != null) a(href: link!, classes: 'project-link', target: Target.blank, [text('View Code →')]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.project-card').styles(
      backgroundColor: ThemeColors.surface,
      radius: BorderRadius.all(Radius.circular(LayoutValues.borderRadius)),
      border: Border.all(color: ThemeColors.border),
      padding: Padding.all(1.5.rem),
      display: Display.flex,
      flexDirection: FlexDirection.column,
      transition: Transition('transform', duration: Duration(milliseconds: 300)),
      raw: {'box-shadow': '0 4px 10px rgba(0,0,0,0.1)'},
    ),
    css('.project-card:hover').styles(
      transform: Transform.translate(y: (-5).px),
      border: Border.all(color: ThemeColors.primary),
    ),
    css('.project-title').styles(
      fontSize: 1.25.rem,
      fontWeight: FontWeight.w700,
      margin: Margin.only(bottom: 0.5.rem),
      color: ThemeColors.textMain,
    ),
    css('.project-desc').styles(
      fontSize: 1.rem,
      color: ThemeColors.textSub,
      margin: Margin.only(bottom: 1.5.rem),
      lineHeight: 1.5.em,
      flex: Flex(grow: 1),
    ),
    css('.tags-container').styles(
      display: Display.flex,
      flexWrap: FlexWrap.wrap,
      raw: {'gap': '0.5rem'},
      margin: Margin.only(bottom: 1.5.rem),
    ),
    css('.tag').styles(
      fontSize: 0.75.rem,
      backgroundColor: ThemeColors.background,
      color: ThemeColors.textSub,
      padding: Padding.symmetric(vertical: 0.25.rem, horizontal: 0.5.rem),
      radius: BorderRadius.all(Radius.circular(4.px)),
      fontWeight: FontWeight.w600,
    ),
    css('.project-link').styles(
      fontSize: 0.9.rem,
      fontWeight: FontWeight.w600,
      color: ThemeColors.primary,
    ),
    css('.project-link:hover').styles(
      raw: {'text-decoration': 'underline'},
    ),
  ];
}
