import 'package:cc_budget/controller/authentictionController.dart';
import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/capitalLetter.dart';
import 'package:cc_budget/views/components.dart/circularprogressindicator.dart';
import 'package:cc_budget/views/components.dart/formatdate.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:cc_budget/views/components.dart/updatefuturebillsheet.dart';
import 'package:cc_budget/views/components.dart/updatemontlybillsheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class HomeTableScreen extends StatefulWidget {
  const HomeTableScreen({super.key});

  @override
  State<HomeTableScreen> createState() => _HomeTableScreenState();
}

class _HomeTableScreenState extends State<HomeTableScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authenticatecontroller.getsettingdata();
      homecontroller.getProfileData();
      homecontroller.getTableBills(
          month: authenticatecontroller.monthName,
          year: authenticatecontroller.selectedDatetable.value.year.toString());
    });
  }

  Future<void> onrefresh() async {
    authenticatecontroller.getsettingdata();
    await homecontroller.getTableBills(
        month: authenticatecontroller.monthName,
        year: authenticatecontroller.selectedDatetable.value.year.toString());
  }

///////show future bill
  bool shouldShowFTypeBill(DateTime? dueDate) {
    if (dueDate == null) {
      return false;
    }

    int currentMonth = monthNameToNumber(authenticatecontroller.monthName);
    int selectedYear = authenticatecontroller.selectedDatetable.value.year;
    return dueDate.year == selectedYear &&
        (dueDate.month == currentMonth ||
            dueDate.month == (currentMonth == 1 ? 12 : currentMonth - 1));
  }

  int monthNameToNumber(String monthName) {
    const monthMap = {
      'January': 1,
      'February': 2,
      'March': 3,
      'April': 4,
      'May': 5,
      'June': 6,
      'July': 7,
      'August': 8,
      'September': 9,
      'October': 10,
      'November': 11,
      'December': 12,
    };

    return monthMap[monthName] ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,

        // drawer: customdrawer(),
        endDrawer: customEndDrawer(context),
        appBar: AppBar(
          centerTitle: true,
          title: Image.asset(
            "assets/images/logo.png",
            height: 20.h,
            width: 40.w,
          ),
          // leading: Padding(
          //     padding: const EdgeInsets.only(left: 20),
          //     child: GestureDetector(
          //       onTap: () {
          //         Get.back();
          //       },
          //       child: const CircleAvatar(
          //         backgroundColor: Color(0xffE8E8E8),
          //         radius: 18,
          //         child: Padding(
          //           padding: EdgeInsets.only(left: 7),
          //           child: Icon(
          //             Icons.arrow_back_ios,
          //             size: 16,
          //           ),
          //         ),
          //       ),
          //     )),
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
          child: RefreshIndicator(
            onRefresh: onrefresh,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 2.h,
                  ),
                  Center(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          authenticatecontroller.decrementMonth();
                          homecontroller.getTableBills(
                              month: authenticatecontroller.monthName,
                              year: authenticatecontroller
                                  .selectedDatetable.value.year
                                  .toString());
                          print("Month:${authenticatecontroller.monthName}");
                          print(
                              "Year:${authenticatecontroller.selectedDatetable.value.year}");
                        },
                        child: Image.asset(
                          "assets/images/lessarrow.png",
                          height: 6.h,
                          width: 6.w,
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Obx(
                        () => Text(
                          authenticatecontroller.monthYear,
                          style: const TextStyle(fontWeight: FontWeight.w400),
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      GestureDetector(
                        onTap: () {
                          authenticatecontroller.incrementMonth();
                          homecontroller.getTableBills(
                              month: authenticatecontroller.monthName,
                              year: authenticatecontroller
                                  .selectedDatetable.value.year
                                  .toString());
                          print("Month:${authenticatecontroller.monthName}");
                          print(
                              "Year:${authenticatecontroller.selectedDatetable.value.year}");
                        },
                        child: Image.asset(
                          "assets/images/greaterarrow.png",
                          height: 6.h,
                          width: 6.w,
                        ),
                      ),
                    ],
                  )),
                  Center(
                    child: SizedBox(
                        width: 48.w,
                        child: Obx(
                          () => homecontroller.monthlyexpensesloading.value
                              ? Center(
                                  child: customcircularlprogressindicator(),
                                )
                              : GestureDetector(
                                  onTap: () {
                                    homecontroller.monthlyExpensesReport(
                                        authenticatecontroller.monthName,
                                        authenticatecontroller
                                            .selectedDatetable.value.year
                                            .toString());
                                  },
                                  child: Container(
                                    width: Get.width,
                                    height: 5.h,
                                    decoration: BoxDecoration(
                                        color: const Color(0xffF45E08),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Center(
                                        child: Text(
                                      "Monthly Expenses Report",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 14.sp),
                                    )),
                                  ),
                                ),
                        )),
                  ),
                  SizedBox(
                    height: 2.h,
                  ),
                  Obx(() {
                    final now = DateTime.now();
                    final tabledata =
                        homecontroller.gettablebills.value?.data ?? [];
                    if (homecontroller.gettablebillsloading.value) {
                      return Center(
                        child: customcircularlprogressindicator(),
                      );
                    } else if (homecontroller.gettablebills.value == null ||
                        homecontroller.gettablebills.value!.data!.isEmpty) {
                      return Center(
                          child: Text(
                        "Get Started by Adding Your Bills",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18.sp,
                            color: const Color(0xff616161)),
                      ));
                    } else {
                      final allAreF =
                          tabledata.every((item) => item.type == 'F');
                      final hasFType =
                          tabledata.any((item) => item.type == 'F');
                      final showDueDate = allAreF || (hasFType && !allAreF);

                      return Column(
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Table(
                              border: TableBorder.all(),
                              columnWidths: {
                                0: IntrinsicColumnWidth(),
                                1: FixedColumnWidth(24.w),
                                2: FixedColumnWidth(29.w),
                                3: FixedColumnWidth(18.w),
                                4: IntrinsicColumnWidth(),
                                5: FixedColumnWidth(15.w),
                                6: FixedColumnWidth(10.w),
                                7: IntrinsicColumnWidth(),
                                8: IntrinsicColumnWidth(),
                                9: IntrinsicColumnWidth(),
                              },
                              children: [
                                TableRow(
                                  decoration: const BoxDecoration(
                                      color: Color(0xff75E6FF)),
                                  children: [
                                    const TableCell(
                                        child: Center(child: Text(''))),
                                    TableCell(
                                        child: Center(
                                            child: Text('Creditor',
                                                textAlign: TextAlign.center,
                                                style: tabletextstyle((homecontroller
                                                    .maptableFontSize(int.tryParse(
                                                            authenticatecontroller
                                                                    .settingdata
                                                                    .value
                                                                    ?.data
                                                                    ?.fontSize ??
                                                                '') ??
                                                        14)))))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('Description',
                                          textAlign: TextAlign.center,
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('Amount Due',
                                          textAlign: TextAlign.center,
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    if ((showDueDate))
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 1.w),
                                        child: Text('Due Date',
                                            textAlign: TextAlign.center,
                                            style: tabletextstyle((homecontroller
                                                .maptableFontSize(int.tryParse(
                                                        authenticatecontroller
                                                                .settingdata
                                                                .value
                                                                ?.data
                                                                ?.fontSize ??
                                                            '') ??
                                                    14)))),
                                      ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('Day Of Month Due',
                                          textAlign: TextAlign.center,
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('Auto Pay',
                                          textAlign: TextAlign.center,
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('Paid',
                                          textAlign: TextAlign.center,
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('',
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                    TableCell(
                                        child: Center(
                                            child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 1.w),
                                      child: Text('',
                                          style: tabletextstyle((homecontroller
                                              .maptableFontSize(int.tryParse(
                                                      authenticatecontroller
                                                              .settingdata
                                                              .value
                                                              ?.data
                                                              ?.fontSize ??
                                                          '') ??
                                                  14)))),
                                    ))),
                                  ],
                                ),
                                // Dynamic Data Rows
                                for (var item in tabledata)

                                  // if (item.type != 'F' || (item.type == 'F' && shouldShowFTypeBill(item.dueDate)))

                                  TableRow(
                                    decoration: BoxDecoration(
                                        color: getRowColor(
                                            item,
                                            now,
                                            int.tryParse(authenticatecontroller
                                                        .settingdata
                                                        .value
                                                        ?.data
                                                        ?.dueDateLookAheadDays ??
                                                    '0') ??
                                                0)),
                                    children: [
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Text(
                                                      item.type.toString(),
                                                      style: tabletextstyle(
                                                          (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))))))),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Text(
                                                      toCamelCase(item
                                                          .creditorName
                                                          .toString()),
                                                      style: tabletextstyle(
                                                          (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))))))),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Text(
                                                      toCamelCase(item
                                                          .description
                                                          .toString()),
                                                      style: tabletextstyle(
                                                          (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))))))),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Text(
                                                      item.amountDue.toString(),
                                                      style: tabletextstyle(
                                                          (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))))))),
                                      if (showDueDate)
                                        TableCell(
                                            child: Center(
                                                child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(5),
                                                    child: Text(
                                                        item.type.toString() == "F"
                                                            ? customformatDate(item.dueDate
                                                                .toString())
                                                            : "",
                                                        style: tabletextstyle(homecontroller.maptableFontSize(
                                                            int.tryParse(authenticatecontroller
                                                                        .settingdata
                                                                        .value
                                                                        ?.data
                                                                        ?.fontSize ??
                                                                    '') ??
                                                                14)))))),
                                      // else
                                      //   const TableCell(
                                      //     child: Center(
                                      //       child: Padding(
                                      //         padding: EdgeInsets.all(5),
                                      //         child: Text(''),
                                      //       ),
                                      //     ),
                                      //   ),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: Text(
                                                      customdayofmonth(item
                                                          .dueDate
                                                          .toString()),
                                                      style: tabletextstyle(
                                                          (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))))))),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: item.autoPay
                                                              .toString() ==
                                                          "1"
                                                      ? Text("Auto",
                                                          style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              color: const Color(
                                                                  0xff242424),
                                                              fontSize: (homecontroller
                                                                      .maptableFontSize(
                                                                          int.tryParse(authenticatecontroller.settingdata.value?.data?.fontSize ?? '') ??
                                                                              14))
                                                                  .sp))
                                                      : const SizedBox()))),
                                      TableCell(
                                          child: Center(
                                              child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  child: item.userPaymentEntrys != null &&
                                                          item.userPaymentEntrys!
                                                              .isNotEmpty &&
                                                          item.userPaymentEntrys
                                                                  ?.first.status
                                                                  .toString() ==
                                                              "1"
                                                      ? InkWell(
                                                          onTap: () {
                                                            final now =
                                                                DateTime.now();
                                                            final today =
                                                                DateTime(
                                                                    now.year,
                                                                    now.month,
                                                                    now.day);

                                                            final dueDate =
                                                                DateTime.parse(item
                                                                    .dueDate
                                                                    .toString());
                                                            final dueDateOnly =
                                                                DateTime(
                                                                    dueDate
                                                                        .year,
                                                                    dueDate
                                                                        .month,
                                                                    dueDate
                                                                        .day);

                                                            final daysRemaining =
                                                                dueDateOnly
                                                                    .difference(
                                                                        today)
                                                                    .inDays;
                                                            item.autoPay.toString() !=
                                                                        "1" ||
                                                                    (daysRemaining >
                                                                        0)
                                                                ? homecontroller
                                                                    .payBill(
                                                                        id: item.userPaymentEntrys?.first.id.toString() ??
                                                                            "")
                                                                    .then((value) => homecontroller.getTableBills(
                                                                        month: authenticatecontroller
                                                                            .monthName,
                                                                        year: authenticatecontroller
                                                                            .selectedDatetable
                                                                            .value
                                                                            .year
                                                                            .toString()))
                                                                : null;
                                                          },
                                                          child: Image.asset(
                                                              'assets/images/doneicon.png',
                                                              fit: BoxFit.fill,
                                                              height: 3.h,
                                                              width: 6.w),
                                                        )
                                                      : item.userPaymentEntrys !=
                                                                  null &&
                                                              item.userPaymentEntrys!
                                                                  .isNotEmpty &&
                                                              item.userPaymentEntrys
                                                                      ?.first.status
                                                                      .toString() ==
                                                                  "0"
                                                          ? InkWell(
                                                              onTap: () {
                                                                homecontroller
                                                                    .payBill(
                                                                        id: item.userPaymentEntrys?.first.id.toString() ??
                                                                            "")
                                                                    .then((value) => homecontroller.getTableBills(
                                                                        month: authenticatecontroller
                                                                            .monthName,
                                                                        year: authenticatecontroller
                                                                            .selectedDatetable
                                                                            .value
                                                                            .year
                                                                            .toString()));
                                                              },
                                                              child: Image.asset(
                                                                  'assets/images/uncheckicon.png',
                                                                  fit: BoxFit.fill,
                                                                  height: 3.h,
                                                                  width: 6.w))
                                                          : const SizedBox()))),
                                      TableCell(
                                        child: Center(
                                          child: InkWell(
                                            onTap: () async {
                                              homecontroller
                                                  .upmonthlynamecontroller.value
                                                  .clear();
                                              homecontroller
                                                  .upmonthlyamountduecontroller
                                                  .value
                                                  .clear();
                                              homecontroller
                                                  .upmonthlydescriptioncontroller
                                                  .value
                                                  .clear();
                                              homecontroller
                                                  .updatemonthlybillduedate
                                                  .value = null;
                                              homecontroller
                                                  .updateisCheckedmonthlyautopay
                                                  .value = false;
                                              homecontroller
                                                  .upfuturenamecontroller.value
                                                  .clear();
                                              homecontroller
                                                  .upfutureamountduecontroller
                                                  .value
                                                  .clear();
                                              homecontroller
                                                  .upfuturedescriptioncontroller
                                                  .value
                                                  .clear();
                                              homecontroller
                                                  .updatefuturebillduedate
                                                  .value = null;
                                              homecontroller
                                                  .updateisCheckedfutureautopay
                                                  .value = false;
                                              homecontroller
                                                  .updatemonthlybilldueday
                                                  .value = null;
                                              await homecontroller.getBillById(
                                                  id: item.id.toString());
                                              homecontroller.getbillbyid.value
                                                          ?.data?.autoPay
                                                          .toString() ==
                                                      "1"
                                                  ? homecontroller
                                                      .updateisCheckedmonthlyautopay
                                                      .value = true
                                                  : homecontroller
                                                      .updateisCheckedmonthlyautopay
                                                      .value = false;

                                              homecontroller.getbillbyid.value
                                                          ?.data?.autoPay
                                                          .toString() ==
                                                      "1"
                                                  ? homecontroller
                                                      .updateisCheckedfutureautopay
                                                      .value = true
                                                  : homecontroller
                                                      .updateisCheckedfutureautopay
                                                      .value = false;
                                              showModalBottomSheet(
                                                context: context,
                                                isScrollControlled: true,
                                                builder:
                                                    (BuildContext context) {
                                                  return Padding(
                                                    padding: EdgeInsets.only(
                                                        bottom: MediaQuery.of(
                                                                context)
                                                            .viewInsets
                                                            .bottom),
                                                    child:
                                                        DraggableScrollableSheet(
                                                      expand: false,
                                                      builder: (BuildContext
                                                              context,
                                                          ScrollController
                                                              scrollController) {
                                                        return SingleChildScrollView(
                                                          controller:
                                                              scrollController,
                                                          child: homecontroller
                                                                      .getbillbyid
                                                                      .value
                                                                      ?.data
                                                                      ?.type
                                                                      .toString() ==
                                                                  "M"
                                                              ? updatemonthlysheet(
                                                                  context)
                                                              : updatefuturesheet(
                                                                  context),
                                                        );
                                                      },
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Text(
                                                  "Edit",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: const Color(
                                                          0xff0000FF),
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          const Color(
                                                              0xff0000FF),
                                                      fontSize: (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))
                                                          .sp),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Center(
                                          child: InkWell(
                                            onTap: () {
                                              showModalBottomSheet(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return confirmdeletealertdialog(
                                                      context: context,
                                                      yesontap: () {
                                                        homecontroller
                                                            .deleteBill(
                                                                id: item.id
                                                                    .toString())
                                                            .then((value) {
                                                          homecontroller
                                                              .gettablebills
                                                              .update((val) {
                                                            val?.data?.removeWhere(
                                                                (element) =>
                                                                    element
                                                                        .id ==
                                                                    item.id);
                                                          });
                                                          homecontroller.getTableBills(
                                                              month:
                                                                  authenticatecontroller
                                                                      .monthName,
                                                              year: authenticatecontroller
                                                                  .selectedDatetable
                                                                  .value
                                                                  .year
                                                                  .toString());
                                                        });
                                                      },
                                                      billname: item
                                                          .creditorName
                                                          .toString());
                                                },
                                              );
                                            },
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                child: Text(
                                                  "Delete",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: const Color(
                                                          0xff0000FF),
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          const Color(
                                                              0xff0000FF),
                                                      fontSize: (homecontroller.maptableFontSize(
                                                              int.tryParse(authenticatecontroller
                                                                          .settingdata
                                                                          .value
                                                                          ?.data
                                                                          ?.fontSize ??
                                                                      '') ??
                                                                  14))
                                                          .sp),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 3.h,
                          ),
                          customcolorboxtitle(const Color(0xff008000), "Paid"),
                          SizedBox(
                            height: 1.h,
                          ),
                          // customcolorboxtitle(const Color(0xff8FBC8B),
                          //     "Paid/Due again < ${authenticatecontroller.settingdata.value?.data?.dueDateLookAheadDays.toString()} days"),
                          // SizedBox(
                          //   height: 1.h,
                          // ),
                          customcolorboxtitle(const Color(0xffFFFF00),
                              "Due > ${authenticatecontroller.settingdata.value?.data?.dueDateLookAheadDays.toString()} days"),
                          SizedBox(
                            height: 1.h,
                          ),
                          customcolorboxtitle(const Color(0xffFFA500),
                              "Due <= ${authenticatecontroller.settingdata.value?.data?.dueDateLookAheadDays.toString()} days"),
                          SizedBox(
                            height: 1.h,
                          ),
                          customcolorboxtitle(
                              const Color(0xffFF0000), "Past Due"),
                          SizedBox(
                            height: 2.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: customamountrow(
                                amounttitle: "Monthly Income:",
                                amount:
                                    "\$${homecontroller.gettablebills.value?.monthlyIncome.toStringAsFixed(2) ?? "0"}"),
                          ),
                          Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Total Monthly Expenses:",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.sp),
                                  ),
                                  Text(
                                    "\$${homecontroller.gettablebills.value?.userExpenses.toStringAsFixed(2) ?? "0"}",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.sp,
                                        color:
                                            homecontroller.gettablebills.value
                                                            ?.userExpenses !=
                                                        null &&
                                                    homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.monthlyIncome !=
                                                        null &&
                                                    homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.userExpenses >
                                                        homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.monthlyIncome
                                                ? const Color(0xffFF0000)
                                                : Colors.green),
                                  )
                                ],
                              )

                              // customamountrow(
                              //     amounttitle: "Total Monthly Expenses:",
                              //     amount:
                              //         "\$${homecontroller.gettablebills.value?.userExpenses.toString() ?? "0"}"),
                              ),
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: customamountrow(
                                amounttitle: "Total Paid:",
                                amount:
                                    "\$${homecontroller.gettablebills.value?.userPaidAmount.toStringAsFixed(2) ?? "0"}"),
                          ),
                          Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Balance:",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.sp),
                                  ),
                                  Text(
                                    "\$${homecontroller.gettablebills.value?.userBalance.toStringAsFixed(2) ?? "0"}",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 15.sp,
                                        color:
                                            homecontroller.gettablebills.value
                                                            ?.userExpenses !=
                                                        null &&
                                                    homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.monthlyIncome !=
                                                        null &&
                                                    homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.userExpenses >
                                                        homecontroller
                                                            .gettablebills
                                                            .value
                                                            ?.monthlyIncome
                                                ? const Color(0xffFF0000)
                                                : Colors.black),
                                  )
                                ],
                              )),
                          SizedBox(
                            height: 30.h,
                          )
                        ],
                      );
                    }
                  })
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: Obx(
          () => Stack(
            children: [
              Positioned(
                bottom: 16,
                right: 16,
                child: FloatingActionButton(
                  heroTag: 'clearButton',
                  mini: true,
                  shape: const CircleBorder(),
                  onPressed: () {
                    showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return confirmclearallbillsalertdialog(context);
                        });
                  },
                  child: Image.asset('assets/images/deletefloatinbutton.png'),
                ),
              ),
              Positioned(
                bottom: 70,
                right: 16,
                child: FloatingActionButton(
                  heroTag: 'showallbutton',
                  mini: true,
                  shape: const CircleBorder(),
                  backgroundColor: const Color(0xffF45E08),
                  onPressed: () {
                    authenticatecontroller.isshowfloatingbuttons();
                  },
                  child: authenticatecontroller.showfloatingbuttons.value
                      ? const Icon(
                          Icons.remove,
                          color: Colors.white,
                        )
                      : const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                ),
              ),
              if (authenticatecontroller.showfloatingbuttons.value)
                Positioned(
                  bottom: 170,
                  right: 16,
                  child: Row(
                    children: [
                      const Text(
                        'Add Monthly Bill',
                        style: TextStyle(color: Color(0xffF45E08)),
                      ),
                      SizedBox(
                        width: 4.w,
                      ),
                      FloatingActionButton(
                        heroTag: 'monthlyalert',
                        backgroundColor: Colors.white,
                        elevation: 0,
                        mini: true,
                        onPressed: () {
                          homecontroller.cmonthlynamecontroller.value.clear();
                          homecontroller.cmonthlyamountduecontroller.value
                              .clear();
                          homecontroller.cmonthlydescriptioncontroller.value
                              .clear();
                          homecontroller.monthlybillduedate.value = null;
                          homecontroller.addmonthlybilldueday.value = null;
                          authenticatecontroller.isCheckedmonthlyautopay.value =
                              false;
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return Padding(
                                padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .viewInsets
                                        .bottom),
                                child: DraggableScrollableSheet(
                                  expand: false,
                                  builder: (BuildContext context,
                                      ScrollController scrollController) {
                                    return SingleChildScrollView(
                                      controller: scrollController,
                                      child: monthlyalertdialog(context, () {}),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                        child: Image.asset(
                          'assets/images/addmonthlybill.png',
                          height: 8.h,
                          width: 14.w,
                        ),
                      ),
                    ],
                  ),
                ),
              if (authenticatecontroller.showfloatingbuttons.value)
                Positioned(
                  bottom: 120,
                  right: 16,
                  child: Row(
                    children: [
                      const Text(
                        'Add Future Bill',
                        style: TextStyle(color: Color(0xffF45E08)),
                      ),
                      SizedBox(
                        width: 4.w,
                      ),
                      FloatingActionButton(
                        heroTag: 'futurealert',
                        backgroundColor: Colors.white,
                        elevation: 0,
                        mini: true,
                        onPressed: () {
                          homecontroller.cfuturenamecontroller.value.clear();
                          homecontroller.cfutureamountduecontroller.value
                              .clear();
                          homecontroller.cfuturedescriptioncontroller.value
                              .clear();
                          homecontroller.futurebillduedate.value = null;
                          authenticatecontroller.isCheckedfutureautopay.value =
                              false;
                          // showModalBottomSheet(
                          //   context: context,
                          //   isScrollControlled: false,
                          //   builder: (BuildContext context) {
                          //     return DraggableScrollableSheet(
                          //       expand: false,
                          //       builder: (BuildContext context,
                          //           ScrollController scrollController) {
                          //         return SingleChildScrollView(
                          //           controller: scrollController,
                          //           child:
                          //               futurebillalertdialog(context, () {}),
                          //         );
                          //       },
                          //     );
                          //   },
                          // );
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (BuildContext context) {
                              return Padding(
                                padding: EdgeInsets.only(
                                    bottom: MediaQuery.of(context)
                                        .viewInsets
                                        .bottom),
                                child: DraggableScrollableSheet(
                                  expand: false,
                                  builder: (BuildContext context,
                                      ScrollController scrollController) {
                                    return SingleChildScrollView(
                                      controller: scrollController,
                                      child:
                                          futurebillalertdialog(context, () {}),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        },
                        child: Image.asset(
                          'assets/images/addfuturebill.png',
                          height: 8.h,
                          width: 14.w,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ));
  }
}

////confirm delete
Padding confirmdeletealertdialog(
    {required BuildContext context,
    required VoidCallback yesontap,
    required String billname}) {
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
          Center(
              child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              'Confirm Delete!!',
              style: TextStyle(
                  color: const Color(0xff0C0C0C),
                  fontWeight: FontWeight.w400,
                  fontSize: 16.sp),
            ),
          )),
          Center(
              child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(
              'Delete the monthly bill for \'$billname\'?',
              style: TextStyle(
                  color: const Color(0xff0C0C0C),
                  fontWeight: FontWeight.w400,
                  fontSize: 14.sp),
            ),
          )),
          SizedBox(
            height: 3.h,
          ),
          Obx(
            () => homecontroller.deletebillloading.value
                ? Center(
                    child: customcircularlprogressindicator(),
                  )
                : custombutton(yesontap, "Yes"),
          ),
          SizedBox(
            height: 2.h,
          ),
          customcncelbutton(() {
            Get.back();
          }, "No")
        ],
      ),
    ),
  );
}

////confirm clear all bills alert
Padding confirmclearallbillsalertdialog(BuildContext context) {
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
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
              'Confirm Clearing All Paid Bills',
              style: TextStyle(
                  color: Color(0xff0C0C0C), fontWeight: FontWeight.w400),
            ),
          )),
          const Center(
              child: Padding(
            padding: EdgeInsets.only(top: 12),
            child: Text(
              'Clear all bills marked as Paid?',
              style: TextStyle(
                  color: Color(0xff0C0C0C),
                  fontWeight: FontWeight.w400,
                  fontSize: 11),
            ),
          )),
          SizedBox(
            height: 3.h,
          ),
          Obx(
            () => homecontroller.deleteallbilloading.value
                ? Center(
                    child: customcircularlprogressindicator(),
                  )
                : custombutton(() {
                    homecontroller.deleteAllBill().then((value) =>
                        homecontroller.getTableBills(
                            month: authenticatecontroller.monthName,
                            year: authenticatecontroller
                                .selectedDatetable.value.year
                                .toString()));
                  }, "Yes"),
          ),
          SizedBox(
            height: 2.h,
          ),
          customcncelbutton(() {
            Get.back();
          }, "No")
        ],
      ),
    ),
  );
}

