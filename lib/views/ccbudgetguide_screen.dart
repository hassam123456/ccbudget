import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CCBudgetGuideScreen extends StatefulWidget {
  const CCBudgetGuideScreen({super.key});

  @override
  State<CCBudgetGuideScreen> createState() => _CCBudgetGuideScreenState();
}

class _CCBudgetGuideScreenState extends State<CCBudgetGuideScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,
        endDrawer: customEndDrawer(context),
        appBar: AppBar(
          centerTitle: true,
          title: Text("Cc Budget Guide",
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
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 18),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 3.h),
                const Text(
                  "ccBudget",
                  style: TextStyle(
                      color: Color(0xffF45E08), fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 2.h),
                Text(
                  "ccBudget is an app that's designed to help you manage your monthly budget. You are presented with a graphical color-coded view of monthly expenses that conveys to you, at a glance, upoming bills. We univerally identify the color green with conditions that are good, whereas red is a color that signals there is something that needs immediate attention. And the colors yellow or orange warn us that we may need to take some action before a condition worsens. ccBudget, or color-coded budget, is designed with this color scheme in mind!Because of its simple and intuitive appeal, you will find yourself naturally drawn to using ccBudget and keeping expenses out of the red and in the green!",
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 1.h),
                const Divider(),
                SizedBox(height: 2.h),
                const Text(
                  "Understanding the Grid",
                  style: TextStyle(
                      color: Color(0xffF45E08), fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 2.h),
                Text(
                  "The current month and year are displayed in the upper-right corner. Use the left and right navigation arrows to display previous or upcoming Future bills. Recurring Monthly bills are only displayed in the current month. To immediately return to the current month after navigating forward or back, click the Refresh button .",
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 2.h),
                Image.asset('assets/images/gridguide.png'),
                SizedBox(height: 2.h),
                Text(
                  "Mar 2023 is the active month (outlined in the red box) for the 4 sample bills displayed above: 3 recurring Monthly bills (M in the first column) and 1 one-time Future bill (F in the first column). The bills highlighted in green have been paid (by clicking the checkbox in the Paid column). The bill highlighted in orange is due within 5 days, whereas the yellow highlighted bill is due after 5 days.",
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 1.h),
                Text(
                  "All bills are arranged chronologically by the Day of Month Due, but note that Future bills will also have a Due Date. If you need to edit or delete a bill, click the Edit or Delete hyperlink at the end of the row.",
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(height: 2.h),
                Text(
                  "As bills are paid (by clicking the     in the Paid column), the bill goes green, and the totals in the Footer section of the app are refreshed. The Total Paid is the sum of all bills that have been paid, and the Balance is the difference of the Total Paid from the Monthly Income. This keeps you up-to-date your working capital after paying monthly expenses. The Total Monthly Expenses and the Balance amounts are also color coded and can go red (if the expenses paid exceed the Monthly Income).",
                  style:
                      TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w400),
                )
              ],
            ),
          ),
        ));
  }
}
