import 'package:chef_ai/presentation/core/meal_details_page.dart';
import 'package:chef_ai/presentation/meal_plan/daily_meal_plan_page.dart';
import 'package:chef_ai/presentation/meal_plan/loading_page.dart';
import 'package:chef_ai/presentation/meal_plan/meal_plan_extensions.dart';
import 'package:chef_ai/presentation/meal_plan/planner_page.dart';
import 'package:chef_ai/presentation/recipes/recipes_page.dart';
import 'package:chef_ai/presentation/shell/main_shell.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/planner',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(
          path: '/planner',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PlannerPage(),
          ),
        ),
        GoRoute(
          path: '/loading',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: LoadingPage(),
          ),
        ),
        GoRoute(
          path: '/daily-plan',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: DailyMealPlanPage(),
          ),
        ),
        GoRoute(
          path: '/recipes',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: RecipesPage(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/meal-details',
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => MealDetailsPage(entry: state.extra as MealEntry?),
    ),
  ],
);
