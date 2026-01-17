import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'nav_bar.dart';
import 'footer.dart';
import '../styles.dart';

class Layout extends StatelessComponent {
  const Layout({super.key, required this.child});

  final Component child;

  @override
  Component build(BuildContext context) {
    return div(classes: 'layout', [
      const NavBar(),
      div(classes: 'content', [
        child,
      ]),
      const Footer(),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('.layout').styles(
      minHeight: 100.vh,
      display: Display.flex,
      flexDirection: FlexDirection.column,
      // linear-gradient(to bottom, #F5F7FA, #FFFFFF)
      raw: {'background-image': 'linear-gradient(to bottom, #F5F7FA, #FFFFFF)'},
    ),
    css('.content').styles(
      flex: Flex(grow: 1), // Takes up remaining space pushing footer down
      width: 100.percent,
      maxWidth: LayoutValues.maxWidth,
      margin: Margin.symmetric(horizontal: 0.px), // Center horizontally
      raw: {'margin-left': 'auto', 'margin-right': 'auto'}, // Center with auto margins,
      padding: Padding.symmetric(horizontal: LayoutValues.padding),
      display: Display.flex,
      flexDirection: FlexDirection.column,
    ),
  ];
}
