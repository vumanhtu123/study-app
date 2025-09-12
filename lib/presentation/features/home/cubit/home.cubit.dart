import 'package:injectable/injectable.dart';

import '../../../../core/bloc/base.cubit.dart';
import 'home.state.dart';

@injectable
class AuthCubit extends BaseCubit<AuthState> {
  AuthCubit() : super(const AuthState());

  Future<void> login(String username, String password) async {
    showLoading();
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(userId: "user123", isSuccess: true, isLoading: false));
    } catch (e) {
      showError(e.toString());
    }
  }

  Future<void> goToOnboarding() async {
    showLoading();
    try {
      await Future.delayed(const Duration(seconds: 1));
      emit(state.copyWith(navigateToHome: true, isLoading: false, isSuccess: false));
    } catch (e) {
      showError(e.toString());
    }
  }
}
