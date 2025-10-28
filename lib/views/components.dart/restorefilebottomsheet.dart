import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

Padding restorefilebottomsheet(BuildContext context) {
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  return Padding(
    padding: const EdgeInsets.only(right: 12, left: 12, bottom: 20),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 0.4.h,
          ),
          Center(
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.black, borderRadius: BorderRadius.circular(12)),
              width: 30.w,
              height: 0.6.h,
            ),
          ),
          const Center(
              child: Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text(
              'Restore ccBudget Database',
              style: TextStyle(
                  color: Color(0xff0C0C0C), fontWeight: FontWeight.w400),
            ),
          )),
          SizedBox(
            height: 3.h,
          ),
         Obx(() => 
         homecontroller.restoredatabasesqlfile.value == null ?

          Center(
            child: GestureDetector(
              onTap: () {
                homecontroller.pickSQLFile();
              },
              child: Container(
                decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xffF45E08)),
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8)),
                width: Get.width,
                height: 7.h,
                child: Center(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/fileicon.png",
                      height: 3.5.h,
                      width: 6.w,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                    Text(
                      "Upload File",
                      style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w400,
                          color: const Color(0XFF868686)),
                    ),
                  ],
                )),
              ),
            ),
          ):
         Container(
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xffF45E08)),
                color: Colors.white,
                borderRadius: BorderRadius.circular(8)),
            width: Get.width,
            height: 4.h,
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 80.w,
                      child: Text(
                        homecontroller.selecteddatabasefilename?.value.toString() ?? "",
                        style: TextStyle(
                            overflow: TextOverflow.ellipsis,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w400,
                            color: const Color(0XFF868686)),
                      ),
                    ),
                    SizedBox(
                      width: 2.w,
                    ),
                     GestureDetector(
                      onTap: (){
                        homecontroller.restoredatabasesqlfile.value = null;
                        homecontroller.selecteddatabasefilename?.value = '';
                      },
                       child: Icon(
                        Icons.clear,
                        size: 18.sp,
                        color: const Color(0xffF45E08),
                                           ),
                     )
                  ],
                )),
          ),
         
         ),
          
          SizedBox(
            height: 3.h,
          ),
          Obx(
            () => homecontroller.restoredatabaseloading.value
                ? Center(
                    child: customcircularlprogressindicator(),
                  )
                :  
                
                custombutton(() {
                  homecontroller.restoredatabasesqlfile.value == null ? 
                
                customErrorSnackbar(message: "Please Select Database SQL File") : 
                    homecontroller.restoreDatabase();
                  }, "Upload"),
          ),
          SizedBox(
            height: 2.h,
          ),
          customcncelbutton(() {
            Get.back();
          }, "Cancel")
        ],
      ),
    ),
  );
}
