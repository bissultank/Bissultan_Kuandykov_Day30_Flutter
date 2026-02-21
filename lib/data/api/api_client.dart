import 'package:lesson30/domain/entity/user_entity.dart';

abstract interface class ApiClient {
  Future<UserEntity> fetchUser();
}

class RealApiClient implements ApiClient {
  @override
  Future<UserEntity> fetchUser() async {
    await Future.delayed(const Duration(seconds: 2));

    return const UserEntity(
      name: 'Dias',
      surname: 'Asylbayev',
      imagePath: 'https://image-profile-real',
    );
  }
}

class MockApiClient implements ApiClient {
  @override
  Future<UserEntity> fetchUser() async {
    await Future.delayed(const Duration(milliseconds: 200));

    return const UserEntity(
      name: 'Mock',
      surname: 'User',
      imagePath: 'https://image-profile-mock',
    );
  }
}
