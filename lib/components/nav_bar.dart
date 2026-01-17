import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';
import '../styles.dart';

@client
class NavBar extends StatefulComponent {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();

  @css
  static List<StyleRule> get styles => [
    css('.navbar').styles(
      raw: {
        'width': '100%',
        'height': '80px',
        'background-color': '#FFFFFF',
        'border-bottom': '1px solid #E9ECEF',
        'display': 'flex',
        'justify-content': 'center',
        'position': 'sticky',
        'top': '0',
        'z-index': '1000',
      },
    ),
    css('.navbar-content').styles(
      width: 100.percent,
      maxWidth: LayoutValues.maxWidth,
      padding: Padding.symmetric(horizontal: LayoutValues.padding),
      display: Display.flex,
      alignItems: AlignItems.center,
      justifyContent: JustifyContent.spaceBetween,
    ),
    css('.logo').styles(
      fontSize: 1.5.rem,
      fontWeight: FontWeight.w800,
      color: ThemeColors.primary,
      textDecoration: TextDecoration.none,
    ),
    css('.desktop-menu').styles(
      display: Display.flex,
      alignItems: AlignItems.center,
      raw: {'gap': '2rem'},
    ),
    css('.nav-link').styles(
      fontSize: 1.rem,
      fontWeight: FontWeight.w500,
      color: ThemeColors.textMain,
      transition: Transition('color', duration: Duration(milliseconds: 300)),
    ),
    css('.nav-link:hover').styles(
      color: ThemeColors.primary,
    ),
    css('.contact-btn').styles(
      backgroundColor: ThemeColors.primary,
      color: Color('#FFFFFF'),
      border: Border.none,
      padding: Padding.symmetric(vertical: 0.6.rem, horizontal: 1.25.rem),
      radius: BorderRadius.all(Radius.circular(LayoutValues.borderRadius)),
      fontWeight: FontWeight.w600,
      transition: Transition('transform', duration: Duration(milliseconds: 200)),
    ),
    css('.contact-btn:hover').styles(
      transform: Transform.scale(1.05),
    ),
    css('.spacer').styles(width: 1.rem),
    css('.mobile-menu-btn').styles(
      display: Display.none,
      fontSize: 1.5.rem,
      cursor: Cursor.pointer,
      backgroundColor: Colors.transparent,
      border: Border.none,
      color: ThemeColors.textMain,
    ),
    css('.mobile-menu').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      raw: {
        'position': 'absolute',
        'top': '80px',
        'left': '0',
        'right': '0',
        'box-shadow': '0 5px 10px rgba(0,0,0,0.1)',
        'gap': '1rem',
      },
      backgroundColor: ThemeColors.surface,
      border: Border.only(bottom: BorderSide(color: ThemeColors.border)),
      padding: Padding.all(1.rem),
    ),
    css('@media (max-width: 768px)', [
      css('.desktop-menu').styles(display: Display.none),
      css('.mobile-menu-btn').styles(display: Display.block),
    ]),
  ];
}

class _NavBarState extends State<NavBar> {
  bool isOpen = false;

  void toggle() {
    setState(() => isOpen = !isOpen);
  }

  @override
  Component build(BuildContext context) {
    return header(classes: 'navbar', [
      div(classes: 'navbar-content', [
        // Logo
        Link(to: '/', classes: 'logo', child: text('Portfolio.')),

        // Desktop Menu
        nav(classes: 'desktop-menu', [
          Link(to: '/', classes: 'nav-link', child: text('Home')),
          Link(to: '/about', classes: 'nav-link', child: text('About')),
          Link(to: '/projects', classes: 'nav-link', child: text('Projects')),
          Link(to: '/experience', classes: 'nav-link', child: text('Experience')),
          div(classes: 'spacer', []),
          Link(
            to: '/contact',
            child: button(classes: 'contact-btn', [text('Contact')]),
          ),
        ]),

        // Mobile Menu Button
        button(classes: 'mobile-menu-btn', onClick: toggle, [
          text(isOpen ? '✕' : '☰'),
        ]),
      ]),

      // Mobile Menu Dropdown
      if (isOpen)
        div(classes: 'mobile-menu', [
          a(
            href: '/',
            classes: 'nav-link',
            events: {
              'click': (dynamic e) {
                e.preventDefault();
                Router.of(context).push('/');
                toggle();
              },
            },
            [text('Home')],
          ),
          a(
            href: '/about',
            classes: 'nav-link',
            events: {
              'click': (dynamic e) {
                e.preventDefault();
                Router.of(context).push('/about');
                toggle();
              },
            },
            [text('About')],
          ),
          a(
            href: '/projects',
            classes: 'nav-link',
            events: {
              'click': (dynamic e) {
                e.preventDefault();
                Router.of(context).push('/projects');
                toggle();
              },
            },
            [text('Projects')],
          ),
          a(
            href: '/experience',
            classes: 'nav-link',
            events: {
              'click': (dynamic e) {
                e.preventDefault();
                Router.of(context).push('/experience');
                toggle();
              },
            },
            [text('Experience')],
          ),
          a(
            href: '/contact',
            events: {
              'click': (dynamic e) {
                e.preventDefault();
                Router.of(context).push('/contact');
                toggle();
              },
            },
            [
              button(classes: 'contact-btn', [text('Contact')]),
            ],
          ),
        ]),
    ]);
  }
}
