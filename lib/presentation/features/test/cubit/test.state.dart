import '../../../../core/bloc/base.state.dart';

class AuthState extends BaseState {
  final String? userId;
  final bool? navigateToHome;

  const AuthState({
    super.isLoading,
    super.error,
    super.isSuccess,
    this.userId,
    this.navigateToHome = false,
  });

  @override
  AuthState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
    String? userId,
    bool? navigateToHome,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
      userId: userId ?? this.userId,
      navigateToHome: navigateToHome ?? this.navigateToHome,
    );
  }

  @override
  List<Object?> get props => super.props..add(userId);
}
