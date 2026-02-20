import 'package:charso_news/features/auth/presentation/pages/login_page.dart';
import 'package:charso_news/features/auth/presentation/pages/otp_page.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/otp',
      builder: (context, state) => const OtpPage(),
    ),
  ],
);
