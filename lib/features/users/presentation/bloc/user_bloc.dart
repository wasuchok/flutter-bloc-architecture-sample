import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mid_test/features/users/domain/repositories/user_repository.dart';
import 'package:flutter_mid_test/features/users/presentation/bloc/user_event.dart';
import 'package:flutter_mid_test/features/users/presentation/bloc/user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc(this.userRepository) : super(const UserState()) {
    on<UserFetched>(_onUserFetched);
    on<UserRefreshed>(_onUserRefreshed);
  }

  Future<void> _onUserFetched(
    UserFetched event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(status: UserStatus.loading, errorMessage: null));

    try {
      final users = await userRepository.getUsers();
      emit(state.copyWith(status: UserStatus.success, users: users));
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onUserRefreshed(
    UserRefreshed event,
    Emitter<UserState> emit,
  ) async {
    try {
      final users = await userRepository.getUsers();

      emit(
        state.copyWith(
          status: UserStatus.success,
          users: users,
          errorMessage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
