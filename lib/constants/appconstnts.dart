class AppConstants {
  static const baseApiURL = 'https://ccbudget.testingwebsitelink.com/';
  static const downloadbaseurl = 'https://ccbudget.testingwebsitelink.com/api/Backup/download/';
  static const signupendpoint = 'api/UserApi/registerd';
  static const loginendpoint = 'api/UserApi/login?';
  static const forgotpassword = 'api/UserApi/forgot-password?email=';
  static const verifyotp = 'api/UserApi/verify-otp?';
  static const resetpassword = 'api/UserApi/reset-password?';
  static const inappchangepassword = 'api/UserApi/change-password?';
  static const getsettingstatus = 'api/UserApi/settingStatus/';
  static const getsettingdata = 'api/UserApi/getBillNotification/';
  static const createsetting = 'api/UserApi/createBillNotification';
  static const createbill = 'api/UserApi/createBill';
  static const updatesetting = 'api/UserApi/updateBillNotification/';
  static const getprofiledata = 'api/UserApi/GetUsersProfile/';
  static const gettablebills = 'api/UserApi/getUserBillsApp';
  static const paybill = 'api/UserApi/billPayEntry/';
  static const deletebill = 'api/UserApi/DeleteBill/';
  static const getbillbyid = 'api/UserApi/getBillMonthly/';
  static const updatebill = 'api/UserApi/updateBill/';
  static const deleteallbill = 'api/UserApi/deleteAllBill';
  static const backupdatabase = 'api/Backup/backup';
  static const restoredatabase = 'api/Backup/restore';
  static const monthlyexpensesreport = 'api/UserApi/downloadUserBillsPdf';
  static const sociallogin = 'api/UserApi/googleLogin';
}
