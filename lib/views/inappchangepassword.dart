
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class InAppChangePasswordScreen extends StatefulWidget {
  const InAppChangePasswordScreen({super.key});

  @override
  State<InAppChangePasswordScreen> createState() =>
      _InAppChangePasswordScreenState();
}

class _InAppChangePasswordScreenState extends State<InAppChangePasswordScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final changepassformKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    authenticatecontroller.inappoldpasswordcontroller.value.clear();
     authenticatecontroller.inappnewpasswordcontroller.value.clear();
      authenticatecontroller.inappconfirmpasswordcontroller.value.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Image.asset(
            "assets/images/logo.png",
            height: 20.h,
            width: 40.w,
          ),
          leading: Padding(
              padding: const EdgeInsets.only(left: 20),
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: const CircleAvatar(
                  backgroundColor: Color(0xffE8E8E8),
                  radius: 18,
                  child: Padding(
                    padding: EdgeInsets.only(left: 7),
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 20,
                    ),
                  ),
                ),
              )),
        ),
        body: Padding(
          padding:
              const EdgeInsets.only(top: 16, bottom: 16, right: 26, left: 26),
          child: Form(
            key: changepassformKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Change Password",
                    style:
                        TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 5.h,
                  ),
                  customtextfieldtitles(
                      title: "Old Password",
                      textcolor: const Color(0xff868686)),
                  SizedBox(
                    height: 1.h,
                  ),
                  Obx(
                    () => SizedBox(
                      child: TextFormField(
                        controller: authenticatecontroller.inappoldpasswordcontroller.value,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            changepassformKey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter old password';
                          }

                          return null;
                        },
                        // controller:
                        //     authenticatecontroller.newpasswordcontroller.value,
                        obscureText:
                            !authenticatecontroller.isoldpasswordVisible.value,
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
                            hintText: "Enter your old password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                authenticatecontroller
                                        .isoldpasswordVisible.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: const Color(0xffADADAD),
                              ),
                              onPressed:
                                  authenticatecontroller.oldPasswordVisibility,
                            ),
                            hintStyle:
                                const TextStyle(color: Color(0xff828282))),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  customtextfieldtitles(
                      title: "New password",
                      textcolor: const Color(0xff868686)),
                  SizedBox(
                    height: 1.h,
                  ),
                  Obx(
                    () => SizedBox(
                      // height: 5.h,
                      child: TextFormField(
                        controller: authenticatecontroller.inappnewpasswordcontroller.value,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            changepassformKey.currentState!.validate();
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter new password';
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
                        // controller:
                        //     authenticatecontroller.newpasswordcontroller.value,
                        obscureText: !authenticatecontroller
                            .ischangenewpasswordVisible.value,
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
                            hintText: "Enter your new password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                authenticatecontroller
                                        .ischangenewpasswordVisible.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: const Color(0xffADADAD),
                              ),
                              onPressed: authenticatecontroller
                                  .changenewPasswordVisibility,
                            ),
                            hintStyle:
                                const TextStyle(color: Color(0xff828282))),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  customtextfieldtitles(
                      title: "Confirm Password",
                      textcolor: const Color(0xff868686)),
                  SizedBox(
                    height: 1.h,
                  ),
                  Obx(
                    () => SizedBox(
                      child: TextFormField(
                        controller: authenticatecontroller.inappconfirmpasswordcontroller.value,
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            changepassformKey.currentState!.validate();
                          }
                        },
                        validator: (conpassword) {
                    if (conpassword !=
                        authenticatecontroller.inappnewpasswordcontroller.value.text) {
                      return "Password Does Not match";
                    }

                    return null;
                  },
                        // controller:
                        //     authenticatecontroller.newpasswordcontroller.value,
                        obscureText: !authenticatecontroller
                            .isconfirmpasswordVisible.value,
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
                            hintText: "Enter your confirm password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                authenticatecontroller
                                        .isconfirmpasswordVisible.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: const Color(0xffADADAD),
                              ),
                              onPressed: authenticatecontroller
                                  .confirmPasswordVisibility,
                            ),
                            hintStyle:
                                const TextStyle(color: Color(0xff828282))),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                 Obx(() => 
                 authenticatecontroller.inapchangepasswordloading.value ? Center(child: customcircularlprogressindicator(),) :  custombutton(() {
                   if (changepassformKey.currentState!.validate()){
                    authenticatecontroller.inapchangepassword();
                   }
                  }, "Change")
                 )
                ],
              ),
            ),
          ),
        ));
  }
}
