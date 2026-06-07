import 'package:go_router/go_router.dart';

import '../../features/admin/admin_case_detail_screen.dart';
import '../../features/admin/admin_screen.dart';
import '../../features/cases/cases_screen.dart';
import '../../features/game/game_screen.dart';
import '../../features/game/result_screen.dart';
import '../../features/home/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/cases',
      builder: (context, state) => const CasesScreen(),
    ),
    GoRoute(
      path: '/game/:caseId',
      builder: (context, state) => GameScreen(
        caseId: state.pathParameters['caseId']!,
      ),
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) => ResultScreen(
        args: state.extra! as ResultScreenArgs,
      ),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminScreen(),
      routes: [
        GoRoute(
          path: ':caseId',
          builder: (context, state) => AdminCaseDetailScreen(
            caseId: state.pathParameters['caseId']!,
          ),
        ),
      ],
    ),
  ],
);
