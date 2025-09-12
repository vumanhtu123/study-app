import '../../../../core/bloc/base.state.dart';

class OnboardingState extends BaseState {
  final int currentIndex;
  final List<String> images;
  final List<String> titles;
  final List<String> descriptions;

  const OnboardingState({
    this.currentIndex = 0,
    this.images = const [],
    this.titles = const [],
    this.descriptions = const [],
    super.isLoading = false,
    super.error,
    super.isSuccess,
  });

  @override
  OnboardingState copyWith({
    int? currentIndex,
    List<String>? images,
    List<String>? descriptions,
    List<String>? titles,
    bool? isLoading,
    String? error,
    bool? isSuccess,
  }) {
    return OnboardingState(
      currentIndex: currentIndex ?? this.currentIndex,
      images: images ?? this.images,
      titles: titles ?? this.titles,
      descriptions: descriptions ?? this.descriptions,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }

  @override
  List<Object?> get props => [
    currentIndex,
    images,
    isLoading,
    error,
    isSuccess,
  ];
}
