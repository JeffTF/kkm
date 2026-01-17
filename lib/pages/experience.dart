import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import '../styles.dart';
import '../components/timeline_item.dart';

class Experience extends StatelessComponent {
  const Experience({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'experience-page', [
      h1(classes: 'page-title', [.text('Work Experience')]),

      div(classes: 'timeline-container', [
        const TimelineItem(
          role: 'Senior Mobile Developer',
          company: 'Tech Solutions Inc.',
          duration: '2023 - Present',
          description:
              'Leading a team of 5 developers in building cross-platform mobile apps. Improved app performance by 40% and implemented CI/CD pipelines.',
        ),
        const TimelineItem(
          role: 'Flutter Developer',
          company: 'Creative Agency',
          duration: '2021 - 2023',
          description:
              'Developed and maintained multiple client applications. Integrated complex REST APIs and real-time features using WebSocket.',
        ),
        const TimelineItem(
          role: 'Junior Software Engineer',
          company: 'Startup Hub',
          duration: '2019 - 2021',
          description:
              'Collaborated with the design team to implement responsive UI/UX. Worked on backend services using Node.js and Dart.',
          isLast: true,
        ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    ...TimelineItem.styles,
    css('.experience-page').styles(
      display: Display.flex,
      padding: Padding.symmetric(vertical: 4.rem),
      flexDirection: FlexDirection.column,
      alignItems: AlignItems.center,
    ),
    css('.page-title').styles(
      margin: Margin.only(bottom: 3.rem),
      color: ThemeColors.textMain,
      textAlign: TextAlign.center,
      fontSize: 3.rem,
      fontWeight: FontWeight.w800,
    ),
    css('.timeline-container').styles(
      width: 100.percent,
      maxWidth: 800.px,
      padding: Padding.symmetric(horizontal: 1.rem),
    ),
  ];
}
