import 'package:chef_ai/application/daily_plan/daily_plan_bloc.dart';
import 'package:chef_ai/application/recipes/recipe_bloc.dart';
import 'package:chef_ai/application/settings/settings_bloc.dart';
import 'package:chef_ai/core/network/api_client.dart';
import 'package:chef_ai/domain/repositories/daily_plan_repository.dart';
import 'package:chef_ai/domain/repositories/meal_plan_repository.dart';
import 'package:chef_ai/domain/repositories/recipe_repository.dart';
import 'package:chef_ai/domain/repositories/settings_repository.dart';
import 'package:chef_ai/infrastructure/daily_plan/daily_plan_repository_impl.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/daily_plans_local_data_source.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/hive/hive_initializer.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/meal_plan_storage_service.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/recipes_local_data_source.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/local/user_settings_local_data_source.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/remote/gemini_api_service.dart';
import 'package:chef_ai/infrastructure/meal_plan/data_sources/remote/gemini_api_service_impl.dart';
import 'package:chef_ai/infrastructure/meal_plan/repositories/meal_plan_repository_impl.dart';
import 'package:chef_ai/infrastructure/recipes/recipe_repository_impl.dart';
import 'package:chef_ai/infrastructure/settings/settings_repository_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  await HiveInitializer.init();

  getIt
    ..registerLazySingleton<DailyPlansLocalDataSource>(
      DailyPlansLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<UserSettingsLocalDataSource>(
      UserSettingsLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<RecipesLocalDataSource>(
      RecipesLocalDataSourceImpl.new,
    )
    ..registerLazySingleton(ApiClient.new)
    ..registerLazySingleton<GeminiApiService>(
      () => GeminiApiServiceImpl(apiClient: getIt()),
    )
    ..registerLazySingleton<MealPlanRepository>(
      () => MealPlanRepositoryImpl(geminiApiService: getIt()),
    )
    ..registerLazySingleton<MealPlanStorageService>(
      () => MealPlanStorageServiceImpl(
        dailyPlansLocalDataSource: getIt(),
        userSettingsLocalDataSource: getIt(),
      ),
    )
    ..registerLazySingleton<RecipeRepository>(
      () => RecipeRepositoryImpl(localDataSource: getIt()),
    )
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(localDataSource: getIt()),
    )
    ..registerLazySingleton<DailyPlanRepository>(
      () => DailyPlanRepositoryImpl(
        mealPlanRepository: getIt(),
        mealPlanStorageService: getIt(),
      ),
    )
    ..registerLazySingleton(
      () => RecipeBloc(recipeRepository: getIt()),
    )
    ..registerLazySingleton(
      () => DailyPlanBloc(dailyPlanRepository: getIt()),
    )
    ..registerLazySingleton(
      () => SettingsBloc(settingsRepository: getIt()),
    );
}
