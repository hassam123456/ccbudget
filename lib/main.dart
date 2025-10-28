import 'package:cc_budget/constants/routemngment.dart';
import 'package:cc_budget/controller/splashcontroller.dart';
import 'package:cc_budget/constants/routeconstants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'services/dependencies.dart' as dep;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dep.init();
  // await LocalStorage().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (buildContext, orientation, screenType) {
        return GetBuilder(
            init: SplashController(),
            builder: (controller) {
              return GetMaterialApp(
                  debugShowCheckedModeBanner: false,
                  title: 'ccBudget',
                  defaultTransition: Transition.cupertino,
                  getPages: RouteGenerator.getPages(),
                  initialRoute: RouteConstants.kSplashScreen);
            });
      },
    );
  }
}
