// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:jaspr_portfolio/components/footer.dart' as _footer;
import 'package:jaspr_portfolio/components/layout.dart' as _layout;
import 'package:jaspr_portfolio/components/nav_bar.dart' as _nav_bar;
import 'package:jaspr_portfolio/components/project_card.dart' as _project_card;
import 'package:jaspr_portfolio/components/skill_chip.dart' as _skill_chip;
import 'package:jaspr_portfolio/components/timeline_item.dart'
    as _timeline_item;
import 'package:jaspr_portfolio/pages/about.dart' as _about;
import 'package:jaspr_portfolio/pages/contact.dart' as _contact;
import 'package:jaspr_portfolio/pages/experience.dart' as _experience;
import 'package:jaspr_portfolio/pages/home.dart' as _home;
import 'package:jaspr_portfolio/pages/projects.dart' as _projects;
import 'package:jaspr_portfolio/app.dart' as _app;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {_nav_bar.NavBar: ClientTarget<_nav_bar.NavBar>('nav_bar')},
  styles: () => [
    ..._footer.Footer.styles,
    ..._layout.Layout.styles,
    ..._nav_bar.NavBar.styles,
    ..._project_card.ProjectCard.styles,
    ..._skill_chip.SkillChip.styles,
    ..._timeline_item.TimelineItem.styles,
    ..._about.About.styles,
    ..._contact.Contact.styles,
    ..._experience.Experience.styles,
    ..._home.Home.styles,
    ..._projects.Projects.styles,
    ..._app.App.styles,
  ],
);
