import 'dart:io';

import 'package:cc_budget/constants/routeconstants.dart';
import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/capitalLetter.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/restorefilebottomsheet.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.gradient,
    this.style,
  });

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style),
    );
  }
}

//////custom drawer
Drawer customdrawer() {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  return Drawer(
      child: Obx(
    () => ListView(
      children: [
        const ListTile(
          title: Center(
              child: Text(
            "Settings",
            style: TextStyle(fontWeight: FontWeight.w500),
          )),
        ),
        ListTile(
          title: Text(
            "Backup ccBudget Database",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
          ),
        ),
        ListTile(
          title: Text(
            "Restore ccBudget Database",
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
          ),
        ),
        GestureDetector(
          onTap: () {
            Get.toNamed(RouteConstants.kinappchangepassword);
          },
          child: ListTile(
            title: Text(
              "Change Password",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
            ),
          ),
        ),
        InkWell(
          onTap: () {
            authenticatecontroller.drawersettingmenubuttons();
          },
          child: ListTile(
            trailing: authenticatecontroller.drawersetingmenu.value
                ? const Icon(Icons.keyboard_arrow_up)
                : const Icon(Icons.keyboard_arrow_down),
            title: Text(
              "Settings",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
            ),
          ),
        ),
        if (authenticatecontroller.drawersetingmenu.value)
          Padding(
            padding: const EdgeInsets.only(left: 38),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.circle, size: 12.sp),
                    SizedBox(width: 2.w),
                    InkWell(
                      onTap: () {
                        Get.toNamed(RouteConstants.kccbudgetguidescreen);
                      },
                      child: Text(
                        "ccBudget Guide",
                        style: TextStyle(
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 2.h,
                ),
                Row(
                  children: [
                    Icon(Icons.circle, size: 12.sp),
                    SizedBox(width: 2.w),
                    InkWell(
                      onTap: () async {
                        await authenticatecontroller.getsettingdata();
                        Get.toNamed(RouteConstants.ksettingscreen);
                      },
                      child: Text(
                        "Settings",
                        style: TextStyle(
                          fontSize: 15.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
      ],
    ),
  ));
}

////profile end drawer
Widget customEndDrawer(context) {
  final authcontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  Future<void> uploadprofileimage() async {
    final picker = ImagePicker();
    final pickedImage = await showDialog<ImageSource>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Select Image Source"),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                GestureDetector(
                  child: const Text("Gallery"),
                  onTap: () {
                    Navigator.of(context).pop(ImageSource.gallery);
                  },
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  child: const Text("Camera"),
                  onTap: () {
                    Navigator.of(context).pop(ImageSource.camera);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
    if (pickedImage != null) {
      final pickedFile = await picker.pickImage(source: pickedImage);
      if (pickedFile != null) {
        authcontroller.setprofileImage(File(pickedFile.path));
      }
    }
  }

  return Drawer(
    child: ListView(
      children: <Widget>[
        Padding(
            padding: const EdgeInsets.all(12),
            child: Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      // uploadprofileimage();
                    },
                    child: CircleAvatar(
                        backgroundColor: const Color(0xffFFD9AF),
                        radius: 60,
                        backgroundImage:
                            authcontroller.uploadedprofileImage.value != null
                                ? FileImage(
                                    authcontroller.uploadedprofileImage.value!)
                                : const AssetImage("assets/images/profile.png")
                                    as ImageProvider),
                  ),
                  SizedBox(
                    height: 1.h,
                  ),
                  Text(
                    toCamelCase(homecontroller.getprofiledata.value?.data?.name
                            .toString() ??
                        "USER NAME"),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                      homecontroller.getprofiledata.value?.data?.email
                              .toString() ??
                          "email@email.com",
                      style: TextStyle(
                          fontSize: 14.sp, color: const Color(0xff868686))),
                  const Divider(),
                  Obx(
                    () => homecontroller.backupdatabaseloading.value
                        ? Center(
                            child: customcircularlprogressindicator(),
                          )
                        : ListTile(
                            onTap: () {
                              homecontroller.backupDatabase();
                            },
                            title: Text(
                              "Backup ccBudget Database",
                              style: TextStyle(
                                  fontWeight: FontWeight.w500, fontSize: 15.sp),
                            ),
                          ),
                  ),
                  GestureDetector(
                    onTap: () {
                      homecontroller.restoredatabasesqlfile.value = null;
                      homecontroller.selecteddatabasefilename?.value = '';
                      showModalBottomSheet(
                          context: context,
                          builder: (BuildContext context) {
                            return restorefilebottomsheet(context);
                          });
                    },
                    child: ListTile(
                      title: Text(
                        "Restore ccBudget Database",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 15.sp),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(RouteConstants.kinappchangepassword);
                    },
                    child: ListTile(
                      title: Text(
                        "Change Password",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 15.sp),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      authcontroller.drawersettingmenubuttons();
                    },
                    child: ListTile(
                      trailing: authcontroller.drawersetingmenu.value
                          ? const Icon(Icons.keyboard_arrow_up)
                          : const Icon(Icons.keyboard_arrow_down),
                      title: Text(
                        "Settings",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 15.sp),
                      ),
                    ),
                  ),
                  if (authcontroller.drawersetingmenu.value)
                    Padding(
                      padding: const EdgeInsets.only(left: 38),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.circle, size: 12.sp),
                              SizedBox(width: 2.w),
                              InkWell(
                                onTap: () {
                                  Get.toNamed(
                                      RouteConstants.kccbudgetguidescreen);
                                },
                                child: Text(
                                  "ccBudget Guide",
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 2.h,
                          ),
                          Row(
                            children: [
                              Icon(Icons.circle, size: 12.sp),
                              SizedBox(width: 2.w),
                              InkWell(
                                onTap: () {
                                  Get.toNamed(RouteConstants.ksettingscreen);
                                },
                                child: Text(
                                  "Settings",
                                  style: TextStyle(
                                    fontSize: 15.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  SizedBox(
                    height: 30.h,
                  ),
                  custombutton(() async {
                    authcontroller.logout();
                  }, "Logout")
                ],
              ),
            ))
      ],
    ),
  );
}

////////////////custom App Bar
AppBar customappbar(GlobalKey<ScaffoldState> scaffoldKey) {
  final authcontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  return AppBar(
    centerTitle: true,
    title: Image.asset(
      "assets/images/logo.png",
      height: 20.h,
      width: 40.w,
    ),

    // leading: Padding(
    //   padding: const EdgeInsets.only(left: 5),
    //   child: Builder(
    //     builder: (BuildContext context) {
    //       return IconButton(
    //         icon: const CircleAvatar(
    //           radius: 18,
    //           backgroundImage: AssetImage(
    //             "assets/images/drawer.png",
    //           ),
    //         ),
    //         onPressed: () {
    //           Scaffold.of(context).openDrawer();
    //         },
    //       );
    //     },
    //   ),
    // ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 8),
        child: GestureDetector(
            onTap: () {
              scaffoldKey.currentState?.openEndDrawer();
            },
            child: Obx(
              () => CircleAvatar(
                  backgroundColor: const Color(0xffFFD9AF),
                  radius: 18,
                  backgroundImage: authcontroller.uploadedprofileImage.value !=
                          null
                      ? FileImage(authcontroller.uploadedprofileImage.value!)
                      : const AssetImage("assets/images/profile.png")
                          as ImageProvider),
            )),
      )
    ],
  );
}

constantBoxBorder() {
  return const GradientBoxBorder(
      gradient: LinearGradient(
    colors: [
      Color(0xFF27A8C5),
      Color(0xFF03DF0C),
      Color(0xFFFFD600),
      Color(0xFFFF800B),
      Color(0xFFD70000)
    ],
  ));
}

const LinearGradient constantTextGradient = LinearGradient(
  colors: [
    Color(0xff27A8C5),
    Color(0xff03DF0C),
    Color(0xffFFD600),
    Color(0xffFFD600),
    Color(0xffFF800B),
    Color(0xffD70000),
  ],
);

GestureDetector custombutton(VoidCallback ontap, String hinttext) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      width: Get.width,
      height: 5.h,
      decoration: BoxDecoration(
          color: const Color(0xffF45E08),
          borderRadius: BorderRadius.circular(8)),
      child: Center(
          child: Text(
        hinttext,
        style: const TextStyle(color: Colors.white),
      )),
    ),
  );
}

////CUSTOM CANCEL BUTTON
GestureDetector customcncelbutton(VoidCallback ontap, String hinttext) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      width: Get.width,
      height: 5.h,
      decoration: BoxDecoration(
          color: const Color(0xffBEBEBE),
          borderRadius: BorderRadius.circular(8)),
      child: Center(
          child: Text(
        hinttext,
        style: const TextStyle(color: Colors.white),
      )),
    ),
  );
}

