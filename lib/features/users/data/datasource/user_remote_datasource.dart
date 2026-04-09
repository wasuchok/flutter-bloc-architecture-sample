import 'package:flutter_mid_test/features/users/data/models/user_model.dart';

class UserRemoteDatasource {
  Future<List<UserModel>> fetchUsers() async {
    await Future.delayed(const Duration(seconds: 2));

    return const [
      UserModel(id: 1, name: 'John Doe', email: 'john.doe@example.com'),
      UserModel(id: 2, name: 'Jane Smith', email: 'jane.smith@example.com'),
      UserModel(
        id: 3,
        name: 'Alice Johnson',
        email: 'alice.johnson@example.com',
      ),
    ];
  }
}
