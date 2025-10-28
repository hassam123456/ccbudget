import 'dart:async';
import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
      final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  void checktokeAndNavigate() async {
    await authenticatecontroller.getsettingstatus();
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (token != null && token.isNotEmpty) {
      authenticatecontroller.settingstatus.value?.data?.status == true ?
      Get.offNamed(RouteConstants.khometableScreen) :   Get.offNamed(RouteConstants.ksignuphomeScreen);
    } else {
      Get.offNamed(RouteConstants.kLoginScreen);
    }
  }

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 4),
      () {
        checktokeAndNavigate();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xfff6f6f6),
        body: Center(
          child: Image.asset(
            'assets/images/logo.png',
            width: 1000.0,
            height: 200.0,
          ),
        ));
  }
}
