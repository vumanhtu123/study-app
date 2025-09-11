import '../../../../core/bloc/base.state.dart';

class AuthState extends BaseState {
  final String? userId;

  const AuthState({
    super.isLoading,
    super.error,
    super.isSuccess,
    this.userId,
  });

  @override
  AuthState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
    String? userId,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
      userId: userId ?? this.userId,
    );
  }

  @override
  List<Object?> get props => super.props..add(userId);
}
