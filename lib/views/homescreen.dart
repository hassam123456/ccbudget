import 'package:cc_budget/controller/homecontroller.dart';
import 'package:cc_budget/views/components.dart/reusbalecomponents.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../controller/authentictionController.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final authenticatecontroller =
      Get.put(AuthenticationController(authRepo: Get.find()));
  final homecontroller = Get.put(HomeController(homeRepo: Get.find()));
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    homecontroller.getProfileData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,
        endDrawer: customEndDrawer(context),
        // drawer: customdrawer(),
        appBar: customappbar(_scaffoldKey),
        body: Padding(
          padding: const EdgeInsets.only(right: 22, left: 22),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 6.h,
                ),
                Center(
                    child: Text(
                  "Welcome to ccBudget",
                  style:
                      TextStyle(fontWeight: FontWeight.w600, fontSize: 18.sp),
                )),

                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       Table(
                //         border: TableBorder.all(),
                //         columnWidths: const {
                //           0: FixedColumnWidth(30),
                //           1: FixedColumnWidth(65),
                //           2: FixedColumnWidth(90),
                //           3: FixedColumnWidth(90),
                //           4: FixedColumnWidth(95),
                //           5: FixedColumnWidth(130),
                //           6: FixedColumnWidth(60),
                //           7: FixedColumnWidth(40),
                //           8: FixedColumnWidth(80),
                //         },
                //         children: [
                //           TableRow(
                //             decoration:
                //                 const BoxDecoration(color: Color(0xff75E6FF)),
                //             children: [
                //               const TableCell(child: Center(child: Text(''))),
                //               TableCell(
                //                 child: Center(
                //                     child: Text(
                //                   'Creditor',
                //                   style: tabletextstyle(),
                //                 )),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Description',
                //                         style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Amount Due',
                //                         style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Due Date',
                //                         style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Day Of Month Due',
                //                         style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Autopay',
                //                         style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child:
                //                         Text('Paid', style: tabletextstyle())),
                //               ),
                //               TableCell(
                //                 child: Center(
                //                     child: Text('Actions',
                //                         style: tabletextstyle())),
                //               ),
                //             ],
                //           ),
                //           ...tableDataList.map((data) => TableRow(
                //                 decoration: BoxDecoration(
                //                   color: data.type == 'M'
                //                       ? Color(0xffE01E02)
                //                       : Color(0xff008000),
                //                 ),
                //                 children: [
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.type,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.creditor,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.description,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.amountDue,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.dueDate,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Padding(
                //                         padding: const EdgeInsets.all(5),
                //                         child: Text(data.dayOfMonthDue,
                //                             style: tabletextstyle()),
                //                       ),
                //                     ),
                //                   ),
                //                   TableCell(
                //                     child: Center(child: data.autopay),
                //                   ),
                //                   TableCell(
                //                     child: Center(child: data.paid),
                //                   ),
                //                   TableCell(
                //                     child: Center(
                //                       child: Row(
                //                         children: [
                //                           InkWell(
                //                             onTap: () {
                //                               showModalBottomSheet(
                //                                 context: context,
                //                                 isScrollControlled: false,
                //                                 builder:
                //                                     (BuildContext context) {
                //                                   return DraggableScrollableSheet(
                //                                     expand: false,
                //                                     builder: (BuildContext
                //                                             context,
                //                                         ScrollController
                //                                             scrollController) {
                //                                       return SingleChildScrollView(
                //                                         controller:
                //                                             scrollController,
                //                                         child:
                //                                             monthlyalertdialog(
                //                                                 context, () {}),
                //                                       );
                //                                     },
                //                                   );
                //                                 },
                //                               );
                //                             },
                //                             child: Icon(Icons.edit),
                //                           ),
                //                           SizedBox(width: 10),
                //                           InkWell(
                //                             onTap: () {
                //                               showModalBottomSheet(
                //                                 context: context,
                //                                 builder:
                //                                     (BuildContext context) {
                //                                   return confirmdeletealertdialog(
                //                                       context);
                //                                 },
                //                               );
                //                             },
                //                             child: Icon(Icons.delete),
                //                           ),
                //                         ],
                //                       ),
                //                     ),
                //                   ),
                //                 ],
                //               )),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
//                   SingleChildScrollView(
//   scrollDirection: Axis.horizontal,
//   child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Table(
//         border: TableBorder.all(),
//         columnWidths: const {
//           0: FixedColumnWidth(30),
//           1: FixedColumnWidth(65),
//           2: FixedColumnWidth(90),
//           3: FixedColumnWidth(90),
//           4: FixedColumnWidth(95),
//           5: FixedColumnWidth(130),
//           6: FixedColumnWidth(60),
//           7: FixedColumnWidth(40),
//           8: FixedColumnWidth(80),
//         },
//         children: [
//           TableRow(
//             decoration: const BoxDecoration(color: Color(0xff75E6FF)),
//             children: [
//               const TableCell(child: Center(child: Text(''))),
//               TableCell(child: Center(child: Text('Creditor', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Description', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Amount Due', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Due Date', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Day Of Month Due', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Autopay', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Paid', style: tabletextstyle()))),
//               TableCell(child: Center(child: Text('Actions', style: tabletextstyle()))),
//             ],
//           ),
//         ],
//       ),
//       SizedBox(
//         height: Get.height ,
//         width: Get.width ,
//         child: ListView.builder(
//           physics: NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: tableDataList.length,
//           itemBuilder: (context, index) {
//             final data = tableDataList[index];
//             return Table(
//               border: TableBorder.all(),
//               columnWidths: const {
//                 0: FixedColumnWidth(30),
//                 1: FixedColumnWidth(65),
//                 2: FixedColumnWidth(90),
//                 3: FixedColumnWidth(90),
//                 4: FixedColumnWidth(95),
//                 5: FixedColumnWidth(130),
//                 6: FixedColumnWidth(60),
//                 7: FixedColumnWidth(40),
//                 8: FixedColumnWidth(80),
//               },
//               children: [
//                 TableRow(
//                   decoration: BoxDecoration(
//                     color: index % 2 == 0 ? Color(0xffE01E02) : Color(0xff008000),
//                   ),
//                   children: [
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(
//                             data.type,
//                             style: tabletextstyle(),
//                           ),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(data.creditor, style: tabletextstyle()),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(data.description, style: tabletextstyle()),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(data.amountDue, style: tabletextstyle()),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(data.dueDate, style: tabletextstyle()),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: Text(data.dayOfMonthDue, style: tabletextstyle()),
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: data.autopay,
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(5),
//                           child: data.paid,
//                         ),
//                       ),
//                     ),
//                     TableCell(
//                       child: Center(
//                         child: Row(
//                           children: [
//                             SizedBox(width: 3.w),
//                             InkWell(
//                               onTap: () {
//                                 showModalBottomSheet(
//                                   context: context,
//                                   isScrollControlled: false,
//                                   builder: (BuildContext context) {
//                                     return DraggableScrollableSheet(
//                                       expand: false,
//                                       builder: (BuildContext context, ScrollController scrollController) {
//                                         return SingleChildScrollView(
//                                           controller: scrollController,
//                                           child: monthlyalertdialog(context, () {}),
//                                         );
//                                       },
//                                     );
//                                   },
//                                 );
//                               },
//                               child: Image.asset(
//                                 'assets/images/editicon.png',
//                                 height: 4.h,
//                                 width: 6.w,
//                               ),
//                             ),
//                             SizedBox(width: 2.w),
//                             InkWell(
//                               onTap: () {
//                                 // showModalBottomSheet(
//                                 //   context: context,
//                                 //   builder: (BuildContext context) {
//                                 //     return confirmdeletealertdialog(context);
//                                 //   },
//                                 // );
//                               },
//                               child: Image.asset(
//                                 'assets/images/deleteicon.png',
//                                 height: 4.h,
//                                 width: 6.w,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     ],
//   ),
// ),
                SizedBox(
                  height: 32.h,
                ),
                Center(
                    child: Text(
                  "Get Started by Adding Your Bills",
                  style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp,
                      color: const Color(0xff616161)),
                )),
              ],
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
                  bottom: 150,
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
                        backgroundColor: Colors.white,
                        elevation: 0,
                        mini: true,
                        onPressed: () {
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
                          //           child: monthlyalertdialog(context, () {}),
                          //         );
                          //       },
                          //     );
                          //   },
                          // );
                        homecontroller.cmonthlynamecontroller.value.clear();
                          homecontroller.cmonthlyamountduecontroller.value
                              .clear();
                          homecontroller.cmonthlydescriptioncontroller.value
                              .clear();
                          homecontroller.monthlybillduedate.value = null;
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
                                      child:
                                          monthlyalertdialog(context, () {}),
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
                  bottom: 80,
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
