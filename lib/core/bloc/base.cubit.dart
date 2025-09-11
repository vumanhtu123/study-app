import 'package:bloc/bloc.dart';

import 'base.state.dart';

class BaseCubit<T extends BaseState> extends Cubit<T> {
  BaseCubit(super.initialState);

  /// Emit state loading
  void showLoading() {
    emit(state.copyWith(isLoading: true, error: null, isSuccess: false) as T);
  }

  /// Emit state success
  void showSuccess() {
    emit(state.copyWith(isLoading: false, error: null, isSuccess: true) as T);
  }

  /// Emit state error
  void showError(String error) {
    emit(state.copyWith(isLoading: false, error: error, isSuccess: false) as T);
  }

  /// Reset về trạng thái mặc định (nếu cần)
  void reset() {
    emit(state.copyWith(isLoading: false, error: null, isSuccess: false) as T);
  }
}