SizedBox customtextformfield(
    {String? hinttext,
    final TextInputType? keyboardType,
    ValueChanged<String>? onChanged,
    TextEditingController? controller,
    String? validationmessage}) {
  return SizedBox(
    // height: 5.h,
    child: TextFormField(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return validationmessage;
        }

        return null;
      },
      controller: controller,
      onChanged: onChanged,
      keyboardType: keyboardType,
      decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(8),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xffE0E0E0)),
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xffE0E0E0)),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xffE0E0E0)),
            borderRadius: BorderRadius.circular(8),
          ),
          fillColor: Colors.white,
          hintText: hinttext,
          hintStyle: const TextStyle(color: Color(0xff828282))),
    ),
  );
}

////////////////custom textfield titles
Text customtextfieldtitles({required String title, required Color textcolor}) {
  return Text(
    title,
    style:
        TextStyle(color: textcolor, fontSize: 14, fontWeight: FontWeight.w500),
  );
}

/////add monthly bill popup
Padding monthlyalertdialog(BuildContext context, VoidCallback okontap) {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));

  return Padding(
    padding: const EdgeInsets.only(right: 20, left: 20, bottom: 20),
    child: SingleChildScrollView(
      child: Form(
        key: homecontroller.monthlyformkey,
        child: Column(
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
                'Add Monthly Bill',
                style: TextStyle(
                    color: Color(0xff0C0C0C), fontWeight: FontWeight.w400),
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
                controller: homecontroller.cmonthlynamecontroller.value,
                validationmessage: "Enter Creditor Name",
                hinttext: "Creditor Name"),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Amount Due", textcolor: const Color(0xff1E1E1E)),
            SizedBox(
              height: 1.h,
            ),
            customtextformfield(
                keyboardType: TextInputType.number,
                controller: homecontroller.cmonthlyamountduecontroller.value,
                validationmessage: "Enter Amount Due",
                hinttext: "\$0.00"),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Description", textcolor: const Color(0xff1E1E1E)),
            SizedBox(
              height: 1.h,
            ),
            customtextformfield(
                controller: homecontroller.cmonthlydescriptioncontroller.value,
                validationmessage: "Enter Description ",
                hinttext: "Description"),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Day of Month Due", textcolor: const Color(0xff1E1E1E)),
            SizedBox(
              height: 1.h,
            ),
            SizedBox(
              height: 5.h,
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  hintText: "Day of Month Due",
                  fillColor: Colors.black,
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xffDBDBDB)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xffDBDBDB)),
                  ),
                  contentPadding: const EdgeInsets.all(8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                value: homecontroller.addmonthlybilldueday.value,
                onChanged: (newValue) {
                  homecontroller.selectedaddmonthlybilldueday(newValue);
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
            //               borderSide:
            //                   const BorderSide(color: Color(0xffE0E0E0)),
            //               borderRadius: BorderRadius.circular(8),
            //             ),
            //             fillColor: Colors.white,
            //             hintText:
            //                 homecontroller.monthlybillduedate.value != null
            //                     ? homecontroller.monthlybillduedate.value
            //                     : "Select the day of month",
            //             hintStyle: const TextStyle(color: Color(0xff828282))),
            //       ),
            //     ),
            //   ),
            // ),
            SizedBox(
              height: 2.h,
            ),
            GestureDetector(
              onTap: () {
                authenticatecontroller.toggleCheckboxisCheckedmonthlyautopay(
                    !authenticatecontroller.isCheckedmonthlyautopay.value);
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
                              color: const Color(0xffF45E08), width: 0.3.w),
                          value: authenticatecontroller
                              .isCheckedmonthlyautopay.value,
                          onChanged: authenticatecontroller
                              .toggleCheckboxisCheckedmonthlyautopay,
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
                    style: TextStyle(color: Color(0xffADADAD), fontSize: 12),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 3.h,
            ),
            Obx(
              () => homecontroller.createbillloading.value
                  ? Center(
                      child: customcircularlprogressindicator(),
                    )
                  : custombutton(() {
                      if (homecontroller.monthlyformkey.currentState!
                          .validate()) {
                        homecontroller.monthlybillduedate.value == null
                            ? customErrorSnackbar(
                                message: "Select the day of month")
                            : homecontroller
                                .createBill(
                                    name: homecontroller
                                        .cmonthlynamecontroller.value.text
                                        .toString(),
                                    amount: homecontroller
                                        .cmonthlyamountduecontroller.value.text
                                        .toString(),
                                    description: homecontroller
                                        .cmonthlydescriptioncontroller
                                        .value
                                        .text
                                        .toString(),
                                    duedate: homecontroller.monthlybillduedate.value
                                        .toString(),
                                    type: "M",
                                    autopay:
                                        authenticatecontroller.isCheckedmonthlyautopay.value == true
                                            ? "1"
                                            : "0")
                                .then((value) => homecontroller.getTableBills(
                                    month: authenticatecontroller.monthName,
                                    year: authenticatecontroller
                                        .selectedDatetable.value.year
                                        .toString()));
                      }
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
      ),
    ),
  );
}

/////add future bill popup
Padding futurebillalertdialog(BuildContext context, VoidCallback okontap) {
  final AuthenticationController authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));

  ///select futurebill date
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
      homecontroller.updateaddFutureBillDueDate(pickedDate);
    }
  }

  return Padding(
    padding: const EdgeInsets.only(right: 20, left: 20, bottom: 20),
    child: SingleChildScrollView(
      child: Form(
        key: homecontroller.futureformkey,
        child: Column(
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
                'Add Future Bill',
                style: TextStyle(
                    color: Color(0xff0C0C0C), fontWeight: FontWeight.w400),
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
                controller: homecontroller.cfuturenamecontroller.value,
                validationmessage: "Enter Creditor Name",
                hinttext: "Creditor Name"),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Amount Due", textcolor: const Color(0xff1E1E1E)),
            SizedBox(
              height: 1.h,
            ),
            customtextformfield(
                keyboardType: TextInputType.number,
                controller: homecontroller.cfutureamountduecontroller.value,
                validationmessage: "Enter Amount Due",
                hinttext: "\$0.00"),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Description", textcolor: const Color(0xff1E1E1E)),
            SizedBox(
              height: 1.h,
            ),
            customtextformfield(
                controller: homecontroller.cfuturedescriptioncontroller.value,
                validationmessage: "Enter Description",
                hinttext: ""),
            SizedBox(
              height: 2.h,
            ),
            customtextfieldtitles(
                title: "Bill Due Date", textcolor: const Color(0xff1E1E1E)),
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
                          borderSide:
                              const BorderSide(color: Color(0xffE0E0E0)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        fillColor: Colors.white,
                        hintText: homecontroller.futurebillduedate.value != null
                            ? homecontroller.futurebillduedate.value
                            : "Select Bill Due Date",
                        hintStyle: const TextStyle(color: Color(0xff828282))),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 2.h,
            ),
            GestureDetector(
              onTap: () {
                authenticatecontroller.toggleCheckboxisCheckedfutureautopay(
                    !authenticatecontroller.isCheckedfutureautopay.value);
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
                              color: const Color(0xffF45E08), width: 0.3.w),
                          value: authenticatecontroller
                              .isCheckedfutureautopay.value,
                          onChanged: authenticatecontroller
                              .toggleCheckboxisCheckedfutureautopay,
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
                    style: TextStyle(color: Color(0xffADADAD), fontSize: 12),
                  ),
                ],
              ),
            ),
            // Row(
            //   children: [
            //     Obx(
            //       () => Transform.scale(
            //         scale: 1.0,
            //         child: SizedBox(
            //           width: 7.w,
            //           height: 4.h,
            //           child: Checkbox(
            //             activeColor: const Color(0xFF1ABC82),
            //             value: authenticatecontroller.isCheckedautopay.value,
            //             onChanged:
            //                 authenticatecontroller.toggleCheckboxisCheckedautopay,
            //             materialTapTargetSize: MaterialTapTargetSize
            //                 .shrinkWrap,
            //           ),
            //         ),
            //       ),
            //     ),
            //     SizedBox(
            //       width: 1.w,
            //     ),
            //     const Text(
            //       "Auto Pay",
            //       style: TextStyle(color: Color(0xffADADAD), fontSize: 12),
            //     ),
            //   ],
            // ),
            SizedBox(
              height: 3.h,
            ),
            Obx(
              () => homecontroller.createbillloading.value
                  ? Center(
                      child: customcircularlprogressindicator(),
                    )
                  : custombutton(() {
                      if (homecontroller.futureformkey.currentState!
                          .validate()) {
                        homecontroller.futurebillduedate.value == null
                            ? customErrorSnackbar(
                                message: "Please Select Bill Due Date")
                            : homecontroller
                                .createBill(
                                    name: homecontroller
                                        .cfuturenamecontroller.value.text
                                        .toString(),
                                    amount: homecontroller
                                        .cfutureamountduecontroller.value.text
                                        .toString(),
                                    description: homecontroller
                                        .cfuturedescriptioncontroller.value.text
                                        .toString(),
                                    duedate: homecontroller.futurebillduedate.value
                                        .toString(),
                                    type: "F",
                                    autopay:
                                        authenticatecontroller.isCheckedfutureautopay.value == true
                                            ? "1"
                                            : "0")
                                .then((value) => homecontroller.getTableBills(
                                    month: authenticatecontroller.monthName,
                                    year: authenticatecontroller
                                        .selectedDatetable.value.year
                                        .toString()));
                      }
                      // Get.toNamed(RouteConstants.khometableScreen);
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
      ),
    ),
  );
}
