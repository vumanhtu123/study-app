import 'package:equatable/equatable.dart';

/// Bao gồm: initial, loading, success, error
class BaseState extends Equatable {
  final bool isLoading;
  final String? error;
  final bool isSuccess;

  const BaseState({
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  BaseState copyWith({
    bool? isLoading,
    String? error,
    bool? isSuccess,
  }) {
    return BaseState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [isLoading, error, isSuccess];
}