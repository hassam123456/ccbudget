import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class OtpForgotPasswordScreen extends StatefulWidget {
  final String? email; // New parameter

  OtpForgotPasswordScreen({
    Key? key,
    this.email,
  }) : super(key: key);

  @override
  State<OtpForgotPasswordScreen> createState() =>
      _OtpForgotPasswordScreenState();
}

class _OtpForgotPasswordScreenState extends State<OtpForgotPasswordScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));

  @override
  void initState() {
    super.initState();
    authenticatecontroller.otpcontroller.value.clear();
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
      body: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(top: 16, bottom: 16, right: 26, left: 26),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.04,
                ),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                        fontSize: 12, color: Colors.black), // Default style
                    children: <TextSpan>[
                      TextSpan(
                        text: 'We have sent ',
                      ),
                      TextSpan(
                        text: '6 digits',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(
                        text: ' Verification code on your email',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                SizedBox(
                  height: 1.h,
                ),
                Center(
                  child: Pinput(
                    length: 6,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the verification code';
                      }
                      return null;
                    },
                    defaultPinTheme: PinTheme(
                      width: 56,
                      height: 56,
                      textStyle: const TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.w600),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(.5),
                        border: Border.all(
                            color: const Color.fromRGBO(234, 239, 243, 1)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    controller: authenticatecontroller.otpcontroller.value,
                    pinputAutovalidateMode: PinputAutovalidateMode.disabled,
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('If you didn’t receive a code. '),
                      Obx(() =>
                          authenticatecontroller.forgotpasswordloading.value
                              ? SizedBox(
                                  height: 2.h,
                                  width: 4.w,
                                  child: customcircularlprogressindicator())
                              : GestureDetector(
                                  onTap: () async {
                                    authenticatecontroller.forgotpassword();
                                  },
                                  child: Text(
                                    'Resend Code',
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xffF45E08),
                                      decoration: TextDecoration.underline,
                                      decorationColor: const Color(0xffF45E08),
                                    ),
                                  ),
                                ))
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.03,
                ),
                Obx(() => authenticatecontroller.verifyotploading.value
                    ? Center(child: customcircularlprogressindicator())
                    : custombutton(() {
                        if (authenticatecontroller.otpcontroller.value.length <
                            6) {
                          customErrorSnackbar(
                              message: "Please enter 6 digits Code");
                        } else {
                          authenticatecontroller.verifyotp();
                        }
                      }, 'VERIFY'))
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OtpInput extends StatefulWidget {
  final TextEditingController controller;
  final bool autoFocus;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;

  OtpInput(this.controller, this.autoFocus, this.focusNode, this.nextFocusNode,
      {Key? key})
      : super(key: key);

  @override
  _OtpInputState createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: 60,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 3,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: TextField(
          focusNode: widget.focusNode,
          controller: widget.controller,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          cursorColor: Theme.of(context).primaryColor,
          decoration: InputDecoration(
            counterText: '',
            hintText: "",
            hintStyle: TextStyle(color: Colors.black, fontSize: 20.0),
            border: InputBorder.none,
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              FocusScope.of(context).requestFocus(widget.nextFocusNode);
            }
          },
        ),
      ),
    );
  }
}
