import 'package:flutter_mid_test/features/users/data/datasource/user_remote_datasource.dart';
import 'package:flutter_mid_test/features/users/domain/entities/user.dart';
import 'package:flutter_mid_test/features/users/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remoteDatasource;

  UserRepositoryImpl(this.remoteDatasource);

  @override
  Future<List<User>> getUsers() async {
    return await remoteDatasource.fetchUsers();
  }
}
