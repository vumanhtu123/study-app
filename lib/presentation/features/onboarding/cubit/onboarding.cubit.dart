import 'package:flutter/cupertino.dart';

import '../../../../core/bloc/base.cubit.dart';
import 'onboarding.state.dart';

class OnboardingCubit extends BaseCubit<OnboardingState> {
  final pageController = PageController();

  OnboardingCubit()
    : super(
        const OnboardingState(
          images: [
            "assets/images/OBD1.svg",
            "assets/images/OBD2.svg",
            "assets/images/OBD3.svg",
          ],
          titles: ["Khám phá dễ dàng", "Học tập mọi nơi", "Lộ trình linh hoạt"],
          descriptions: [
            "Cung cấp những nội dung học riêng cho mỗi mục tiêu khác nhau để giúp bạn đạt được thành quả tốt nhất.",
            "Không tiện học phát âm ở nơi đông người? Không có thời gian để hoàn thành bài học dài? Chúng tôi luôn có lựa chọn khác cho bạn!",
            "Theo dõi và đánh giá từng kỹ năng bạn dựa trên từng loại bài tập.",
          ],
        ),
      );

  void onPageChanged(int index) {
    emit(state.copyWith(currentIndex: index));
  }
}
