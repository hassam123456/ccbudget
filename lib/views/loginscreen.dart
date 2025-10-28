import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final loginformKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    authenticatecontroller.loginemailcontroller.value.clear();
    authenticatecontroller.loginpasswordcontroller.value.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(right: 22, left: 22),
        child: SingleChildScrollView(
          child: Form(
            key: loginformKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.h,
                ),
                Center(
                    child: Image.asset(
                  "assets/images/logo.png",
                  height: 10.h,
                  width: 50.w,
                )),
                SizedBox(
                  height: 5.h,
                ),
                const Text(
                  "Login",
                  style: TextStyle(
                      color: Color(0xffF56818),
                      fontSize: 24,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 2.h,
                ),
                customtextfieldtitles(
                    title: "Email", textcolor: const Color(0xff868686)),
                SizedBox(
                  height: 1.h,
                ),
                customtextformfield(
                    onChanged: (value) {
                      if (loginformKey.currentState!.validate()) {}
                    },
                    hinttext: "example@example.com",
                    validationmessage: "Please enter email",
                    controller:
                        authenticatecontroller.loginemailcontroller.value),
                SizedBox(
                  height: 2.h,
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
                        if (loginformKey.currentState!.validate()) {}
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Please enter password";
                        }

                        return null;
                      },
                      controller:
                          authenticatecontroller.loginpasswordcontroller.value,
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
                Row(
                  children: [
                    Obx(
                      () => Transform.scale(
                        scale: 1.0,
                        child: SizedBox(
                          width: 24.0,
                          height: 24.0,
                          child: Checkbox(
                            activeColor: const Color(0xffF45E08),
                            side: BorderSide(
                                color: const Color(0xffF45E08), width: 0.3.w),
                            value: authenticatecontroller.isChecked.value,
                            onChanged: authenticatecontroller.toggleCheckbox,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 1.w),
                    const Text(
                      "Remember me",
                      style: TextStyle(color: Color(0xffADADAD), fontSize: 12),
                    ),
                    const Spacer(),
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(RouteConstants.kforgotpasswrodscreen);
                        },
                        child: const Text(
                          "Forgot password?",
                          style:
                              TextStyle(color: Color(0xffF45E08), fontSize: 12),
                        ))
                  ],
                ),
                SizedBox(
                  height: 2.h,
                ),
                Obx(
                  () => authenticatecontroller.loginloading.value
                      ? Center(child: customcircularlprogressindicator())
                      : custombutton(() {
                          if (loginformKey.currentState!.validate()) {
                            authenticatecontroller.login();
                          }
                        }, "Login"),
                ),
                SizedBox(
                  height: 3.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      " Not registered? ",
                      style: TextStyle(color: Color(0xff828282), fontSize: 13),
                    ),
                    GestureDetector(
                        onTap: () {
                          Get.toNamed(RouteConstants.ksignupScreen);
                        },
                        child: const GradientText(
                          "Sign up",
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 38.w,
                      height: 0.2.h,
                      color: const Color(0xffF45E08),
                    ),
                    const Text(
                      "    or    ",
                      style: TextStyle(color: Color(0xffF45E08), fontSize: 13),
                    ),
                    Container(
                      width: 38.w,
                      height: 0.2.h,
                      color: const Color(0xffF45E08),
                    )
                  ],
                ),
                SizedBox(
                  height: 2.h,
                ),
                Obx(
                  () => authenticatecontroller.socialloginloading.value
                      ? Center(
                          child: customcircularlprogressindicator(),
                        )
                      : GestureDetector(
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
                        ),
                )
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

// AlertDialog forgotpasswordbottomsheet() {
//   return AlertDialog(
  
//     content:   Row(
//     mainAxisAlignment: MainAxisAlignment.spaceBetween, 
//     children: [
// const Text(
//         'Forgot password?',
//         style: TextStyle(fontWeight: FontWeight.bold),
//       ),

//       GestureDetector(
//         onTap: (){
//           Get.back();
//         },
//         child: const Icon(Icons.clear))
    
//     ],
//   ),
//     actions: <Widget>[
//       Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [customtextfieldtitles(
//             title: "Email", textcolor: const Color(0xff1E1E1E)),
//         SizedBox(
//           height: 1.h,
//         ),
//         customtextformfield(hinttext: "Enter your email"),
//         SizedBox(
//           height: 2.h,
//         ),
//         custombutton((){}, "Submit")],)
//     ],
//   );
// }
