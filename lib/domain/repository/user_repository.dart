import 'package:lesson30/domain/entity/user_entity.dart';

abstract interface class UserRepository {
  Future<UserEntity> getInfo();
}
