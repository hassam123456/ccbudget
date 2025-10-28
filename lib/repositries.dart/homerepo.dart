// ignore_for_file: deprecated_member_use

import 'dart:io';
import 'package:cc_budget/constants/appconstnts.dart';
import 'package:cc_budget/models/getbilldetailbyid_model.dart';
import 'package:cc_budget/models/gettablebillmodels.dart';
import 'package:cc_budget/models/getuserprofiledata_model.dart';
import 'package:cc_budget/services/apiservices.dart';
import 'package:cc_budget/views/components.dart/snackbarcustom.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';

class HomeRepo extends GetxService {
  HttpApiClient apiClient;
  HomeRepo({required this.apiClient});

/////////create future bill api
  Future<void> createBill(
      {required String creaditorname,
      required String amountdue,
      required String description,
      required String duedate,
      required String autopay,
      required String type}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userId = prefs.getInt('userid');
      final mapdata = {
        "UserId": userId.toString(),
        "CreditorName": creaditorname.toString(),
        "AmountDue": amountdue.toString(),
        "Description": description.toString(),
        "Type": type.toString(),
        "DueDate": duedate.toString(),
        "AutoPay": autopay.toString(),
      };
      final res = await apiClient.postformdataToServer(
          endPoint: AppConstants.createbill, data: mapdata);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred.Please Try Again!');
    }
  }

  ////get profile data api
  Future<GetUserProfileDataModel?> getProfileData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userid = prefs.getInt('userid');
      final res = await apiClient.getFromServer(
        endPoint: "${AppConstants.getprofiledata}$userid",
      );
      if (res.statusCode == 200) {
        print(res.body);
        final listofprofiledata = getUserProfileDataModelFromJson(res.body);
        return listofprofiledata;
      } else {
        throw Exception("No data field found in the GetProfileData");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  ////get table bills api
  Future<GetUserTableBillsModel?> getTableBills({
    required String month,
    required String year,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userid = prefs.getInt('userid');
      final res = await apiClient.getFromServer(
        endPoint:
            "${AppConstants.gettablebills}?monthName=$month&UserId=$userid&year=$year",
      );
      if (res.statusCode == 200) {
        print(res.body);
        final listoftablebills = getUserTableBillsModelFromJson(res.body);
        return listoftablebills;
      } else {
        throw Exception("No data field found in the GetTableBills");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  ////pay bill api
  Future<void> payBill({required String id}) async {
    try {
      final res = await apiClient.getFromServer(
        endPoint: "${AppConstants.paybill}$id",
      );
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        // customSuccessSnackbar(message: message);
      } else {
        customErrorSnackbar(
            message: "An unexpected error occurred.Please Try Again");
        throw Exception("No data field found in the TableBills");
      }
    } catch (e) {
      customErrorSnackbar(
          message: "An unexpected error occurred.Please Try Again");
      throw Exception(e);
    }
  }

///////////delete bill api
  Future<void> deleteBill({required String billId}) async {
    try {
      final res = await apiClient.deleteFromServer(
        endPoint: "${AppConstants.deletebill}$billId",
      );
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final body = jsonDecode(res.body);
        final message = body['message'];
        customErrorSnackbar(message: message);
        throw Exception("Failed to delete the bill");
      }
    } catch (e) {
      customErrorSnackbar(
          message: "An unexpected error occurred.Please Try Again");
      throw Exception(e);
    }
  }

  ////get bill by id api
  Future<GetBillDetailByIdModel?> getBillById({
    required String id,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userid = prefs.getInt('userid');
      final res = await apiClient.getFromServer(
        endPoint: "${AppConstants.getbillbyid}$id?UserId=$userid",
      );
      if (res.statusCode == 200) {
        print(res.body);
        final listofbillbyid = getBillDetailByIdFromJson(res.body);
        return listofbillbyid;
      } else {
        throw Exception("No data field found in the GetBillDetailById");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

/////////update bill api
  Future<void> updateBill(
      {required String billid,
      required String creaditorname,
      required String amountdue,
      required String description,
      required String duedate,
      required String autopay,
      required String type}) async {
    try {
      final mapdata = {
        "CreditorName": creaditorname.toString(),
        "AmountDue": amountdue.toString(),
        "Description": description.toString(),
        "Type": type.toString(),
        "DueDate": duedate.toString(),
        "AutoPay": autopay.toString(),
      };
      final res = await apiClient.postformdataToServer(
          endPoint: "${AppConstants.updatebill}$billid", data: mapdata);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred.Please Try Again!');
    }
  }

/////////delete all bill api
  Future<void> deleteAllBill() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      int? userid = prefs.getInt('userid');
      final mapdata = {
        "userId": userid.toString(),
      };
      final res = await apiClient.postformdataToServer(
          endPoint: AppConstants.deleteallbill, data: mapdata);
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred.Please Try Again!');
    }
  }
// Future<void> backupDatabase() async {
//   try {
//     // Call your API to get the backup file info
//     final res = await apiClient.postformdataToServer(
//         endPoint: AppConstants.backupdatabase, data: null);
//     if (res.statusCode == 200) {
//       final body = jsonDecode(res.body);
//       final message = body['message'];
//       final backupFileName = body['backupFile'];

//       final fileurl = '${AppConstants.downloadbaseurl}$backupFileName';

//       // Get external storage directory
//       final externalDirectory = await getExternalStorageDirectory();
//       final ccbudgetDir = Directory('${externalDirectory?.path}/ccBudget');

//       // Create the directory if it doesn't exist
//       if (!await ccbudgetDir.exists()) {
//         await ccbudgetDir.create(recursive: true);
//       }

//       final filePath = '${ccbudgetDir.path}/$backupFileName';

//       // Download the file
//       await _downloadFile(fileurl, filePath);

//       // Show success message
//       Get.back();
//       customSuccessSnackbar(message: message);
//     } else {
//       final message = jsonDecode(res.body)['message'];
//       customErrorSnackbar(message: message);
//     }
//   } on SocketException {
//     customErrorSnackbar(message: 'No Internet Connection');
//   } catch (e, stacktrace) {
//     print('Unexpected error: $e');
//     print('Stacktrace: $stacktrace');
//     customErrorSnackbar(message: 'An unexpected error occurred. Please try again!');
//   }
// }
// Future<void> copyFileToExternalStorage(String fileName) async {
//   try {
//     final directory = await getApplicationDocumentsDirectory();
//     final internalDir = Directory('${directory.path}/ccBudget');
//     final externalDir = await getExternalStorageDirectory();
//     final externalBudgetDir = Directory('${externalDir?.path}/ccBudget');

//     // Create the directory if it doesn't exist
//     if (!await externalBudgetDir.exists()) {
//       await externalBudgetDir.create(recursive: true);
//     }

//     final sourceFilePath = '${internalDir.path}/$fileName';
//     final externalFilePath = '${externalBudgetDir.path}/$fileName';

//     final sourceFile = File(sourceFilePath);
//     final externalFile = File(externalFilePath);

//     if (await sourceFile.exists()) {
//       await sourceFile.copy(externalFilePath);
//       print('File copied to external storage at path: $externalFilePath');
//     } else {
//       print('Source file does not exist.');
//     }
//   } catch (e) {
//     print('Error copying file to external storage: $e');
//   }
// }

// Future<void> _downloadFile(String url, String savePath) async {
//   try {
//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final file = File(savePath);
//       await file.writeAsBytes(response.bodyBytes);
//       print('File downloaded and saved successfully.');

//       // Check if file exists
//       if (await file.exists()) {
//         print('File exists at path: $savePath');
//       } else {
//         print('File does not exist at path: $savePath');
//       }
//     } else {
//       throw 'Failed to download file: ${response.statusCode}';
//     }
//   } catch (e) {
//     print('Error downloading file: $e');
//     throw 'Could not download file: $e';
//   }
// }
/////////backup database api
  Future<void> backupDatabase() async {
    try {
      // Call the API to create the backup
      final res = await apiClient.postformdataToServer(
          endPoint: AppConstants.backupdatabase, data: null);

      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        final backupFileName = body['backupFile'];
        // customSuccessSnackbar(message: message);
        final downloadUrl = '${AppConstants.downloadbaseurl}$backupFileName';
        await _launchURL(downloadUrl);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please Try Again!');
    }
  }

  Future<void> _launchURL(String url) async {
    print('Launching URL: $url');
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch Download $url';
    }
  }

///////////////restore upload database file api
  Future<void> restoreDatabase(File restorefile) async {
    try {
      final res = await apiClient.postfilesToServer(
          endPoint: AppConstants.restoredatabase,
          data: null,
          files: {"backupFile": restorefile});
      if (res.statusCode == 200) {
        final body = jsonDecode(res.body);
        final message = body['message'];
        Get.back();
        // customSuccessSnackbar(message: message);
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      customErrorSnackbar(
          message: 'An unexpected error occurred.Please Try Again!');
    }
  }

/////////monthly expenses report  api
  Future<void> monthlyExpensesReport(String monthname, String year) async {
    try {
      await requestStoragePermission();
      final prefs = await SharedPreferences.getInstance();
      int? userid = prefs.getInt('userid');
      final mapdata = {
        "UserId": userid.toString(),
        "monthName": monthname.toString(),
        "year": year.toString()
      };
      final res = await apiClient.postformdataToServer(
          endPoint: AppConstants.monthlyexpensesreport, data: mapdata);

      if (res.statusCode == 200) {
       final directory = Platform.isAndroid
          ? await getExternalStorageDirectory()
          : await getApplicationDocumentsDirectory();

      if (directory == null) {
        customErrorSnackbar(message: 'Failed to access the storage directory.');
        return;
      }
      final directoryPath = Platform.isAndroid
          ? '${directory.path}/Download' 
          : directory.path;
      if (Platform.isAndroid) {
        final downloadDir = Directory(directoryPath);
        if (!await downloadDir.exists()) {
          await downloadDir.create(recursive: true);
        }
        final filePath = '$directoryPath/$monthname-$year-monthly_expenses_report.pdf';
        final file = File(filePath);
        await file.writeAsBytes(res.bodyBytes);
        print('File saved to: $filePath');
        // customSuccessSnackbar(message: 'File saved to Downloads folder: $filePath');
      } else {
        final filePath = '$directoryPath/$monthname-$year-monthly_expenses_report.pdf';
        final file = File(filePath);
        await file.writeAsBytes(res.bodyBytes);
        print('File saved to: $filePath');
        await Share.shareFiles([filePath], text: 'Here is your monthly expenses report.');
      }
      } else {
        final message = jsonDecode(res.body)['message'];
        customErrorSnackbar(message: message);
      }
    } on SocketException {
      customErrorSnackbar(message: 'No Internet Connection');
    } catch (e) {
      print(e);
      customErrorSnackbar(
          message: 'An unexpected error occurred. Please Try Again!');
    }
  }

  Future<void> requestStoragePermission() async {
    final status = await Permission.storage.status;
    if (!status.isGranted) {
      final result = await Permission.storage.request();
      if (result.isDenied) {
        print('Storage permission is denied');
      }
    }
  }
}
