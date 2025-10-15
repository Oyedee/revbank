
import 'package:go_router/go_router.dart';
import 'package:revbank2/src/features/auth/signup_screen.dart';
import 'package:revbank2/src/features/home/home_screen.dart';
import 'package:revbank2/src/features/transactions/transaction_history_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/transactions',
      builder: (context, state) => const TransactionHistoryScreen(),
    ),
  ],
);
