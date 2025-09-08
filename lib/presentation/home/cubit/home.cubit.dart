import 'package:flutter_bloc/flutter_bloc.dart';

import 'home.state.dart';
// counter_cubit.dart

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState(0));

  void increment() => emit(CounterState(state.count + 1));
  void decrement() => emit(CounterState(state.count - 1));
}
