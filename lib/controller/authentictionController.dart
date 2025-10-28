import 'dart:io';
import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/models/getsetting_model.dart';
import 'package:cc_budget/models/settingstatus_model.dart';
import 'package:cc_budget/repositries.dart/authenication_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationController extends GetxController {
  final AuthRepo authRepo;
  AuthenticationController({required this.authRepo});

  @override
  void onInit() {
    super.onInit();
    _loadCredentials();
  }

////signuphome dropdown buttons
//-maxbillamount dropdown
  var minbillamountcontroller = TextEditingController().obs;

  // void updateminbillamount(String? value) {
  //   minbillamount.value = value;
  // }

//-maxbillamount dropdown
  var maxbillamountcontroller = TextEditingController().obs;

  // void updatemaxbillamount(String? value) {
  //   maxbillamount.value = value;
  // }

//-duedatedays dropdown
  var duedatedays = Rxn<String>();

  void updateduedatedays(String? value) {
    duedatedays.value = value;
  }

//-fontsize dropdown
  var fontsize = Rxn<String>();

  void updatefontsize(String? value) {
    fontsize.value = value;
  }

  /////checkbox
  var isChecked = false.obs;
  void toggleCheckbox(bool? value) {
    isChecked.value = value ?? false;
  }

  ///login password visible
  var isPasswordVisible = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

/////save checkbox aucto clear paid
  var isChecksaveautoclearpaidzero = 0.obs;
  var isCheckedautoclearpaid = false.obs;
  void toggleCheckboxisCheckedautoclearpaid(bool? value) {
    isCheckedautoclearpaid.value = value ?? false;
    isChecksaveautoclearpaidzero.value = isCheckedautoclearpaid.value ? 1 : 0;
  }

/////checkbox add monthly aucto pay
  var isCheckedmonthlyautopay = false.obs;
  void toggleCheckboxisCheckedmonthlyautopay(bool? value) {
    isCheckedmonthlyautopay.value = value ?? false;
  }

/////checkbox add future aucto pay
  var isCheckedfutureautopay = false.obs;
  void toggleCheckboxisCheckedfutureautopay(bool? value) {
    isCheckedfutureautopay.value = value ?? false;
  }

/////home floatingaction button logic
  RxBool showfloatingbuttons = false.obs;
  isshowfloatingbuttons() {
    showfloatingbuttons.value = !showfloatingbuttons.value;
  }

  ///////drawer settingmenu
  RxBool drawersetingmenu = false.obs;
  drawersettingmenubuttons() {
    drawersetingmenu.value = !drawersetingmenu.value;
  }

/////add monthly bill date
  var monthlydayofmonthdue = Rxn<DateTime>();

  void updateaddmonhtlydayofmonthdue(DateTime date) {
    monthlydayofmonthdue.value = date;
  }


  ////add monthly bill day of month dropdown
  var addmonthluselectedDayOfMonthdue = Rxn<String>();

  void updateaddmonthlyDayOfMonth(String? value) {
    addmonthluselectedDayOfMonthdue.value = value;
  }

////setting dropdown buttons
//-setting maxbillamount dropdown
  // var settingminbillamount = Rxn<String>();

  // void updatesettingminbillamount(String? value) {
  //   settingminbillamount.value = value;
  // }

//-settingmaxbillamount dropdown
  // var settingmaxbillamount = Rxn<String>();

  // void updatesettingmaxbillamount(String? value) {
  //   settingmaxbillamount.value = value;
  // }

//-settingduedatedays dropdown
  var settingduedatedays = Rxn<String>();

  void updatesettingduedatedays(String? value) {
    settingduedatedays.value = value;
  }

//-settingfontsize dropdown
  var settingfontsize = Rxn<String>();

  void updatesettingfontsize(String? value) {
    settingfontsize.value = value;
  }

  ///new password visible
  var isnewpasswordVisible = false.obs;

  void newPasswordVisibility() {
    isnewpasswordVisible.value = !isnewpasswordVisible.value;
  }

  /////profile image picker
  var uploadedprofileImage = Rx<File?>(null);

  void setprofileImage(File? image) {
    uploadedprofileImage.value = image;
  }

////change password screen
  ///old password visible
  var isoldpasswordVisible = false.obs;

  void oldPasswordVisibility() {
    isoldpasswordVisible.value = !isoldpasswordVisible.value;
  }

  ///change new password visible
  var ischangenewpasswordVisible = false.obs;

  void changenewPasswordVisibility() {
    ischangenewpasswordVisible.value = !ischangenewpasswordVisible.value;
  }

  ///confirm password visible
  var isconfirmpasswordVisible = false.obs;

  void confirmPasswordVisibility() {
    isconfirmpasswordVisible.value = !isconfirmpasswordVisible.value;
  }

  ///increament of month and year
  var selectedDatetable = DateTime.now().obs;

  void incrementMonth() {
    selectedDatetable.value = DateTime(
      selectedDatetable.value.year,
      selectedDatetable.value.month + 1,
      1,
    );
  }

  void decrementMonth() {
    selectedDatetable.value = DateTime(
      selectedDatetable.value.year,
      selectedDatetable.value.month - 1,
      1,
    );
  }
