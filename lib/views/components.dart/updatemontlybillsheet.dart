import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/formatdate.dart';
import 'package:cc_budget/views/components.dart/nodatatext.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

Padding updatemonthlysheet(BuildContext context) {
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));

  ///select monthly date
  void selectmonthlybilldueDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime nextMonth =
        DateTime(currentDate.year, currentDate.month, currentDate.day);
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: nextMonth,
      firstDate: nextMonth,
      lastDate: DateTime(2101),
    );
    if (pickedDate != null) {
      homecontroller.updateMonthlyBillDueDate(pickedDate);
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
                        'Update Monthly Bill',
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
                        controller:
                            homecontroller.upmonthlynamecontroller.value,
                        validationmessage: "Enter Creditor Name",
                        hinttext: homecontroller
                                .getbillbyid.value?.data?.creditorName
                                .toString() ??
                            "Creditor Name"),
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
                        keyboardType: TextInputType.number,
                        controller:
                            homecontroller.upmonthlyamountduecontroller.value,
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
                            homecontroller.upmonthlydescriptioncontroller.value,
                        validationmessage: "Enter Description ",
                        hinttext: homecontroller
                                .getbillbyid.value?.data?.description
                                .toString() ??
                            "Description"),
                    SizedBox(
                      height: 2.h,
                    ),
                    customtextfieldtitles(
                        title: "Day of Month Due",
                        textcolor: const Color(0xff1E1E1E)),
                    SizedBox(
                      height: 1.h,
                    ),
                    SizedBox(
                      height: 5.h,
                      child: DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          hintText: homecontroller
                                      .updatemonthlybillduedate.value ==
                                  null
                              ? customdayofmonth(homecontroller
                                      .getbillbyid.value?.data?.dueDate
                                      .toString() ??
                                  "Select the day of month")
                              : homecontroller.updatemonthlybillduedate.value,
                          fillColor: Colors.black,
                          hintStyle: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xffDBDBDB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xffDBDBDB)),
                          ),
                          contentPadding: const EdgeInsets.all(8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        value: homecontroller.updatemonthlybilldueday.value,
                        onChanged: (newValue) {
                          homecontroller
                              .selectedupdatemonthlybilldueday(newValue);
                        },
                        items: List.generate(31, (index) {
                          String day = (index + 1).toString();
                          return DropdownMenuItem<String>(
                            value: day,
                            child: Text(day),
                          );
                        }).toList(),
                      ),
                    ),
                    // Obx(
                    //   () => GestureDetector(
                    //     onTap: () {
                    //       selectmonthlybilldueDate(context);
                    //     },
                    //     child: SizedBox(
                    //       height: 5.h,
                    //       child: TextFormField(
                    //         enabled: false,
                    //         decoration: InputDecoration(
                    //             contentPadding: const EdgeInsets.all(8),
                    //             disabledBorder: OutlineInputBorder(
                    //               borderSide: const BorderSide(
                    //                   color: Color(0xffE0E0E0)),
                    //               borderRadius: BorderRadius.circular(8),
                    //             ),
                    //             fillColor: Colors.white,
                    //             hintText: homecontroller
                    //                         .updatemonthlybillduedate.value ==
                    //                     null
                    //                 ? customformatDate(homecontroller
                    //                         .getbillbyid.value?.data?.dueDate
                    //                         .toString() ??
                    //                     "Select the day of month")
                    //                 : homecontroller
                    //                     .updatemonthlybillduedate.value,
                    //             hintStyle:
                    //                 const TextStyle(color: Color(0xff828282))),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(
                      height: 2.h,
                    ),
                    GestureDetector(
                      onTap: () {
                        homecontroller.updateCheckboxisCheckedmonthlyautopay(
                            !homecontroller
                                .updateisCheckedmonthlyautopay.value);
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
                                      .updateisCheckedmonthlyautopay.value,
                                  onChanged: homecontroller
                                      .updateCheckboxisCheckedmonthlyautopay,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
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
                                              .upmonthlynamecontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data
                                                  ?.creditorName
                                                  .toString() ??
                                              ""
                                          : homecontroller
                                              .upmonthlynamecontroller
                                              .value
                                              .text
                                              .toString(),
                                      upamount: homecontroller
                                              .upmonthlyamountduecontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data?.amountDue.toString() ??
                                              ""
                                          : homecontroller
                                              .upmonthlyamountduecontroller
                                              .value
                                              .text
                                              .toString(),
                                      description: homecontroller
                                              .upmonthlydescriptioncontroller
                                              .value
                                              .text
                                              .isEmpty
                                          ? homecontroller.getbillbyid.value?.data?.description.toString() ??
                                              ""
                                          : homecontroller.upmonthlydescriptioncontroller.value.text.toString(),
                                      type: "M",
                                      autopay: homecontroller.updateisCheckedmonthlyautopay.value == true ? "1" : "0",
                                      duedate: homecontroller.updatemonthlybillduedate.value?.isEmpty ?? true ? homecontroller.getbillbyid.value?.data?.dueDate.toString() ?? "" : homecontroller.updatemonthlybillduedate.value.toString())
                                  .then((value) => homecontroller.getTableBills(month: authenticatecontroller.monthName, year: authenticatecontroller.selectedDatetable.value.year.toString()));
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
