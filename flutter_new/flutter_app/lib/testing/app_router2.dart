import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/pages2/about_page2.dart';
import 'package:flutter_application_1/pages2/home_page2.dart';
final GoRouter app_router2 =GoRouter(
  routes: [
    GoRoute(path: '/',
    builder: (context, state) => const HomePage2(),
    ),
    GoRoute(path: '/about',
    builder: (context, state) => const AboutPage2(),
    ),

  ]
);