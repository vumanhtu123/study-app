import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:study_vn/app/colors.dart';

import '../../../app/components/button.component.dart';
import '../../../core/base.screen.dart';
import 'cubit/onboarding.cubit.dart';
import 'cubit/onboarding.state.dart';

class OnboardingScreen extends BaseScreen<OnboardingCubit, OnboardingState> {
  const OnboardingScreen({super.key});

  @override
  String? get title => "";

  @override
  Widget buildBody(BuildContext context, OnboardingState state) {
    return SafeArea(
      child: Column(
        children: [
          // Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              state.images.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4.h, vertical: 12.h),
                height: 6.h,
                width: state.currentIndex == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: state.currentIndex == index
                      ? Colors.green
                      : Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),

          // PageView
          Expanded(
            child: PageView.builder(
              controller: context.read<OnboardingCubit>().pageController,
              itemCount: state.images.length,
              onPageChanged: (index) =>
                  context.read<OnboardingCubit>().onPageChanged(index),
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(state.images[index]),
                    SizedBox(height: 16.h),
                    Text(
                      state.titles[index],
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.normal,
                          color: AppColors.black
                        ),
                        state.descriptions[index],
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          SizedBox(height: 16.h),

          // Button
          state.currentIndex == state.images.length - 1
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
              : const Padding(padding: EdgeInsets.all(23.0)),

          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  @override
  OnboardingCubit createCubit(BuildContext context) {
    return OnboardingCubit();
  }
}
