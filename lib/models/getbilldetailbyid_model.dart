import 'dart:convert';

GetBillDetailByIdModel? getBillDetailByIdFromJson(String str) =>
    str.isEmpty ? null : GetBillDetailByIdModel.fromJson(json.decode(str));

String? getBillDetailByIdToJson(GetBillDetailByIdModel? data) =>
    data == null ? null : json.encode(data.toJson());

class GetBillDetailByIdModel {
  bool? status;
  String? message;
  Data? data;

  GetBillDetailByIdModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetBillDetailByIdModel.fromJson(Map<String, dynamic> json) =>
      GetBillDetailByIdModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  int? userId;
  String? creditorName;
  dynamic amountDue;
  String? description;
  DateTime? dueDate;
  String? type;
  int? autoPay;
  int? status;

  Data({
    this.id,
    this.userId,
    this.creditorName,
    this.amountDue,
    this.description,
    this.dueDate,
    this.type,
    this.autoPay,
    this.status,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        userId: json["userId"],
        creditorName: json["creditorName"],
        amountDue: json["amountDue"],
        description: json["description"],
        dueDate: DateTime.parse(json["dueDate"]),
        type: json["type"],
        autoPay: json["autoPay"],
        status: json["status"],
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
      };
}
