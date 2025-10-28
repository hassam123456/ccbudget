// To parse this JSON data, do
//
//     final getUserTableBillsModel = getUserTableBillsModelFromJson(jsonString);

import 'dart:convert';

GetUserTableBillsModel? getUserTableBillsModelFromJson(String str) =>
    GetUserTableBillsModel.fromJson(json.decode(str));

String getUserTableBillsModelToJson(GetUserTableBillsModel? data) =>
    json.encode(data?.toJson());

class GetUserTableBillsModel {
  bool? status;
  String? message;
  List<Datum>? data;
  dynamic monthlyIncome;
  dynamic userPaidAmount;
  dynamic userExpenses;
  dynamic userBalance;
  dynamic paid;

  GetUserTableBillsModel({
    this.status,
    this.message,
    this.data,
    this.monthlyIncome,
    this.userPaidAmount,
    this.userExpenses,
    this.userBalance,
    this.paid,
  });

  factory GetUserTableBillsModel.fromJson(Map<String, dynamic>? json) =>
      GetUserTableBillsModel(
        status: json?["status"],
        message: json?["message"],
        data: json?["data"] != null && json?["data"] is List
            ? List<Datum>.from(json?["data"].map((x) => Datum.fromJson(x)))
            : [], // Handle empty array or null case
        monthlyIncome: json?["monthlyIncome"],
        userPaidAmount: json?["userPaidAmount"],
        userExpenses: json?["userExpenses"],
        userBalance: json?["userBalance"],
        paid: json?["paid"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data != null
            ? List<dynamic>.from(data!.map((x) => x.toJson()))
            : [], // Ensure data is serialized as an empty array if null
        "monthlyIncome": monthlyIncome,
        "userPaidAmount": userPaidAmount,
        "userExpenses": userExpenses,
        "userBalance": userBalance,
        "paid": paid,
      };
}

class Datum {
  int? id;
  int? userId;
  String? creditorName;
  dynamic amountDue;
  String? description;
  DateTime? dueDate;
  String? type;
  int? autoPay;
  int? status;
  List<UserPaymentEntry>? userPaymentEntrys;

  Datum({
    this.id,
    this.userId,
    this.creditorName,
    this.amountDue,
    this.description,
    this.dueDate,
    this.type,
    this.autoPay,
    this.status,
    this.userPaymentEntrys,
  });

  factory Datum.fromJson(Map<String, dynamic>? json) => Datum(
        id: json?["id"],
        userId: json?["userId"],
        creditorName: json?["creditorName"],
        amountDue: json?["amountDue"],
        description: json?["description"],
        dueDate: json?["dueDate"] != null
            ? DateTime.parse(json?["dueDate"])
            : null,
        type: json?["type"],
        autoPay: json?["autoPay"],
        status: json?["status"],
        userPaymentEntrys: json?["userPaymentEntrys"] != null
            ? List<UserPaymentEntry>.from(json?["userPaymentEntrys"]
                .map((x) => UserPaymentEntry.fromJson(x)))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "creditorName": creditorName,
        "amountDue": amountDue,
        "description": description,
        "dueDate": dueDate?.toIso8601String(),
        "type": type,
        "autoPay": autoPay,
        "status": status,
        "userPaymentEntrys": userPaymentEntrys != null
            ? List<dynamic>.from(userPaymentEntrys!.map((x) => x.toJson()))
            : [],
      };
}

class UserPaymentEntry {
  int? id;
  int? userBillId;
  DateTime? dueDate;
  int? status;
  dynamic amount;

  UserPaymentEntry({
    this.id,
    this.userBillId,
    this.dueDate,
    this.status,
    this.amount,
  });

  factory UserPaymentEntry.fromJson(Map<String, dynamic>? json) =>
      UserPaymentEntry(
        id: json?["id"],
        userBillId: json?["userBillId"],
        dueDate: json?["dueDate"] != null
            ? DateTime.parse(json?["dueDate"])
            : null,
        status: json?["status"],
        amount: json?["amount"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "userBillId": userBillId,
        "dueDate": dueDate != null
            ? "${dueDate!.year.toString().padLeft(4, '0')}-${dueDate!.month.toString().padLeft(2, '0')}-${dueDate!.day.toString().padLeft(2, '0')}"
            : null,
        "status": status,
        "amount": amount,
      };
}
