import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:study_vn/app/base/base.screen.dart';
import 'package:study_vn/app/modules/splash/splash.controller.dart';

class SplashScreen extends BaseScreen<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget buildBody(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() => Text(
            "Counter: ${controller.counter}",
            style: TextStyle(fontSize: 20.sp),
          )),
          SizedBox(height: 20.h),
          ElevatedButton(
            onPressed: controller.nextScreen,
            child: Text("Increment", style: TextStyle(fontSize: 16.sp)),
          ),
          SizedBox(height: 20.h),
          ElevatedButton(
            onPressed: controller.triggerError,
            child: Text("Trigger Error", style: TextStyle(fontSize: 16.sp)),
          ),
          SvgPicture.asset("assets/OBD1.svg")
        ],
      ),
    );
  }
}