// Method to get only the month name
  String get monthName {
    const monthNames = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    final date = selectedDatetable.value;
    return monthNames[date.month - 1];
  }

  String get monthYear {
    const monthNames = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    final date = selectedDatetable.value;
    return "${monthNames[date.month - 1]} ${date.year}";
  }

//////////////apis

////LOGIN REMEBER ME
  static Future<void> saveCredentials(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('keyEmail', email);
    await prefs.setString('keyPassword', password);
    await prefs.setBool('keyRememberMe', true);
  }

  static Future<Map<String, dynamic>> loadCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('keyEmail') ?? '';
    final password = prefs.getString('keyPassword') ?? '';
    final rememberMe = prefs.getBool('keyRememberMe') ?? false;

    return {'email': email, 'password': password, 'rememberMe': rememberMe};
  }

  Future<void> _loadCredentials() async {
    final credentials = await loadCredentials();
    if (credentials['rememberMe']) {
      loginemailcontroller.value.text = credentials['email'];
      loginpasswordcontroller.value.text = credentials['password'];
      isChecked.value = true;
    }
  }

  static Future<void> clearCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('keyEmail');
    await prefs.remove('keyPassword');
    await prefs.setBool('keyRememberMe', false);
  }

////loginapi
  final loginemailcontroller = TextEditingController().obs;
  final loginpasswordcontroller = TextEditingController().obs;
  RxBool loginloading = false.obs;
  Future<void> login() async {
    try {
      loginloading.value = true;
      await authRepo
          .loginUser(
              email: loginemailcontroller.value.text.toString(),
              password: loginpasswordcontroller.value.text.toString())
          .then((value) => getsettingstatus());
      if (isChecked.value) {
        await saveCredentials(loginemailcontroller.value.text.toString(),
            loginpasswordcontroller.value.text.toString());
      } else {
        await clearCredentials();
      }
      loginloading.value = false;
    } finally {
      loginloading.value = false;
    }
  }
//////////social login
  RxBool socialloginloading = false.obs;
  Future<void> socialLogin({required String name, required String email,required String accessToken, required String provider}) async {
    try {
      socialloginloading.value = true;
      await authRepo
          .socialLogin(
            name: name, 
            email: email, 
            accessToken: accessToken, 
            provider: provider)
          .then((value) => getsettingstatus());
    
      socialloginloading.value = false;
    } finally {
      socialloginloading.value = false;
    }
  }

////Signup api
  final signupfirstnamecontroller = TextEditingController().obs;
  final signupemailcontroller = TextEditingController().obs;
  final signuppasswordcontroller = TextEditingController().obs;
  RxBool signuploading = false.obs;

  Future<void> signup() async {
    try {
      signuploading.value = true;
      await authRepo.signUpUser(
          firstname: signupfirstnamecontroller.value.text.toString(),
          email: signupemailcontroller.value.text.toString(),
          password: signuppasswordcontroller.value.text.toString());

      signuploading.value = false;
    } finally {
      signuploading.value = false;
    }
  }

  ////forgotpassword api
  final forgotpassemailcontroller = TextEditingController().obs;

  RxBool forgotpasswordloading = false.obs;
  Future<void> forgotpassword() async {
    try {
      forgotpasswordloading.value = true;
      await authRepo.forgotpassword(
          forgotemail: forgotpassemailcontroller.value.text.toString());

      forgotpasswordloading.value = false;
    } finally {
      forgotpasswordloading.value = false;
    }
  }

  ////verify otp
  final otpcontroller = TextEditingController().obs;
  RxBool verifyotploading = false.obs;
  Future<void> verifyotp() async {
    try {
      verifyotploading.value = true;
      await authRepo.verifyotp(
          verifyemail: forgotpassemailcontroller.value.text.toString(),
          otp: otpcontroller.value.text.toString());

      verifyotploading.value = false;
    } finally {
      verifyotploading.value = false;
    }
  }

  /////new password
  final newpasswordcontroller = TextEditingController().obs;
  RxBool resetpasswordloading = false.obs;
  Future<void> resetpassword() async {
    try {
      resetpasswordloading.value = true;
      await authRepo.resetpassword(
          resetemail: forgotpassemailcontroller.value.text.toString(),
          resetpassword: newpasswordcontroller.value.text.toString());

      resetpasswordloading.value = false;
    } finally {
      resetpasswordloading.value = false;
    }
  }

  /////googlesignin
  GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  Future<void> googleSignIn() async {
    try {
      final GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
      if (googleSignInAccount != null) {
        final GoogleSignInAuthentication googleSignInAuthentication =
            await googleSignInAccount.authentication;
        final String accessToken = googleSignInAuthentication.accessToken!;
        final String fullname = googleSignInAccount.displayName ?? 'Unknown';
        final String email = googleSignInAccount.email;
        
        await socialLogin(
          name: fullname, 
          email: email, 
          accessToken: accessToken, 
          provider: "Google");

        print('Access Token: $accessToken');
        print('email: $email');
        print('Full name: $fullname');
      } else {
        print('Google Sign in canceled');
      }
    } catch (error) {
      print('Error Google signing in: $error');
    }
  }

  ////googlesignout
  Future<void> googleSignOut() async {
    try {
      await _googleSignIn.signOut();
      print('Google Signed out successfully');
    } catch (error) {
      print('Error signing out: $error');
    }
  }