/////custom amount row
Row customamountrow({required String amounttitle, required String amount}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        amounttitle,
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
      ),
      Text(
        amount,
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15.sp),
      )
    ],
  );
}

/////tabletextstyle
TextStyle tabletextstyle(int fontsize) {
  return TextStyle(
      fontWeight: FontWeight.w400,
      color: const Color(0xff242424),
      fontSize: fontsize.sp);
}

////////
Row customcolorboxtitle(Color boxcolor, String title) {
  return Row(
    children: [
      Container(
        height: 3.h,
        width: 6.w,
        decoration: BoxDecoration(
            color: boxcolor, borderRadius: BorderRadius.circular(7)),
      ),
      SizedBox(
        width: 2.w,
      ),
      Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp),
      )
    ],
  );
}

Color getRowColor(item, DateTime now, int days) {
  if (item.userPaymentEntrys != null && item.userPaymentEntrys!.isNotEmpty) {
    final dueDate = DateTime.parse(item.dueDate.toString());
    // final daysDifference = dueDate.difference(now).inDays;
    final today = DateTime(now.year, now.month, now.day);
    final dueDateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
    final daysDifference = dueDateOnly.difference(today).inDays;
    print(daysDifference);
    if (item.userPaymentEntrys!.first.status.toString() == "1") {
      return const Color(0xff008000); // Paid
    } else if (item.userPaymentEntrys!.first.status.toString() == "0" &&
        daysDifference > days) {
      return const Color(0xffFFFF00); // Due > 5 days
    } else if (item.userPaymentEntrys!.first.status.toString() == "0" &&
        daysDifference < days &&
        daysDifference > 0) {
      return const Color(0xffFFA500); // Due <= 5 days
    } else if (item.userPaymentEntrys!.first.status.toString() == "0" &&
        daysDifference <= 0) {
      return const Color(0xffFF0000);
    }
  }
  return const Color(0xffFFFFFF);
}









