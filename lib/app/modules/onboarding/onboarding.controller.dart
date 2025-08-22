import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:study_vn/app/base/base.controller.dart';

class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OnboardingController());
  }
}

class OnboardingController extends BaseController {
  final images = ["assets/OBD1.svg", "assets/OBD2.svg", "assets/OBD3.svg"];

  final title = ["Khám phá dễ dàng", "Học tập mọi nơi", "Lộ trình linh hoạt"];

  final description = [
    "Cung cấp những nội dung học riêng cho mỗi mục tiêu khác nhau để giúp bạn đạt được thành quả tốt nhất.",
    "Không tiện học phát âm ở nơi đông người? Không có thời gian để hoàn thành bài học dài? Chúng tôi luôn có lựa chọn khác cho bạn!",
    "Theo dõi và đánh giá từng kỹ năng bạn dựa trên từng loại bài tập.",
  ];

  final pageController = PageController();
  var currentIndex = 0.obs;

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void nextPage() {
    if (currentIndex.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // TODO: chuyển sang màn hình chính (Home/Login)
    }
  }
}
