import 'dart:async';

import 'package:cc_budget/views/splashscreen.dart';
import 'package:get/get.dart';

// import 'package:hunterlens/screen/login_page.dart';
// import 'package:hunterlens/screen/splash_screen.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Timer(const Duration(seconds: 0), () => Get.offAll(() => SplashScreen()));
  }
}
