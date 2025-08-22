import 'package:get/get.dart';
import 'package:study_vn/app/base/base.controller.dart';
import 'package:study_vn/core/values/app.constants.dart';

import '../../routes/app.routes.dart';
import '../../services/base.api.service.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}

class SplashController extends BaseController {
  final BaseApiService _api = BaseApiService();
  final data = [].obs;
  final counter = 0.obs;

  void increment() {
    fetchPosts();
    Future.delayed(const Duration(seconds: 1), () {
      counter.value++;
    });
  }

  void triggerError() {
    Future.delayed(const Duration(seconds: 1), () {
      counter.value--;
    });
  }

  void nextScreen() {
    Get.offNamed(AppRoutes.onboarding);
  }

  Future<void> fetchPosts() async {
    final response = await _api.get('${AppConstant.apiQuestion}?question_set_id=3658');

    // final result = await callApi(() async {
    //   return response.data;
    // });

    // if (result != null) {
    //   data.assignAll(result);
    // }
  }
}
