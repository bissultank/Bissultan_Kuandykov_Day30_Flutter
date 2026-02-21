import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:lesson30/data/api/api_client.dart';
import 'package:lesson30/data/repository/user_repository_impl.dart';
import 'package:lesson30/domain/entity/user_entity.dart';
import 'package:lesson30/domain/repository/user_repository.dart';
import 'package:lesson30/domain/usecase/get_user_info_use_case.dart';

class _TestApiClient implements ApiClient {
  @override
  Future<UserEntity> fetchUser() async {
    return const UserEntity(
      name: 'Unit',
      surname: 'Test',
      imagePath: 'mock://image',
    );
  }
}

void main() {
  late GetIt getIt;

  setUp(() {
    getIt = GetIt.asNewInstance();

    getIt.registerLazySingleton<ApiClient>(_TestApiClient.new);
    getIt.registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(getIt<ApiClient>()),
    );
    getIt.registerLazySingleton<GetUserInfoUseCase>(
      () => GetUserInfoUseCase(getIt<UserRepository>()),
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  test('GetUserInfoUseCase returns data from test ApiClient via get_it', () async {
    final useCase = getIt<GetUserInfoUseCase>();

    final result = await useCase();

    expect(result.name, 'Unit');
    expect(result.surname, 'Test');
    expect(result.imagePath, 'mock://image');
  });
}
