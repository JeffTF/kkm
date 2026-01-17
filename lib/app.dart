import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/layout.dart';
import 'components/nav_bar.dart';
import 'components/footer.dart';
import 'pages/about.dart';
import 'pages/contact.dart';
import 'pages/experience.dart';
import 'pages/home.dart';
import 'pages/projects.dart';
import 'styles.dart';

// The main component of your application.
//
// By using multi-page routing, this component will only be built on the server during pre-rendering and
// **not** executed on the client. Instead only the nested [Home] and [About] components will be mounted on the client.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Layout(
      child: Router(
        routes: [
          Route(path: '/', title: 'Home', builder: (context, state) => const Home()),
          Route(path: '/about', title: 'About', builder: (context, state) => const About()),
          Route(path: '/projects', title: 'Projects', builder: (context, state) => const Projects()),
          // Using lazy loading for some routes if preferred, but for now strict imports are fine
          // Route.lazy(path: '/experience', title: 'Experience', builder: (context, state) => Experience()),
          // Note: Jaspr doesn't have built-in lazy route loading in the same way as Flutter yet in all docs,
          // sticking to simple Route for now.
          Route(
            path: '/experience',
            title: 'Experience',
            builder: (context, state) => const Experience(),
          ), // mapped manually below
          Route(path: '/contact', title: 'Contact', builder: (context, state) => const Contact()),
        ],
      ),
    );
  }

  @css
  static List<StyleRule> get styles => [
    ...globalStyles,
    ...NavBar.styles,
    ...Footer.styles,
    ...Layout.styles,
  ];
}
