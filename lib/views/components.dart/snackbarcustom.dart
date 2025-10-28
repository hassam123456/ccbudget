import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

///success snackbar
void customSuccessSnackbar({required String message}) {
  Get.snackbar(
    "",
    "",
    titleText: const SizedBox.shrink(),
    messageText: Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "Congratulation! ",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xffF45E08),
            ),
          ),
          TextSpan(
            text: message,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xffF45E08),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    ),
    backgroundColor: const Color(0xff000000).withOpacity(0.6),
    borderRadius: 10,
    margin: const EdgeInsets.all(10),
  );
}

///error snackbar
void customErrorSnackbar({required String message}) {
  Get.snackbar(
    "",
    "",
    titleText: const SizedBox.shrink(),
    messageText: Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "Error! ",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xffF45E08),
            ),
          ),
          TextSpan(
            text: message,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xffF45E08),
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    ),
    backgroundColor: const Color(0xff000000).withOpacity(0.6),
    borderRadius: 10,
    margin: const EdgeInsets.all(10),
  );
}
