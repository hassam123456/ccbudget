import 'dart:convert';
import 'dart:io';

import 'package:cc_budget/constants/appconstnts.dart';
import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/models/getsetting_model.dart';
import 'package:cc_budget/models/settingstatus_model.dart';
import 'package:cc_budget/services/apiservices.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepo extends GetxService {
  HttpApiClient apiClient;
  AuthRepo({required this.apiClient});

  ///loginapi
  Future<void> loginUser(
      {required String email, required String password}) async {
    try {
      final mapdata = {
        "email": email.toString(),
        "password": password.toString()
      };
      final res = await apiClient.postformdataToServer(
        endPoint:AppConstants.loginendpoint, data: mapdata);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        final token = body['data']['token'];
        final int userid = body['data']['user']['id'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        await prefs.setInt('userid', userid);

        // Get.offAllNamed(RouteConstants.khomeScreen);
        await navigateBasedOnSettingStatus();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    }
    catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }

  ///social login
  Future<void> socialLogin(
      {required String name, required String email,required String accessToken, required String provider}) async {
    try {
      final mapdata = {
        "name": name.toString(),
        "email": email.toString(),
        "accessToken": accessToken.toString(),
        "provider": provider.toString()
      };
      final res = await apiClient.postformdataToServer(
        endPoint:AppConstants.sociallogin, data: mapdata);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        final token = body['data']['token'];
        final int userid = body['data']['user']['id'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', token);
        await prefs.setInt('userid', userid);
        await navigateBasedOnSettingStatus();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    }
    catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }
////////////
/////signup api
  Future signUpUser(
      {required String firstname,
      required String email,
      required String password}) async {
    final userData = {
      "name": firstname.toString(),
      "email": email.toString(),
      "password": password.toString()
    };
    try {
      final response = await apiClient.postformdataToServer(
        endPoint: AppConstants.signupendpoint,
        data: userData,
      );
      if (response.statusCode == 200) {
        // customSuccessSnackbar(message: "User successfully registered");
        Get.offAllNamed(RouteConstants.kLoginScreen);
      } else if (response.statusCode == 422) {
        final message = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: message);
      } else if (jsonDecode(response.body)['message'] != null) {
        final statusmessage = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: statusmessage);
      } else {
        customErrorSnackbar(
            message: 'An unexpected error occurred. Please try again later.');
      }
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please try again later.$e');
    }
  }

  ///forgotpassword api
  Future<void> forgotpassword({required String forgotemail}) async {
    try {
      final res = await apiClient.parampostToServer(
          endPoint: "${AppConstants.forgotpassword}$forgotemail");

      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.toNamed(RouteConstants.kotpforgotpasswrodscreen);
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }

  ///verifyotp api
  Future<void> verifyotp(
      {required String verifyemail, required String otp}) async {
    try {
      final res = await apiClient.parampostToServer(
          endPoint: "${AppConstants.verifyotp}email=$verifyemail&otp=$otp");

      if (res.statusCode == 200) {
        Get.toNamed(RouteConstants.knewpasswordscreen);
        // customSuccessSnackbar(message: "Otp Verified Successfully.");
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }

  ///resetnewpassword api
  Future<void> resetpassword(
      {required String resetemail, required String resetpassword}) async {
    try {
      final res = await apiClient.parampostToServer(
          endPoint:
              "${AppConstants.resetpassword}email=$resetemail&newPassword=$resetpassword");

      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.offAllNamed(RouteConstants.kLoginScreen);
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }

/////createsetting api
  Future createsetting(
      {required int? userid,
      required String monthlyincome,
      required String minbillamount,
      required String maxbillamount,
      required String duedatelookaheaddays,
      required String fontsize,
      required String autoclear}) async {
    final userData = {
      "UserId": userid.toString(),
      "MonthlyIncome": monthlyincome.toString(),
      "MinBillAmount": minbillamount.toString(),
      "MaxBillAmount": maxbillamount.toString(),
      "DueDateLookAheadDays": duedatelookaheaddays.toString(),
      "FontSize": fontsize.toString(),
      "AutoClear": autoclear.toString()
    };
    try {
      final response = await apiClient.postformdataToServer(
        endPoint: AppConstants.createsetting,
        data: userData,
      );
      if (response.statusCode == 200) {
        // customSuccessSnackbar(message: "Setting successfully created");
          final body = jsonDecode(response.body);
          print(response.body);
           Get.offAllNamed(RouteConstants.khometableScreen);
        final dynamic settingid = body['data']['id'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('settingid', settingid);
      } else if (response.statusCode == 422) {
        final message = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: message);
      } else if (jsonDecode(response.body)['message'] != null) {
        final statusmessage = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: statusmessage);
      } else {
        customErrorSnackbar(
            message: 'An unexpected error occurred. Please try again later.');
      }
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please try again later.$e');
    }
  }

/////updatesetting api
  Future updatesetting(
      {required int? userid,
      required String monthlyincome,
      required String minbillamount,
      required String maxbillamount,
      required String duedatelookaheaddays,
      required String fontsize,
      required String autoclear}) async {
    final userData = {
      "UserId": userid.toString(),
      "MonthlyIncome": monthlyincome.toString(),
      "MinBillAmount": minbillamount.toString(),
      "MaxBillAmount": maxbillamount.toString(),
      "DueDateLookAheadDays": duedatelookaheaddays.toString(),
      "FontSize": fontsize.toString(),
      "AutoClear": autoclear.toString()
    };
    try {
       final prefs = await SharedPreferences.getInstance();
       final int? settingid =   prefs.getInt('settingid');
      final response = await apiClient.postformdataToServer(
        endPoint: "${AppConstants.updatesetting}$settingid",
        data: userData,
      );
      if (response.statusCode == 200) {
        Get.back();
        // customSuccessSnackbar(message: "Setting successfully updated");
      } else if (response.statusCode == 422) {
        final message = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: message);
      } else if (jsonDecode(response.body)['message'] != null) {
        final statusmessage = jsonDecode(response.body)['message'];
        customErrorSnackbar(message: statusmessage);
      } else {
        customErrorSnackbar(
            message: 'An unexpected error occurred. Please try again later.');
      }
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please try again later.$e');
    }
  }

  ///inappchangepassword api
  Future<void> inappchangepassword(
      {required String oldpassword,
      required String newpassword,
      required String confirmpassword}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt('userid');
      final res = await apiClient.parampostToServer(
          endPoint:
              "${AppConstants.inappchangepassword}oldPassword=$oldpassword&newPassword=$newpassword&confirmPassword=$confirmpassword&userId=$userId");

      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(message: 'An unexpected error occurred.$e');
    }
  }

  ////get settingstatus
  Future<SettingStatusModel?> GetSettingStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt('userid');
      final res = await apiClient.getFromServer(
        endPoint: "${AppConstants.getsettingstatus}$userId",
      );
      if (res.statusCode == 200) {
        print(res.body);
         final body = jsonDecode(res.body);
        final dynamic settingid = body['data']['id'];
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('settingid', settingid);
        final listofsettingstatus = settingStatusModelFromJson(res.body);
        return listofsettingstatus;
      } else {
        throw Exception("No data field found in the GetSettingStatus");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

/////navigate logic based on setting status
  Future<void> navigateBasedOnSettingStatus() async {
    try {
      final SettingStatusModel? settingStatus = await GetSettingStatus();
      if (settingStatus?.data?.status == true) {
        Get.offAllNamed(RouteConstants.khometableScreen);
      } else {
        Get.offAllNamed(RouteConstants.ksignuphomeScreen);
      }
    } on Exception catch (e) {
      customErrorSnackbar(message: e.toString());
    }
  }

  ////get setting
  Future<GetSettingModel?> GetSettingdata() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? settingid = prefs.getInt('settingid');
      final res = await apiClient.getFromServer(
        endPoint: "${AppConstants.getsettingdata}$settingid",
      );
      if (res.statusCode == 200) {
        print(res.body);
        final listofsettingdata = getSettingModelFromJson(res.body);
        return listofsettingdata;
      } else {
        throw Exception("No data field found in the GetSettingData");
      }
    } catch (e) {
      throw Exception(e);
    }
  }


}
