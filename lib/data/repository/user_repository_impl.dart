import 'package:lesson30/data/api/api_client.dart';
import 'package:lesson30/domain/entity/user_entity.dart';
import 'package:lesson30/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<UserEntity> getInfo() {
    return _apiClient.fetchUser();
  }
}