// SingleChildScrollView(
                //     scrollDirection: Axis.horizontal,
                //     child: Row(children: [
                //       Table(border: TableBorder.all(), columnWidths: const {
                //         0: FixedColumnWidth(30),
                //         1: FixedColumnWidth(65),
                //         2: FixedColumnWidth(90),
                //         3: FixedColumnWidth(90),
                //         4: FixedColumnWidth(95),
                //         5: FixedColumnWidth(130),
                //         6: FixedColumnWidth(60),
                //         7: FixedColumnWidth(40),
                //         8: FixedColumnWidth(80),
                //       }, children: [
                //        TableRow(
                //           decoration:
                //               const BoxDecoration(color: Color(0xff75E6FF)),
                //           children: [
                //             const TableCell(
                //               child: Center(child: Text('')),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text(
                //                 'Creditor',
                //                 style: tabletextstyle(),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text('Description',
                //                       style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text('Amount Due',
                //                       style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text('Due Date',
                //                       style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text('Day Of Month Due',
                //                       style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child:
                //                       Text('Autopay', style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Text('Paid', style: tabletextstyle())),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child:
                //                       Text('Actions', style: tabletextstyle())),
                //             ),
                //           ],
                //         ),
                //         TableRow(
                //           decoration:
                //               const BoxDecoration(color: Color(0xffE01E02)),
                //           children: [
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text(
                //                   'M',
                //                   style: tabletextstyle(),
                //                 ),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('Water', style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('Description',
                //                     style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                 child: Padding(
                //                   padding: const EdgeInsets.all(5),
                //                   child:
                //                       Text('100.00', style: tabletextstyle()),
                //                 ),
                //               ),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('', style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('05', style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('', style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Padding(
                //                 padding: const EdgeInsets.all(5),
                //                 child: Text('', style: tabletextstyle()),
                //               )),
                //             ),
                //             TableCell(
                //               child: Center(
                //                   child: Row(
                //                 children: [
                //                   SizedBox(
                //                     width: 3.w,
                //                   ),
                //                   InkWell(
                //                       onTap: () {
                //                         showModalBottomSheet(
                //                           context: context,
                //                           isScrollControlled: false,
                //                           builder: (BuildContext context) {
                //                             return DraggableScrollableSheet(
                //                               expand: false,
                //                               builder: (BuildContext context,
                //                                   ScrollController
                //                                       scrollController) {
                //                                 return SingleChildScrollView(
                //                                   controller: scrollController,
                //                                   child: monthlyalertdialog(
                //                                       context, () {}),
                //                                 );
                //                               },
                //                             );
                //                           },
                //                         );
                //                       },
                //                       child: Image.asset(
                //                         'assets/images/editicon.png',
                //                         height: 4.h,
                //                         width: 6.w,
                //                       )),
                //                   SizedBox(
                //                     width: 2.w,
                //                   ),
                //                   InkWell(
                //                       onTap: () {
                //                         showModalBottomSheet(
                //                             context: context,
                //                             builder: (BuildContext context) {
                //                               return confirmdeletealertdialog(
                //                                   context);
                //                             });
                //                       },
                //                       child: Image.asset(
                //                         'assets/images/deleteicon.png',
                //                         height: 4.h,
                //                         width: 6.w,
                //                       ))
                //                 ],
                //               )),
                //             ),
                //           ],
                //         ),
                // TableRow(
                //   decoration:
                //       const BoxDecoration(color: Color(0xff008000)),
                //   children: [
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('F', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child:
                //             Text('Internet', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Description',
                //             style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('250.00', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child:
                //             Text('04/04/2024', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('', style: tabletextstyle()),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: EdgeInsets.all(2),
                //         child: Icon(Icons.done_all_rounded),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Image.asset(
                //         'assets/images/doneicon.png',
                //         height: 4.h,
                //         width: 6.w,
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Row(
                //         children: [
                //           SizedBox(
                //             width: 3.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                   context: context,
                //                   isScrollControlled: false,
                //                   builder: (BuildContext context) {
                //                     return DraggableScrollableSheet(
                //                       expand: false,
                //                       builder: (BuildContext context,
                //                           ScrollController
                //                               scrollController) {
                //                         return SingleChildScrollView(
                //                           controller: scrollController,
                //                           child: futurebillalertdialog(
                //                               context, () {}),
                //                         );
                //                       },
                //                     );
                //                   },
                //                 );
                //               },
                //               child: Image.asset(
                //                 'assets/images/editicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                     context: context,
                //                     builder: (BuildContext context) {
                //                       return confirmdeletealertdialog(
                //                           context);
                //                     });
                //               },
                //               child: Image.asset(
                //                 'assets/images/deleteicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               ))
                //         ],
                //       )),
                //     ),
                //   ],
                // ),
                // TableRow(
                //   decoration:
                //       const BoxDecoration(color: Color(0xff8FBC8B)),
                //   children: [
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('M', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Water', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Description',
                //             style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('350.00', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('18', style: tabletextstyle()),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: EdgeInsets.all(2),
                //         child: Icon(Icons.done_all_rounded),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(child: SizedBox()),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Row(
                //         children: [
                //           SizedBox(
                //             width: 3.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                   context: context,
                //                   isScrollControlled: false,
                //                   builder: (BuildContext context) {
                //                     return DraggableScrollableSheet(
                //                       expand: false,
                //                       builder: (BuildContext context,
                //                           ScrollController
                //                               scrollController) {
                //                         return SingleChildScrollView(
                //                           controller: scrollController,
                //                           child: monthlyalertdialog(
                //                               context, () {}),
                //                         );
                //                       },
                //                     );
                //                   },
                //                 );
                //               },
                //               child: Image.asset(
                //                 'assets/images/editicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                     context: context,
                //                     builder: (BuildContext context) {
                //                       return confirmdeletealertdialog(
                //                           context);
                //                     });
                //               },
                //               child: Image.asset(
                //                 'assets/images/deleteicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           // Image.asset('assets/images/doneicon.png',height: 4.h,width: 6.w,)
                //         ],
                //       )),
                //     ),
                //   ],
                // ),
                // TableRow(
                //   decoration:
                //       const BoxDecoration(color: Color(0xffFFFF00)),
                //   children: [
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('M', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Water', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Description',
                //             style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('350.00', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('18', style: tabletextstyle()),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: EdgeInsets.all(2),
                //         child: Icon(Icons.done_all_rounded),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(child: SizedBox()),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Row(
                //         children: [
                //           SizedBox(
                //             width: 3.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                   context: context,
                //                   isScrollControlled: false,
                //                   builder: (BuildContext context) {
                //                     return DraggableScrollableSheet(
                //                       expand: false,
                //                       builder: (BuildContext context,
                //                           ScrollController
                //                               scrollController) {
                //                         return SingleChildScrollView(
                //                           controller: scrollController,
                //                           child: monthlyalertdialog(
                //                               context, () {}),
                //                         );
                //                       },
                //                     );
                //                   },
                //                 );
                //               },
                //               child: Image.asset(
                //                 'assets/images/editicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                     context: context,
                //                     builder: (BuildContext context) {
                //                       return confirmdeletealertdialog(
                //                           context);
                //                     });
                //               },
                //               child: Image.asset(
                //                 'assets/images/deleteicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           // Image.asset('assets/images/doneicon.png',height: 4.h,width: 6.w,)
                //         ],
                //       )),
                //     ),
                //   ],
                // ),
                // TableRow(
                //   decoration:
                //       const BoxDecoration(color: Color(0xffFFA500)),
                //   children: [
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('F', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child:
                //             Text('Internet', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('Description',
                //             style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('350.00', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('', style: tabletextstyle()),
                //       )),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: const EdgeInsets.all(5),
                //         child: Text('18', style: tabletextstyle()),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(
                //           child: Padding(
                //         padding: EdgeInsets.all(2),
                //         child: Icon(Icons.done_all_rounded),
                //       )),
                //     ),
                //     const TableCell(
                //       child: Center(child: SizedBox()),
                //     ),
                //     TableCell(
                //       child: Center(
                //           child: Row(
                //         children: [
                //           SizedBox(
                //             width: 3.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                   context: context,
                //                   isScrollControlled: false,
                //                   builder: (BuildContext context) {
                //                     return DraggableScrollableSheet(
                //                       expand: false,
                //                       builder: (BuildContext context,
                //                           ScrollController
                //                               scrollController) {
                //                         return SingleChildScrollView(
                //                           controller: scrollController,
                //                           child: futurebillalertdialog(
                //                               context, () {}),
                //                         );
                //                       },
                //                     );
                //                   },
                //                 );
                //               },
                //               child: Image.asset(
                //                 'assets/images/editicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //           SizedBox(
                //             width: 2.w,
                //           ),
                //           InkWell(
                //               onTap: () {
                //                 showModalBottomSheet(
                //                     context: context,
                //                     builder: (BuildContext context) {
                //                       return confirmdeletealertdialog(
                //                           context);
                //                     });
                //               },
                //               child: Image.asset(
                //                 'assets/images/deleteicon.png',
                //                 height: 4.h,
                //                 width: 6.w,
                //               )),
                //         ],
                //       )),
                //     ),
                //   ],
                // ),
                //   ])
                // ])),