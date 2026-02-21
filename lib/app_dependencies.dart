import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:lesson30/data/api/api_client.dart';
import 'package:lesson30/data/repository/user_repository_impl.dart';
import 'package:lesson30/domain/repository/user_repository.dart';
import 'package:lesson30/domain/usecase/get_user_info_use_case.dart';
import 'package:lesson30/services/app_init_service.dart';

class AppDependencies {
  AppDependencies._();

  static final instance = GetIt.I;

  static Future<void> init() async {
    await instance.reset();

    instance.registerSingletonAsync<AppInitService>(() async {
      final service = AppInitService();
      await service.init();
      return service;
    });

    if (kReleaseMode) {
      instance.registerLazySingleton<ApiClient>(RealApiClient.new);
    } else {
      instance.registerLazySingleton<ApiClient>(MockApiClient.new);
    }

    instance.registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(instance<ApiClient>()),
    );

    instance.registerLazySingleton<GetUserInfoUseCase>(
      () => GetUserInfoUseCase(instance<UserRepository>()),
    );

    await instance.allReady();
  }
}
