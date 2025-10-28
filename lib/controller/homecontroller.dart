import 'dart:io';

import 'package:cc_budget/models/getbilldetailbyid_model.dart';
import 'package:cc_budget/models/gettablebillmodels.dart';
import 'package:cc_budget/models/getuserprofiledata_model.dart';
import 'package:cc_budget/repositries.dart/homerepo.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final HomeRepo homeRepo;
  HomeController({required this.homeRepo});

// ///////select create monthly due date dropdown
// final List<String> daymonthlist = [];

// void getmonthDaysList() {
//   DateTime now = DateTime.now();
//   int daysInMonth = DateTime(now.year, now.month + 1, 0).day;
//   daymonthlist.clear();
//   daymonthlist.addAll(List.generate(daysInMonth, (i) => (i + 1).toString()));
// }

//   var daymonthdue = Rxn<String>();

//   void updateDayMonthDue(String? value) {
//     daymonthdue.value = value;
//   }

////create bill api
/////add monthly bill date
  var futurebillduedate = Rxn<String>();
  var monthlybillduedate = Rxn<String>();
  final futureformkey = GlobalKey<FormState>();
  final monthlyformkey = GlobalKey<FormState>();
  void updateaddMonthlyBillDueDate(DateTime date) {
    String formattedDate = '${date.year.toString()}-'
        '${date.month.toString()}-'
        '${date.day.toString()}';
    monthlybillduedate.value = formattedDate;
  }

/////add future bill date
  void updateaddFutureBillDueDate(DateTime date) {
    String formattedDate = '${date.year.toString()}-'
        '${date.month.toString()}-'
        '${date.day.toString()}';
    futurebillduedate.value = formattedDate;
  }

//////////day of month due
  var addmonthlybilldueday = Rxn<String>();

  void selectedaddmonthlybilldueday(String? value) {
    addmonthlybilldueday.value = value;
    DateTime currentDate = DateTime.now();
    int selectedDay = int.parse(value!);
    DateTime selectedDate = DateTime(
      currentDate.year,
      currentDate.month,
      selectedDay,
    );
    String formattedDate = '${selectedDate.year.toString().padLeft(4, '0')}-'
        '${selectedDate.month.toString().padLeft(2, '0')}-'
        '${selectedDate.day.toString().padLeft(2, '0')}';
    monthlybillduedate.value = formattedDate;
  }


///////update day of month due
  var updatemonthlybilldueday = Rxn<String>();

  void selectedupdatemonthlybilldueday(String? value) {
    updatemonthlybilldueday.value = value;
    DateTime currentDate = DateTime.now();
    int selectedDay = int.parse(value!);
    DateTime selectedDate = DateTime(
      currentDate.year,
      currentDate.month,
      selectedDay,
    );
    String formattedDate = '${selectedDate.year.toString().padLeft(4, '0')}-'
        '${selectedDate.month.toString().padLeft(2, '0')}-'
        '${selectedDate.day.toString().padLeft(2, '0')}';
    updatemonthlybillduedate.value = formattedDate;
  }
////////create monthly
  final cmonthlynamecontroller = TextEditingController().obs;
  final cmonthlyamountduecontroller = TextEditingController().obs;
  final cmonthlydescriptioncontroller = TextEditingController().obs;
////////create future
  final cfuturenamecontroller = TextEditingController().obs;
  final cfutureamountduecontroller = TextEditingController().obs;
  final cfuturedescriptioncontroller = TextEditingController().obs;
  RxBool createbillloading = false.obs;

  Future<void> createBill(
      {required String name,
      required String amount,
      required String description,
      required String type,
      required String autopay,
      required String duedate}) async {
    try {
      createbillloading.value = true;
      await homeRepo.createBill(
          creaditorname: name.toString(),
          amountdue: amount.toString(),
          description: description.toString(),
          duedate: duedate.toString(),
          autopay: autopay.toString(),
          type: type.toString());

      createbillloading.value = false;
    } finally {
      createbillloading.value = false;
    }
  }

/////get profile data api
  final Rx<GetUserProfileDataModel?> getprofiledata =
      Rx<GetUserProfileDataModel?>(null);
  var getprofiledataloading = false.obs;
  getProfileData() async {
    try {
      getprofiledataloading(true);
      await homeRepo.getProfileData().then((value) {
        getprofiledata.value = value;
        getprofiledataloading(false);
      });
    } catch (e) {
      getprofiledataloading(false);
    }
  }

/////get table bills apis
  final Rx<GetUserTableBillsModel?> gettablebills =
      Rx<GetUserTableBillsModel?>(null);
  var gettablebillsloading = false.obs;
  getTableBills({
    required String month,
    required String year,
  }) async {
    try {
      gettablebills.value = null;
      gettablebillsloading(true);
      await homeRepo.getTableBills(month: month, year: year).then((value) {
        gettablebills.value = value;
        gettablebillsloading(false);
      });
    } catch (e) {
      gettablebillsloading(false);
    }
  }

///////////paybill api
  RxBool paybillloading = false.obs;
  Future<void> payBill({required String id}) async {
    try {
      paybillloading.value = true;
      await homeRepo.payBill(id: id);

      paybillloading.value = false;
    } finally {
      paybillloading.value = false;
    }
  }

///////////deletebill api
  RxBool deletebillloading = false.obs;
  Future<void> deleteBill({required String id}) async {
    try {
      deletebillloading.value = true;
      await homeRepo.deleteBill(billId: id);

      deletebillloading.value = false;
    } finally {
      deletebillloading.value = false;
    }
  }

