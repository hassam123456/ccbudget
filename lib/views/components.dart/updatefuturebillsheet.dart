import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/capitalLetter.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/formatdate.dart';
import 'package:cc_budget/views/components.dart/nodatatext.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

Padding updatefuturesheet(BuildContext context) {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));

  ///select monthly date
  void selectfuturebilldueDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime nextMonth = DateTime(currentDate.year, currentDate.month + 1, 1);
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: nextMonth,
      firstDate: nextMonth,
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      homecontroller.updateFutureBillDueDate(pickedDate);
    }
  }

  return Padding(
    padding: const EdgeInsets.only(right: 20, left: 20, bottom: 20),
    child: SingleChildScrollView(
        child: Obx(
      () => homecontroller.getbillbyidloading.value
          ? Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: customcircularlprogressindicator(),
              ),
            )
          : homecontroller.getbillbyid.value == null ||
                  homecontroller.getbillbyid.value?.data == null
              ? nodatatext("No Bill Data")
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 0.4.h,
                    ),
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(12)),
                        width: 30.w,
                        height: 0.6.h,
                      ),
                    ),
                    const Center(
                        child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'Update Future Bill',
                        style: TextStyle(
                            color: Color(0xff0C0C0C),
                            fontWeight: FontWeight.w400),
                      ),
                    )),
                    SizedBox(
                      height: 3.h,
                    ),
                    customtextfieldtitles(
                        title: "Creditor", textcolor: const Color(0xff1E1E1E)),
                    SizedBox(
                      height: 1.h,
                    ),
                    customtextformfield(
                        controller: homecontroller.upfuturenamecontroller.value,
                        validationmessage: "Enter Creditor Name",
                        hinttext: toCamelCase(homecontroller
                                .getbillbyid.value?.data?.creditorName
                                .toString() ??
                            "Creditor Name")),
                    SizedBox(
                      height: 2.h,
                    ),
                    customtextfieldtitles(
                        title: "Amount Due",
                        textcolor: const Color(0xff1E1E1E)),
                    SizedBox(
                      height: 1.h,
                    ),
                    customtextformfield(
                        controller:
                            homecontroller.upfutureamountduecontroller.value,
                        validationmessage: "Enter Amount Due",
                        hinttext: homecontroller
                                .getbillbyid.value?.data?.amountDue
                                .toString() ??
                            "\$0.00"),
                    SizedBox(
                      height: 2.h,
                    ),
                    customtextfieldtitles(
                        title: "Description",
                        textcolor: const Color(0xff1E1E1E)),
                    SizedBox(
                      height: 1.h,
                    ),
                    customtextformfield(
                        controller:
                            homecontroller.upfuturedescriptioncontroller.value,
                        validationmessage: "Enter Description ",
                        hinttext: toCamelCase(homecontroller
                                .getbillbyid.value?.data?.description
                                .toString() ??
                            "Description")),
                    SizedBox(
                      height: 2.h,
                    ),
                    customtextfieldtitles(
                        title: "Bill Due Date",
                        textcolor: const Color(0xff1E1E1E)),
                    SizedBox(
                      height: 1.h,
                    ),
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          selectfuturebilldueDate(context);
                        },
                        child: SizedBox(
                          height: 5.h,
                          child: TextFormField(
                            enabled: false,
                            decoration: InputDecoration(
                                contentPadding: const EdgeInsets.all(8),
                                disabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                      color: Color(0xffE0E0E0)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                fillColor: Colors.white,
                                hintText: homecontroller
                                            .updatefuturebillduedate.value ==
                                        null
                                    ? customformatDate(homecontroller
                                            .getbillbyid.value?.data?.dueDate
                                            .toString() ??
                                        "Select Bill Due Date")
                                    : homecontroller
                                        .updatefuturebillduedate.value,
                                hintStyle:
                                    const TextStyle(color: Color(0xff828282))),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        homecontroller.updateCheckboxisCheckedfutureautopay(
                            !homecontroller.updateisCheckedfutureautopay.value);
                      },
                      child: Row(
                        children: [
                          Obx(
                            () => Transform.scale(
                              scale: 1.0,
                              child: SizedBox(
                                width: 7.w,
                                height: 4.h,
                                child: Checkbox(
                                  activeColor: const Color(0xffF45E08),
                                  side: BorderSide(
                                      color: const Color(0xffF45E08),
                                      width: 0.3.w),
                                  value: homecontroller
                                      .updateisCheckedfutureautopay.value,
                                  onChanged: homecontroller
                                      .updateCheckboxisCheckedfutureautopay,
                                  materialTapTargetSize: MaterialTapTargetSize
                                      .shrinkWrap, // Shrinks tap target size
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 1.w,
                          ),
                          const Text(
                            "Auto Pay",
                            style: TextStyle(
                                color: Color(0xffADADAD), fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 3.h,
                    ),
                    Obx(
                      () => homecontroller.updatebillloading.value
                          ? Center(
                              child: customcircularlprogressindicator(),
                            )
                          : custombutton(() {
                                                                      homecontroller
                                  .updateBill(
                                      billid: homecontroller.getbillbyid.value?.data?.id.toString() ??
                                          "",
                                      upcreaditorname: homecontroller
                                              .upfuturenamecontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data
                                                  ?.creditorName
                                                  .toString() ??
                                              ""
                                          : homecontroller
                                              .upfuturenamecontroller
                                              .value
                                              .text
                                              .toString(),
                                      upamount: homecontroller
                                              .upfutureamountduecontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data?.amountDue.toString() ??
                                              ""
                                          : homecontroller
                                              .upfutureamountduecontroller
                                              .value
                                              .text
                                              .toString(),
                                      description: homecontroller
                                              .upfuturedescriptioncontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data?.description.toString() ??
                                              ""
                                          : homecontroller.upfuturedescriptioncontroller.value.text.toString(),
                                      type: "F",
                                      autopay: homecontroller.updateisCheckedfutureautopay.value == true ? "1" : "0",
                                      duedate: homecontroller.updatefuturebillduedate.value?.isEmpty ?? true ?
                                       homecontroller.getbillbyid.value?.data?.dueDate.toString() ?? "" : 
                                       homecontroller.updatefuturebillduedate.value.toString())
                                  .then((value) => homecontroller.getTableBills(
                                    month: authenticatecontroller.monthName, 
                                    year: authenticatecontroller.selectedDatetable.value.year.toString()));

                            }, "Update"),
                    ),
                    SizedBox(
                      height: 2.h,
                    ),
                    customcncelbutton(() {
                      Get.back();
                    }, "Cancel")
                  ],
                ),
    )),
  );
}
