import 'package:appmetrica_plugin/appmetrica_plugin.dart';

import 'data/data_sources/data_sources.dart';
import 'data/repositories/repositories.dart';
import 'domain/repositories/repositories.dart';
import 'domain/services/services.dart';
import 'domain/use_cases/use_cases.dart';
import 'presentation/controllers/controllers.dart';
import 'presentation/widgets/app.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:query/query.dart';

final DataManager _dataManager = .new();

final StatisticsUseCase statisticsUseCase = .new(dataManager: _dataManager);

const _supabaseAnonKey =
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlIiwiaWF0IjoxNzc0NDU1MjMyLCJleHAiOjE5MzIxMzUyMzJ9.eB-ujxyLwP-p9hosBuTV9-cHdnEYbt214Foidi6bBlI';

/// 30-03-2026
/// Артем
/// функция для запуска приложения
void main() {
  Get.put(_dataManager);
  Get.put(AuthSessionStore(), permanent: true);
  Get.put(AuthInterceptor());
  Get.put(
    QueryHttpClient(
      dio: Dio(
        .new(
          baseUrl: 'http://83.166.247.201:8000',
          headers: {
            'apikey': _supabaseAnonKey,
            'Authorization': 'Bearer $_supabaseAnonKey',
          },
        ),
      )..interceptors.add(Get.find<AuthInterceptor>()),
      authInterceptor: Get.find<AuthInterceptor>(),
    ),
  );
  Get.put(ApiDataSource(queryHttpClient: Get.find()));
  Get.put<AuthRepository>(AuthRepositoryImpl(apiDataSource: Get.find()));
  Get.put<ProfileRepository>(ProfileRepositoryImpl(apiDataSource: Get.find()));
  Get.put<GameRepository>(GameRepositoryImpl(apiDataSource: Get.find()));
  Get.put(
    LoginUseCase(authRepository: Get.find(), authSessionStore: Get.find()),
  );
  Get.put(
    RegisterUseCase(authRepository: Get.find(), authSessionStore: Get.find()),
  );
  Get.put(
    LogoutUseCase(authRepository: Get.find(), authSessionStore: Get.find()),
  );
  Get.put(
    GetCurrentUserProfileUseCase(
      profileRepository: Get.find(),
      authSessionStore: Get.find(),
    ),
  );
  Get.put(CurrentUserProfileController(), permanent: true);
  Get.put(
    PlayerInfoUseCase(
      profileRepository: Get.find(),
      gameRepository: Get.find(),
    ),
  );
  Get.put(DiscoverCombatsUseCase(dataManager: Get.find()));
  Get.put(DiscoverPlayersUseCase(dataManager: Get.find()));
  Get.put(ChooseDiscoverCombatUseCase(dataManager: Get.find()));
  Get.put(ChooseDiscoverPlayerUseCase(dataManager: Get.find()));
  Get.put(GetCombatInfoUseCase(dataManager: Get.find()));

  AppMetrica.activate(AppMetricaConfig('b86fa748-764f-48d6-a4bf-4883732cf66f'));

  runApp(App());
}
