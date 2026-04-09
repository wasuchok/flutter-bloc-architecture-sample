import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mid_test/features/users/presentation/bloc/user_bloc.dart';
import 'package:flutter_mid_test/features/users/presentation/bloc/user_event.dart';
import 'package:flutter_mid_test/features/users/presentation/bloc/user_state.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  @override
  void initState() {
    super.initState();

    context.read<UserBloc>().add(UserFetched());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          switch (state.status) {
            case UserStatus.initial:
              return const Center(child: Text('Initial'));
            case UserStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case UserStatus.success:
              if (state.users.isEmpty) {
                return const Center(child: Text('No users found'));
              }

              return RefreshIndicator(
                onRefresh: () async {
                  context.read<UserBloc>().add(UserRefreshed());
                },
                child: ListView.builder(
                  itemCount: state.users.length,
                  itemBuilder: (context, index) {
                    final user = state.users[index];
                    return ListTile(
                      title: Text(user.name),
                      subtitle: Text(user.email),
                    );
                  },
                ),
              );
            case UserStatus.failure:
              return Center(
                child: Text(state.errorMessage ?? 'Something went wrong'),
              );
          }
        },
      ),
    );
  }
}