/////inapp changepassword api
  final inappoldpasswordcontroller = TextEditingController().obs;
  final inappnewpasswordcontroller = TextEditingController().obs;
  final inappconfirmpasswordcontroller = TextEditingController().obs;
  RxBool inapchangepasswordloading = false.obs;
  Future<void> inapchangepassword() async {
    try {
      inapchangepasswordloading.value = true;
      await authRepo.inappchangepassword(
          oldpassword: inappoldpasswordcontroller.value.text.toString(),
          newpassword: inappnewpasswordcontroller.value.text.toString(),
          confirmpassword:
              inappconfirmpasswordcontroller.value.text.toString());

      inapchangepasswordloading.value = false;
    } finally {
      inapchangepasswordloading.value = false;
    }
  }

  /////get setting status
  final Rx<SettingStatusModel?> settingstatus = Rx<SettingStatusModel?>(null);
  var settingstatusloading = false.obs;
  getsettingstatus() async {
    try {
      settingstatusloading(true);
      await authRepo.GetSettingStatus().then((value) {
        settingstatus.value = value;
        settingstatusloading(false);
      });
    } catch (e) {
      settingstatusloading(false);
    }
  }

  /////create setting api
  final createsettingmonthlyincomecontroller = TextEditingController().obs;
  RxBool createsettingloading = false.obs;
  Future<void> createsetting() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt('userid');
      createsettingloading.value = true;
      await authRepo.createsetting(
          userid: userId,
          monthlyincome:
              createsettingmonthlyincomecontroller.value.text.toString(),
          // minbillamount: minbillamountcontroller.value.text.toString(),
          minbillamount: "0",
          maxbillamount:  maxbillamountcontroller .value.text.toString(),
          duedatelookaheaddays: duedatedays.value.toString(),
          fontsize: fontsize.value.toString(),
          autoclear: isChecksaveautoclearpaidzero.toString());

      createsettingloading.value = false;
    } finally {
      createsettingloading.value = false;
    }
  }

/////get setting data
  final Rx<GetSettingModel?> settingdata = Rx<GetSettingModel?>(null);
  var settingdataloading = false.obs;
  getsettingdata() async {
    try {
      settingdataloading(true);
      await authRepo.GetSettingdata().then((value) {
        settingdata.value = value;
        settingdataloading(false);
      });
    } catch (e) {
      settingdataloading(false);
    }
  }

  /////update setting api

  final updatesettingmonhtlyincomecontroller = TextEditingController().obs;
   final settingminbillamount = TextEditingController().obs;
   final settingmaxbillamount = TextEditingController().obs;
   
  RxBool updatesettingloading = false.obs;
  Future<void> updatesetting() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt('userid');
      updatesettingloading.value = true;
      await authRepo.updatesetting(
          userid: userId,
          monthlyincome: updatesettingmonhtlyincomecontroller.value.text.isEmpty
              ? settingdata.value?.data?.monthlyIncome.toString() ?? ""
              : updatesettingmonhtlyincomecontroller.value.text.toString(),
          // minbillamount: (settingminbillamount.value?.text.isEmpty ?? true)
          //     ? settingdata.value?.data?.minBillAmount.toString() ?? ""
          //     : settingminbillamount.value.text.toString(),
          minbillamount: "0",
          maxbillamount: (settingmaxbillamount.value?.text.isEmpty ?? true)
              ? settingdata.value?.data?.maxBillAmount.toString() ?? ""
              : settingmaxbillamount.value.text.toString(),
          duedatelookaheaddays: (settingduedatedays.value?.isEmpty ?? true)
              ? settingdata.value?.data?.dueDateLookAheadDays ?? ""
              : settingduedatedays.value.toString(),
          fontsize: (settingfontsize.value?.isEmpty ?? true)
              ? settingdata.value?.data?.fontSize ?? ""
              : settingfontsize.value.toString(),
          autoclear: isChecksaveautoclearpaidzero.toString());

      updatesettingloading.value = false;
    } finally {
      updatesettingloading.value = false;
    }
  }


///////logout
logout()async{
   final prefs = await SharedPreferences.getInstance();
                    prefs.remove('token');
                    prefs.remove('userid');
                     prefs.remove('settingid');
                    googleSignOut();
                    Get.offAllNamed(RouteConstants.kLoginScreen);
}
}
