

import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
         final forgotpassformKey = GlobalKey<FormState>();

         @override
  void initState() {
    super.initState();
    authenticatecontroller.forgotpassemailcontroller.value.clear();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:AppBar(
        centerTitle: true,
        title: Image.asset(
          "assets/images/logo.png",
          height: 20.h,
          width: 40.w,
        ),
        leading:  Padding(
           padding: const EdgeInsets.only(left: 20),
            child: GestureDetector(
              onTap:(){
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
    )
    ,
    body:  Padding(
     padding: const  EdgeInsets.only(top: 16,bottom: 16,right: 26,left: 26),
      child: Form(
        key: forgotpassformKey,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Forgot Password",style: TextStyle(fontSize: 18.sp,fontWeight: FontWeight.bold),),
              Text("No Problem We have got your back",style: TextStyle(fontSize: 13.sp),),
            
            SizedBox(height: 8.h,),
              customtextfieldtitles(
                title: "Email", textcolor: const Color(0xff868686)),
            SizedBox(
              height: 1.h,
            ),
            customtextformfield(
               onChanged: (value) {
      if (value.isNotEmpty) {
        forgotpassformKey.currentState!.validate();
      }
    },
              validationmessage: "Please enter you email",
              hinttext: "example@example.com",controller: authenticatecontroller.forgotpassemailcontroller.value),
            SizedBox(
              height: 2.h,
            ),
          Obx(() => authenticatecontroller.forgotpasswordloading.value ? Center(child: customcircularlprogressindicator()) :   custombutton((){
              if(forgotpassformKey.currentState!.validate()){
                authenticatecontroller.forgotpassword();  
              }
              }, "Send Code"))
              
              
              ],),
      ),
    )
    
    );
  }
}