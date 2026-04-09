import 'package:flutter_mid_test/features/users/domain/entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getUsers();
}
