import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/signup_page.dart';
import 'pages/splash_page.dart';
import 'theme/app_theme.dart';

class GatherlyApp extends StatelessWidget {
  const GatherlyApp({super.key, this.initialRoute = '/'});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gatherly',
      theme: AppTheme.light,
      initialRoute: initialRoute,
      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/search': (context) => const DashboardPage(initialTabIndex: 1),
        '/booking': (context) => const DashboardPage(initialTabIndex: 2),
        '/profile': (context) => const DashboardPage(initialTabIndex: 3),
      },
    );
  }
}
