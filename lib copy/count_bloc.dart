import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mid_test/counter_event.dart';
import 'package:flutter_mid_test/counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(count: 0)) {
    on<CounterIncrementPressed>((event, emit) {
      emit(state.copyWith(count: state.count + 1));
    });

    on<CounterDecrementPressed>((event, emit) {
      emit(state.copyWith(count: state.count - 1));
    });
  }
}