/////get bill by id api
  final Rx<GetBillDetailByIdModel?> getbillbyid =
      Rx<GetBillDetailByIdModel?>(null);
  var getbillbyidloading = false.obs;
  getBillById({required String id}) async {
    try {
      getbillbyidloading(true);
      await homeRepo.getBillById(id: id).then((value) {
        getbillbyid.value = value;
        getbillbyidloading(false);
      });
    } catch (e) {
      getbillbyidloading(false);
    }
  }

//////////update monthly bill api
  // var futurebillduedate = Rxn<String>();
  var updatemonthlybillduedate = Rxn<String>();
  void updateMonthlyBillDueDate(DateTime date) {
    String formattedDate = '${date.year.toString()}-'
        '${date.month.toString()}-'
        '${date.day.toString()}';
    updatemonthlybillduedate.value = formattedDate;
  }

  var updatefuturebillduedate = Rxn<String>();
  void updateFutureBillDueDate(DateTime date) {
    String formattedDate = '${date.year.toString()}-'
        '${date.month.toString()}-'
        '${date.day.toString()}';
    updatefuturebillduedate.value = formattedDate;
  }

/////checkbox update monthly auto pay
  var updateisCheckedmonthlyautopay = false.obs;
  void updateCheckboxisCheckedmonthlyautopay(bool? value) {
    updateisCheckedmonthlyautopay.value = value ?? false;
  }

/////checkbox update future auto pay
  var updateisCheckedfutureautopay = false.obs;
  void updateCheckboxisCheckedfutureautopay(bool? value) {
    updateisCheckedfutureautopay.value = value ?? false;
  }

/////checkbox paid table bill
  var updateisCheckedpaidbill = false.obs;
  void updateCheckboxispaidbill(bool? value) {
    updateisCheckedpaidbill.value = value ?? false;
  }

////////update monthly
  final upmonthlynamecontroller = TextEditingController().obs;
  final upmonthlyamountduecontroller = TextEditingController().obs;
  final upmonthlydescriptioncontroller = TextEditingController().obs;
////////update future
  final upfuturenamecontroller = TextEditingController().obs;
  final upfutureamountduecontroller = TextEditingController().obs;
  final upfuturedescriptioncontroller = TextEditingController().obs;
  RxBool updatebillloading = false.obs;

  Future<void> updateBill(
      {required String billid,
      required String upcreaditorname,
      required String upamount,
      required String description,
      required String type,
      required String autopay,
      required String duedate}) async {
    try {
      updatebillloading.value = true;
      await homeRepo.updateBill(
          billid: billid.toString(),
          creaditorname: upcreaditorname.toString(),
          amountdue: upamount.toString(),
          description: description.toString(),
          duedate: duedate.toString(),
          autopay: autopay.toString(),
          type: type.toString());

      updatebillloading.value = false;
    } finally {
      updatebillloading.value = false;
    }
  }

///////////delete all bill api
  RxBool deleteallbilloading = false.obs;
  Future<void> deleteAllBill() async {
    try {
      deleteallbilloading.value = true;
      await homeRepo.deleteAllBill();

      deleteallbilloading.value = false;
    } finally {
      deleteallbilloading.value = false;
    }
  }

  ///////////backupdatabase  api
  RxBool backupdatabaseloading = false.obs;
  Future<void> backupDatabase() async {
    try {
      backupdatabaseloading.value = true;
      await homeRepo.backupDatabase();

      backupdatabaseloading.value = false;
    } finally {
      backupdatabaseloading.value = false;
    }
  }

  ///////////restoredatabase   api
  var restoredatabasesqlfile = Rx<File?>(null);
  RxString? selecteddatabasefilename = ''.obs;
  RxBool restoredatabaseloading = false.obs;
  Future<void> restoreDatabase() async {
    try {
      restoredatabaseloading.value = true;
      await homeRepo.restoreDatabase(restoredatabasesqlfile.value!);

      restoredatabaseloading.value = false;
    } finally {
      restoredatabaseloading.value = false;
    }
  }

////////Pick sql file
  Future<void> pickSQLFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.any,
      );

      if (result != null && result.files.single.path != null) {
        File file = File(result.files.single.path!);
        if (file.path.endsWith('.sql')) {
          restoredatabasesqlfile.value = file;
          String filePath = file.path;
          selecteddatabasefilename?.value = filePath.split('/').last;
          print('SQL file selected: ${file.path}');
        } else {
          customErrorSnackbar(message: 'Please Select Database SQL file');
        }
      } else {
        customErrorSnackbar(message: 'No file selected or invalid file.');
      }
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please Try Again!');
      print('Error picking file: $e');
    }
  }

  ///////////monthly expense report
  RxBool monthlyexpensesloading = false.obs;
  Future<void> monthlyExpensesReport(String month, String year) async {
    try {
      monthlyexpensesloading.value = true;
      await homeRepo.monthlyExpensesReport(month, year);

      monthlyexpensesloading.value = false;
    } finally {
      monthlyexpensesloading.value = false;
    }
  }

/////////////font size logic
int maptableFontSize(int fontSize) {
  switch (fontSize) {
    case 8:
      return 14;
    case 9:
      return 15;
    case 10:
      return 16;
    case 11:
      return 17;
    case 12:
      return 18;
    default:
      return 14; 
  }
}


/////////////////future not display 
bool shouldShowFTypeBill(DateTime? dueDate) {
  if (dueDate == null) {
    return false; // Or true, based on your needs
  }
  
  final now = DateTime.now();
  final currentMonth = now.month;
  return dueDate.year == now.year && dueDate.month == currentMonth;
}

}
