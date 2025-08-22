import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:study_vn/app/base/base.screen.dart';
import 'package:study_vn/core/values/app.colors.dart';

import '../../components/button.component.dart';
import 'onboarding.controller.dart';

class OnboardingScreen extends BaseScreen<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  String get title => "";

  @override
  Widget buildBody(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.images.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 12.h),
                  height: 6.h,
                  width: controller.currentIndex.value == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: controller.currentIndex.value == index
                        ? AppColors.green1
                        : AppColors.grey1,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            );
          }),
          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              itemCount: controller.images.length,
              onPageChanged: controller.onPageChanged,
              itemBuilder: (context, index) {
                return OnboardingPage(
                  image: controller.images[index],
                  title: controller.title[index],
                  description: controller.description[index],
                );
              },
            ),
          ),
          SizedBox(height: 16.h),
          Obx(
            () => controller.currentIndex.value == controller.images.length - 1
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: CustomButton(
                      borderRadius: 40,
                      padding: EdgeInsetsGeometry.symmetric(vertical: 14.h),
                      text: "Bắt đầu",
                      onPressed: () {
                        print("Button clicked");
                      },
                      type: ButtonType.primary,
                    ),
                  )
                : Padding(padding: const EdgeInsets.all(23.0)),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const OnboardingPage({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: SvgPicture.asset(image)),
          SizedBox(height: 24.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.green2,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.neutral4,
              fontWeight: FontWeight.w500,
              fontSize: 12.sp
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
