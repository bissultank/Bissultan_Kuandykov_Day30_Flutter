import 'package:lesson30/domain/entity/user_entity.dart';
import 'package:lesson30/domain/repository/user_repository.dart';

class GetUserInfoUseCase {
  const GetUserInfoUseCase(this._repository);

  final UserRepository _repository;

  Future<UserEntity> call() {
    return _repository.getInfo();
  }
}
