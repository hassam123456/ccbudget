import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/views/HomeTableScreen.dart';
import 'package:cc_budget/views/ccbudgetguide_screen.dart';
import 'package:cc_budget/views/forgotpassotp_screen.dart';
import 'package:cc_budget/views/forgotpasswordscreen.dart';
import 'package:cc_budget/views/homescreen.dart';
import 'package:cc_budget/views/inappchangepassword.dart';
import 'package:cc_budget/views/loginscreen.dart';
import 'package:cc_budget/views/newpassword_screen.dart';
import 'package:cc_budget/views/settingscreen.dart';
import 'package:cc_budget/views/signuphome.dart';
import 'package:cc_budget/views/signupscreen.dart';
import 'package:cc_budget/views/splashscreen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      GetPage(
        name: RouteConstants.kSplashScreen,
        page: () => const SplashScreen(),
      ),
      GetPage(
        name: RouteConstants.kLoginScreen,
        page: () => const LoginScreen(),
      ),
       GetPage(
        name: RouteConstants.ksignupScreen,
        page: () => const SignupScreen(),
      ),
      GetPage(
        name: RouteConstants.ksignuphomeScreen,
        page: () => const SignupHomeScreen(),
      ),
       GetPage(
        name: RouteConstants.khomeScreen,
        page: () => const HomeScreen(),
      ),
       GetPage(
        name: RouteConstants.khometableScreen,
        page: () => const HomeTableScreen(),
      ),
       GetPage(
        name: RouteConstants.ksettingscreen,
        page: () => const SettingScreen(),
      ),
       GetPage(
        name: RouteConstants.kccbudgetguidescreen,
        page: () => const CCBudgetGuideScreen(),
      ),
        GetPage(
        name: RouteConstants.kforgotpasswrodscreen,
        page: () => const ForgotPasswordScreen(),
      ),
        GetPage(
        name: RouteConstants.kotpforgotpasswrodscreen,
        page: () =>  OtpForgotPasswordScreen(),
      ),
       GetPage(
        name: RouteConstants.knewpasswordscreen,
        page: () =>  const NewPasswordScreen(),
      ),
       GetPage(
        name: RouteConstants.kinappchangepassword,
        page: () =>  const InAppChangePasswordScreen(),
      ),
    ];
  }
}
