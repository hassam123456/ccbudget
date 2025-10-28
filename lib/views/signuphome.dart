
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SignupHomeScreen extends StatefulWidget {
  const SignupHomeScreen({super.key});

  @override
  State<SignupHomeScreen> createState() => _SignupHomeScreenState();
}

class _SignupHomeScreenState extends State<SignupHomeScreen> {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final signuphomeformKey = GlobalKey<FormState>();
  ////minbill amount list
  final List<String> dayofmonthduelist = [
  "3",
    "4",
    "5",
    "6",
    "7",
  ];

  ////fontsize
  final List<String> fontsizelist = [
    "8",
    "9",
    "10",
    "11",
    "12",
  ];
  ////minbill amount list
  final List<String> selectmonthlybilllamountlist = [
    "100",
    "200",
    "300",
    "400",
    "500",
    "600",
    "700",
    "800",
    "900",
    "1000"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: customEndDrawer(context),
     
      appBar: customappbar(_scaffoldKey),
      body: Padding(
        padding: const EdgeInsets.only(right: 22, left: 22),
        child: SingleChildScrollView(
          child: Form(
            key: signuphomeformKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 3.h,
                ),
                const Center(
                    child: Text(
                  "Welcome to ccBudget",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
                )),
                SizedBox(
                  height: 3.h,
                ),
                customtextfieldtitles(
                    title: "Monthly Income",
                    textcolor: const Color(0xff1E1E1E)),
                SizedBox(
                  height: 1.h,
                ),
                customtextformfield(
                  controller: authenticatecontroller.createsettingmonthlyincomecontroller.value,
                    hinttext: "\$0.00",
                    validationmessage: "Please enter monthly income",
                    onChanged: (newvalue) {
                      if (newvalue.isNotEmpty) {
                        signuphomeformKey.currentState!.validate();
                      }
                    }),
                // SizedBox(
                //   height: 2.h,
                // ),
                // customtextfieldtitles(
                //     title: "Min Bill Amount",
                //     textcolor: const Color(0xff1E1E1E)),
                // SizedBox(
                //   height: 1.h,
                // ),
                // customtextformfield(
                //   controller: authenticatecontroller.minbillamountcontroller.value,
                //     hinttext: 'Enter Min Bill Amount',
                //     validationmessage: "Please enter Min Bill Amount",
                //     onChanged: (newvalue) {
                //       if (newvalue.isNotEmpty) {
                //         signuphomeformKey.currentState!.validate();
                //       }
                //     }),
                // Obx(
                //   () => SizedBox(
                //     // height: 5.h,
                //     child: DropdownButtonFormField<String>(
                //       validator: (account) {
                //         if (account == null || account.isEmpty) {
                //           return "Please Select Min Bill Amount";
                //         } else {
                //           return null;
                //         }
                //       },
                //       decoration: InputDecoration(
                //         hintText: 'Select you Min Bill Amount',
                //         fillColor: Colors.black,
                //         hintStyle: const TextStyle(
                //           fontSize: 14,
                //           color: Colors.grey,
                //         ),
                //         enabledBorder: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //           borderSide:
                //               const BorderSide(color: Color(0xffDBDBDB)),
                //         ),
                //         focusedBorder: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //           borderSide:
                //               const BorderSide(color: Color(0xffDBDBDB)),
                //         ),
                //         contentPadding: const EdgeInsets.all(8),
                //         border: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //         ),
                //       ),
                //       value: authenticatecontroller.minbillamount.value,
                //       onChanged: (newValue) {
                //         authenticatecontroller.updateminbillamount(newValue);
                      
                //         if (newValue!.isNotEmpty) {
                //           signuphomeformKey.currentState!.validate();
                //         }
                //       },
                //       items: selectmonthlybilllamountlist
                //           .map<DropdownMenuItem<String>>((billlist) {
                //         return DropdownMenuItem<String>(
                //           value: billlist
                //               .toString(), // Assuming your Bill List has an 'id' property
                //           child: Text(billlist
                //               .toString()), // Assuming your Bill List has a 'name' property
                //         );
                //       }).toList(),
                //     ),
                //   ),
                // ),
                SizedBox(
                  height: 2.h,
                ),
                customtextfieldtitles(
                    title: "Max Bill Amount",
                    textcolor: const Color(0xff1E1E1E)),
                SizedBox(
                  height: 1.h,
                ),
                customtextformfield(
                  controller: authenticatecontroller.maxbillamountcontroller.value,
                    hinttext: 'Enter Max Bill Amount',
                    validationmessage: "Please enter Max Bill Amount",
                    onChanged: (newvalue) {
                      if (newvalue.isNotEmpty) {
                        signuphomeformKey.currentState!.validate();
                      }
                    }),
                // Obx(
                //   () => SizedBox(
                //     // height: 5.h,
                //     child: DropdownButtonFormField<String>(
                //       validator: (account) {
                //         if (account == null || account.isEmpty) {
                //           return "Please Select Max Bill Amount";
                //         } else {
                //           return null;
                //         }
                //       },
                //       decoration: InputDecoration(
                //         hintText: 'Select you Max Bill Amount',
                //         fillColor: Colors.black,
                //         hintStyle: const TextStyle(
                //           fontSize: 14,
                //           color: Colors.grey,
                //         ),
                //         enabledBorder: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //           borderSide:
                //               const BorderSide(color: Color(0xffDBDBDB)),
                //         ),
                //         focusedBorder: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //           borderSide:
                //               const BorderSide(color: Color(0xffDBDBDB)),
                //         ),
                //         contentPadding: const EdgeInsets.all(8),
                //         border: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(8),
                //         ),
                //       ),
                //       value: authenticatecontroller.maxbillamount.value,
                //       onChanged: (newValue) {
                //         authenticatecontroller.updatemaxbillamount(newValue);
                //         if (newValue!.isNotEmpty) {
                //           signuphomeformKey.currentState!.validate();
                //         }
                //       },
                //       items: selectmonthlybilllamountlist
                //           .map<DropdownMenuItem<String>>((billlist) {
                //         return DropdownMenuItem<String>(
                //           value: billlist
                //               .toString(), // Assuming your Bill List has an 'id' property
                //           child: Text(billlist
                //               .toString()), // Assuming your Bill List has a 'name' property
                //         );
                //       }).toList(),
                //     ),
                //   ),
                // ),
                SizedBox(
                  height: 2.h,
                ),
                customtextfieldtitles(
                    title: "Due Date Look Ahead Days",
                    textcolor: const Color(0xff1E1E1E)),
                SizedBox(
                  height: 1.h,
                ),
                Obx(
                  () => SizedBox(
                    // height: 5.h,
                    child: DropdownButtonFormField<String>(
                      validator: (account) {
                        if (account == null || account.isEmpty) {
                          return "Please Select your days";
                        } else {
                          return null;
                        }
                      },
                      decoration: InputDecoration(
                        hintText: 'Select your days',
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
                      value: authenticatecontroller.duedatedays.value,
                      onChanged: (newValue) {
                        authenticatecontroller.updateduedatedays(newValue);
                        if (newValue!.isNotEmpty) {
                          signuphomeformKey.currentState!.validate();
                        }
                      },
                      items: dayofmonthduelist
                          .map<DropdownMenuItem<String>>((billlist) {
                        return DropdownMenuItem<String>(
                          value: billlist
                              .toString(), // Assuming your Bill List has an 'id' property
                          child: Text(billlist
                              .toString()), // Assuming your Bill List has a 'name' property
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SizedBox(
                  height: 2.h,
                ),
                customtextfieldtitles(
                    title: "Font Size", textcolor: const Color(0xff1E1E1E)),
                SizedBox(
                  height: 1.h,
                ),
                Obx(
                  () => SizedBox(
                    // height: 5.h,
                    child: DropdownButtonFormField<String>(
                      validator: (account) {
                        if (account == null || account.isEmpty) {
                          return "Please Select Font Size";
                        } else {
                          return null;
                        }
                      },
                      decoration: InputDecoration(
                        hintText: 'Select your font size',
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
                      value: authenticatecontroller.fontsize.value,
                      onChanged: (newValue) {
                        authenticatecontroller.updatefontsize(newValue);
                        if (newValue!.isNotEmpty) {
                          signuphomeformKey.currentState!.validate();
                        }
                      },
                      items: fontsizelist
                          .map<DropdownMenuItem<String>>((billlist) {
                        return DropdownMenuItem<String>(
                          value: billlist
                              .toString(), // Assuming your Bill List has an 'id' property
                          child: Text(billlist
                              .toString()), // Assuming your Bill List has a 'name' property
                        );
                      }).toList(),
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
                          width: 7.w,
                          height: 4.h,
                          child: Checkbox(
                            activeColor: const Color(0xffF45E08),
                            side: BorderSide(
                                color: const Color(0xffF45E08), width: 0.3.w),
                            value: authenticatecontroller
                                .isCheckedautoclearpaid.value,
                            onChanged: authenticatecontroller
                                .toggleCheckboxisCheckedautoclearpaid,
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
                      "Auto Clear Paid on 1st of Month",
                      style: TextStyle(color: Color(0xffADADAD), fontSize: 12),
                    ),
                  ],
                ),
                SizedBox(
                  height: 4.h,
                ),

                Obx(() => 
                authenticatecontroller.createsettingloading.value ? Center(child: customcircularlprogressindicator()) : custombutton(() {
                  if (signuphomeformKey.currentState!.validate()) {
                   authenticatecontroller.createsetting();
                  }
                }, "Save"),
                ),
                SizedBox(
                  height: 2.h,
                ),
                // customcncelbutton(() {
                //   Get.back();
                // }, "Cancel")
              ],
            ),
          ),
        ),
      ),
    );
  }
}
