import 'package:chef_ai/application/daily_plan/daily_plan_bloc.dart';
import 'package:chef_ai/application/daily_plan/daily_plan_event.dart';
import 'package:chef_ai/application/recipes/recipe_bloc.dart';
import 'package:chef_ai/application/recipes/recipe_event.dart';
import 'package:chef_ai/application/settings/settings_bloc.dart';
import 'package:chef_ai/application/settings/settings_event.dart';
import 'package:chef_ai/core/di/injection.dart';
import 'package:chef_ai/core/router/app_router.dart';
import 'package:chef_ai/core/design_system/chef_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChefAiApp extends StatefulWidget {
  const ChefAiApp({super.key});

  @override
  State<ChefAiApp> createState() => _ChefAiAppState();
}

class _ChefAiAppState extends State<ChefAiApp> {
  @override
  void initState() {
    super.initState();
    getIt<DailyPlanBloc>().add(const DailyPlanStarted());
    getIt<RecipeBloc>().add(const RecipesLoadRequested());
    getIt<SettingsBloc>().add(const SettingsLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<DailyPlanBloc>()),
        BlocProvider.value(value: getIt<RecipeBloc>()),
        BlocProvider.value(value: getIt<SettingsBloc>()),
      ],
      child: MaterialApp.router(
        title: 'Chef AI',
        theme: ChefTheme.light,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
