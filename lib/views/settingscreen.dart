import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final settingformKey = GlobalKey<FormState>();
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
  Future<void> fetchsettingdata() async {
    await authenticatecontroller.getsettingdata();
    authenticatecontroller.isCheckedautoclearpaid.value =
        authenticatecontroller.settingdata.value?.data?.autoClear == 1;
    authenticatecontroller.toggleCheckboxisCheckedautoclearpaid(
        authenticatecontroller.isCheckedautoclearpaid.value);
  }

  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authenticatecontroller.updatesettingmonhtlyincomecontroller.value.clear();
    authenticatecontroller.settingminbillamount.value.clear();
    authenticatecontroller.settingmaxbillamount.value.clear();
    authenticatecontroller.settingduedatedays.value = null ;
    authenticatecontroller.settingfontsize.value = null ;
      fetchsettingdata();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: customEndDrawer(context),
      appBar: AppBar(
        centerTitle: true,
        title: Text("Settings",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16.sp)),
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
                    size: 16,
                  ),
                ),
              ),
            )),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
                onTap: () {
                  _scaffoldKey.currentState?.openEndDrawer();
                },
                child: Obx(
                  () => CircleAvatar(
                      backgroundColor: const Color(0xffFFD9AF),
                      radius: 18,
                      backgroundImage:
                          authenticatecontroller.uploadedprofileImage.value !=
                                  null
                              ? FileImage(authenticatecontroller
                                  .uploadedprofileImage.value!)
                              : const AssetImage("assets/images/profile.png")
                                  as ImageProvider),
                )),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 22, left: 22),
        child: SingleChildScrollView(
          child: Form(
              key: settingformKey,
              child: Obx(
                () => authenticatecontroller.settingdataloading.value
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 290),
                        child: Center(
                          child: customcircularlprogressindicator(),
                        ),
                      )
                    : authenticatecontroller.settingdata.value?.data == null || authenticatecontroller.settingdata.value == null
                        ? Padding(
                            padding: const EdgeInsets.symmetric(vertical: 290),
                            child: Center(
                              child: Text("No Setting Data"),
                            ),
                          )
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                  controller: authenticatecontroller
                                      .updatesettingmonhtlyincomecontroller
                                      .value,
                                  hinttext: authenticatecontroller.settingdata
                                      .value?.data?.monthlyIncome.toString(),
                                  // validationmessage:
                                  //     "Please enter monthly income",
                                  onChanged: (newvalue) {
                                    if (newvalue.isNotEmpty) {
                                      settingformKey.currentState!.validate();
                                    }
                                  }),
                              // SizedBox(
                              //   height: 2.h,
                              // ),
                              // customtextfieldtitles(
                              //   title: "Min Bill Amount",
                              //   textcolor: const Color(0xff1E1E1E),
                              // ),
                              // SizedBox(
                              //   height: 1.h,
                              // ),
                              //  customtextformfield(
                              //     controller: authenticatecontroller
                              //         .settingminbillamount.value
                              //         ,
                              //     hinttext: authenticatecontroller
                              //             .settingdata
                              //             .value
                              //             ?.data?.minBillAmount.toString(),
                              //     // validationmessage:
                              //     //     "Please enter min bill amount",
                              //     onChanged: (newvalue) {
                              //       if (newvalue.isNotEmpty) {
                              //         settingformKey.currentState!.validate();
                              //       }
                              //     }),
                              // Obx(
                              //   () => SizedBox(
                              //     height: 5.h,
                              //     child: DropdownButtonFormField<String>(
                              //       decoration: InputDecoration(
                              //         hintText: authenticatecontroller
                              //             .settingdata
                              //             .value
                              //             ?.data?.minBillAmount,
                              //         fillColor: Colors.black,
                              //         hintStyle: const TextStyle(
                              //           fontSize: 14,
                              //           color: Colors.grey,
                              //         ),
                              //         enabledBorder: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //           borderSide: const BorderSide(
                              //               color: Color(0xffDBDBDB)),
                              //         ),
                              //         focusedBorder: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //           borderSide: const BorderSide(
                              //               color: Color(0xffDBDBDB)),
                              //         ),
                              //         contentPadding: const EdgeInsets.all(8),
                              //         border: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //         ),
                              //       ),
                              //       value: authenticatecontroller
                              //           .settingminbillamount.value,
                              //       onChanged: (newValue) {
                              //         authenticatecontroller
                              //             .updatesettingminbillamount(newValue);
                              //       },
                              //       items: selectmonthlybilllamountlist
                              //           .map<DropdownMenuItem<String>>(
                              //               (billlist) {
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
                                  controller: authenticatecontroller
                                      .settingmaxbillamount.value
                                      ,
                                  hinttext: authenticatecontroller
                                          .settingdata
                                          .value
                                          ?.data?.maxBillAmount.toString(),
                                  // validationmessage:
                                  //     "Please enter max bill amount",
                                  onChanged: (newvalue) {
                                    if (newvalue.isNotEmpty) {
                                      settingformKey.currentState!.validate();
                                    }
                                  }),
                              // Obx(
                              //   () => SizedBox(
                              //     height: 5.h,
                              //     child: DropdownButtonFormField<String>(
                              //       decoration: InputDecoration(
                              //         hintText: authenticatecontroller
                              //             .settingdata
                              //             .value
                              //             ?.data
                              //             ?.maxBillAmount,
                              //         fillColor: Colors.black,
                              //         hintStyle: const TextStyle(
                              //           fontSize: 14,
                              //           color: Colors.grey,
                              //         ),
                              //         enabledBorder: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //           borderSide: const BorderSide(
                              //               color: Color(0xffDBDBDB)),
                              //         ),
                              //         focusedBorder: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //           borderSide: const BorderSide(
                              //               color: Color(0xffDBDBDB)),
                              //         ),
                              //         contentPadding: const EdgeInsets.all(8),
                              //         border: OutlineInputBorder(
                              //           borderRadius: BorderRadius.circular(8),
                              //         ),
                              //       ),
                              //       value: authenticatecontroller
                              //           .settingmaxbillamount.value,
                              //       onChanged: (newValue) {
                              //         authenticatecontroller
                              //             .updatesettingmaxbillamount(newValue);
                              //       },
                              //       items: selectmonthlybilllamountlist
                              //           .map<DropdownMenuItem<String>>(
                              //               (billlist) {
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
                              SizedBox(
                                height: 5.h,
                                child: DropdownButtonFormField<String>(
                                  decoration: InputDecoration(
                                    hintText: authenticatecontroller
                                        .settingdata
                                        .value
                                        ?.data
                                        
                                        ?.dueDateLookAheadDays,
                                    fillColor: Colors.black,
                                    hintStyle: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: Color(0xffDBDBDB)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: Color(0xffDBDBDB)),
                                    ),
                                    contentPadding: const EdgeInsets.all(8),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  value: authenticatecontroller
                                      .settingduedatedays.value,
                                  onChanged: (newValue) {
                                    authenticatecontroller
                                        .updatesettingduedatedays(newValue);
                                  },
                                  items: dayofmonthduelist
                                      .map<DropdownMenuItem<String>>(
                                          (billlist) {
                                    return DropdownMenuItem<String>(
                                      value: billlist
                                          .toString(), // Assuming your Bill List has an 'id' property
                                      child: Text(billlist
                                          .toString()), // Assuming your Bill List has a 'name' property
                                    );
                                  }).toList(),
                                ),
                              ),
                              SizedBox(
                                height: 2.h,
                              ),
                              customtextfieldtitles(
                                  title: "Font Size",
                                  textcolor: const Color(0xff1E1E1E)),
                              SizedBox(
                                height: 1.h,
                              ),
                              Obx(
                                () => SizedBox(
                                  height: 5.h,
                                  child: DropdownButtonFormField<String>(
                                    decoration: InputDecoration(
                                      hintText: authenticatecontroller
                                          .settingdata
                                          .value
                                          ?.data
                                        
                                          ?.fontSize,
                                      fillColor: Colors.black,
                                      hintStyle: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Color(0xffDBDBDB)),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Color(0xffDBDBDB)),
                                      ),
                                      contentPadding: const EdgeInsets.all(8),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    value: authenticatecontroller
                                        .settingfontsize.value,
                                    onChanged: (newValue) {
                                      authenticatecontroller
                                          .updatesettingfontsize(newValue);
                                    },
                                    items: fontsizelist
                                        .map<DropdownMenuItem<String>>(
                                            (billlist) {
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
                                              color: const Color(0xffF45E08),
                                              width: 0.3.w),
                                          value: authenticatecontroller
                                              .isCheckedautoclearpaid.value,
                                          onChanged: authenticatecontroller
                                              .toggleCheckboxisCheckedautoclearpaid,
                                          materialTapTargetSize:
                                              MaterialTapTargetSize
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
                                    style: TextStyle(
                                        color: Color(0xffADADAD), fontSize: 12),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 4.h,
                              ),
                              Obx(
                                () => authenticatecontroller
                                        .updatesettingloading.value
                                    ? Center(
                                        child:
                                            customcircularlprogressindicator())
                                    : custombutton(() {
                                        authenticatecontroller.updatesetting().then((value) => authenticatecontroller.getsettingdata());
                                      }, "Save"),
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
        ),
      ),
    );
  }
}
