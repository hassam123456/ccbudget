import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final signupformKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    authenticatecontroller.signupfirstnamecontroller.value.clear();
    authenticatecontroller.signupemailcontroller.value.clear();
    authenticatecontroller.signuppasswordcontroller.value.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(right: 22, left: 22, bottom: 10),
        child: SingleChildScrollView(
          child: Form(
            key: signupformKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Center(
                    child: Image.asset("assets/images/logo.png",
                        height: 10.h, width: 50.w)),
                SizedBox(
                  height: 5.h,
                ),
                const Text(
                  "Sign Up",
                  style: TextStyle(
                      color: Color(0xffF56818),
                      fontSize: 24,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 2.h,
                ),
                customtextfieldtitles(
                  title: "First Name",
                  textcolor: const Color(0xff868686),
                ),
                SizedBox(
                  height: 1.h,
                ),
                customtextformfield(
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        signupformKey.currentState!.validate();
                      }
                    },
                    hinttext: "Enter Your First Name",
                    controller:
                        authenticatecontroller.signupfirstnamecontroller.value,
                    validationmessage: "Please enter first name"),
                SizedBox(
                  height: 1.h,
                ),
                customtextfieldtitles(
                    title: "Email", textcolor: const Color(0xff868686)),
                SizedBox(
                  height: 1.h,
                ),
                SizedBox(
                  // height: 5.h,
                  child: TextFormField(
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        signupformKey.currentState!.validate();
                      }
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email address';
                      }
                      final RegExp regex =
                          RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!regex.hasMatch(value)) {
                        return 'Please enter a valid email address';
                      }
                      return null;
                    },
                    controller:
                        authenticatecontroller.signupemailcontroller.value,
                    decoration: InputDecoration(
                        contentPadding: const EdgeInsets.all(8),
                        border: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffE0E0E0)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffE0E0E0)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffE0E0E0)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        fillColor: Colors.white,
                        hintText: "example@example.com",
                        hintStyle: const TextStyle(color: Color(0xff828282))),
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                customtextfieldtitles(
                    title: "Password", textcolor: const Color(0xff868686)),
                SizedBox(
                  height: 1.h,
                ),
                Obx(
                  () => SizedBox(
                    // height: 5.h,
                    child: TextFormField(
                      onChanged: (value) {
                        if (signupformKey.currentState!.validate()) {}
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters long';
                        }
                        final RegExp regex =
                            RegExp(r'^(?=.*[A-Z])(?=.*\d).{6,}$');
                        if (!regex.hasMatch(value)) {
                          return 'Password must contain at least one uppercase letter and one digit';
                        }
                        return null;
                      },
                      controller:
                          authenticatecontroller.signuppasswordcontroller.value,
                      obscureText:
                          !authenticatecontroller.isPasswordVisible.value,
                      decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(8),
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xffE0E0E0)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xffE0E0E0)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Color(0xffE0E0E0)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          fillColor: Colors.white,
                          hintText: "Password",
                          suffixIcon: IconButton(
                            icon: Icon(
                              authenticatecontroller.isPasswordVisible.value
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: const Color(0xffADADAD),
                            ),
                            onPressed:
                                authenticatecontroller.togglePasswordVisibility,
                          ),
                          hintStyle: const TextStyle(color: Color(0xff828282))),
                    ),
                  ),
                ),
                SizedBox(
                  height: 1.h,
                ),
                SizedBox(
                  height: 2.h,
                ),
                Obx(
                  () => authenticatecontroller.signuploading.value
                      ? Center(child: customcircularlprogressindicator())
                      : custombutton(() {
                          if (signupformKey.currentState!.validate()) {
                            authenticatecontroller.signup();
                          }
                          ;
                        }, "Submit"),
                ),
                SizedBox(
                  height: 3.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already Registered? ",
                      style: TextStyle(color: Color(0xff828282), fontSize: 13),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.offAllNamed(RouteConstants.kLoginScreen);
                        },
                        child: const GradientText(
                          "Login",
                          gradient: constantTextGradient,
                          style: TextStyle(
                              color: Color(
                                0xff828282,
                              ),
                              fontWeight: FontWeight.w400,
                              fontSize: 13),
                        )),
                  ],
                ),
                SizedBox(
                  height: 3.h,
                ),
                Obx(() => authenticatecontroller.socialloginloading.value ?
                Center(child: customcircularlprogressindicator(),) : GestureDetector(
                  onTap: () {
                    // customErrorSnackbar(message: "Coming Soon");
                    authenticatecontroller.googleSignIn();
                  },
                  child: Container(
                    width: Get.width,
                    height: 5.h,
                    decoration: BoxDecoration(
                        border: constantBoxBorder(),
                        color: const Color(0xffFBFCFB),
                        borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/Google.png',
                          scale: 3,
                        ),
                        SizedBox(
                          width: 2.w,
                        ),
                        const Text(
                          "Continue with Google ",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Color(
                                0xff868686,
                              ),
                              fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),)
                // SizedBox(
                //   height: 1.5.h,
                // ),
                // GestureDetector(
                //   onTap: () {
                //     customErrorSnackbar(message: "Coming Soon");
                //   },
                //   child: Container(
                //     width: Get.width,
                //     height: 5.h,
                //     decoration: BoxDecoration(
                //         border: constantBoxBorder(),
                //         color: const Color(0xffFBFCFB),
                //         borderRadius: BorderRadius.circular(8)),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         SizedBox(
                //           width: 4.w,
                //         ),
                //         Image.asset(
                //           'assets/images/facebook.png',
                //           scale: 4,
                //         ),
                //         SizedBox(
                //           width: 2.w,
                //         ),
                //         const Text(
                //           "Continue with Facebook",
                //           style: TextStyle(
                //               fontWeight: FontWeight.w400,
                //               color: Color(0xff868686),
                //               fontSize: 12),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
