import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';
import '../components/project_card.dart';

class Projects extends StatelessComponent {
  const Projects({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'projects-page', [
      h1(classes: 'page-title', [.text('Featured Projects')]),
      p(classes: 'page-subtitle', [.text("Here are some of the projects I've worked on.")]),

      div(classes: 'projects-grid', [
        const ProjectCard(
          title: 'E-Commerce App',
          description:
              'A fully functional shopping app built with Flutter and Firebase. Features include user authentication, product catalog, cart management, and payment gateway integration.',
          tags: ['Flutter', 'Firebase', 'Stripe', 'Provider'],
          link: 'https://github.com/example/ecommerce',
        ),
        const ProjectCard(
          title: 'Task Management Tool',
          description:
              'A productivity tool for managing daily tasks and team collaboration. Built with pure Dart on the backend and Flutter on the frontend.',
          tags: ['Dart', 'Shelf', 'WebSockets', 'SQLite'],
          link: 'https://github.com/example/taskmaster',
        ),
        const ProjectCard(
          title: 'Portfolio Website',
          description:
              'The website you are looking at right now! Built with Jaspr to demonstrate the power of Dart on the web.',
          tags: ['Jaspr', 'Dart', 'HTML/CSS', 'Responsive'],
          link: 'https://github.com/example/portfolio',
        ),
        const ProjectCard(
          title: 'Weather Dashboard',
          description:
              'Real-time weather application using OpenWeatherMap API with beautiful visualizations and location tracking.',
          tags: ['Flutter Web', 'REST API', 'Charts', 'Geolocation'],
          link: 'https://github.com/example/weather',
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    ...ProjectCard.styles,
    css('.projects-page').styles(
      padding: Padding.symmetric(vertical: 4.rem),
      textAlign: TextAlign.center,
    ),
    css('.page-title').styles(
      margin: Margin.only(bottom: 1.rem),
      color: ThemeColors.textMain,
      fontSize: 3.rem,
      fontWeight: FontWeight.w800,
    ),
    css('.page-subtitle').styles(
      maxWidth: 600.px,
      margin: Margin.only(bottom: 3.rem),
      color: ThemeColors.textSub,
      fontSize: 1.125.rem,
      raw: {'margin-left': 'auto', 'margin-right': 'auto'},
    ),
    css('.projects-grid').styles(
      display: Display.grid,
      textAlign: TextAlign.left,
      raw: {'grid-template-columns': 'repeat(auto-fit, minmax(300px, 1fr))', 'gap': '2rem'},
    ),
  ];
}
