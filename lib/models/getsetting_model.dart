// To parse this JSON data, do
//
//     final getSettingModel = getSettingModelFromJson(jsonString);

import 'dart:convert';

GetSettingModel? getSettingModelFromJson(String str) => GetSettingModel.fromJson(json.decode(str));

String getSettingModelToJson(GetSettingModel? data) => json.encode(data?.toJson());

class GetSettingModel {
    bool? status;
    String? message;
    Data? data;

    GetSettingModel({
        this.status,
        this.message,
        this.data,
    });

    factory GetSettingModel.fromJson(Map<String, dynamic>? json) => GetSettingModel(
        status: json?["status"],
        message: json?["message"],
        data: json?["data"] != null ? Data.fromJson(json?["data"]) : null,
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
    dynamic monthlyIncome;
    dynamic minBillAmount;
    dynamic maxBillAmount;
    dynamic dueDateLookAheadDays;
    dynamic fontSize;
    dynamic autoClear;

    Data({
        this.id,
        this.userId,
        this.monthlyIncome,
        this.minBillAmount,
        this.maxBillAmount,
        this.dueDateLookAheadDays,
        this.fontSize,
        this.autoClear,
    });

    factory Data.fromJson(Map<String, dynamic>? json) => Data(
        id: json?["id"],
        userId: json?["userId"],
        monthlyIncome: json?["monthlyIncome"],
        minBillAmount: json?["minBillAmount"],
        maxBillAmount: json?["maxBillAmount"],
        dueDateLookAheadDays: json?["dueDateLookAheadDays"],
        fontSize: json?["fontSize"],
        autoClear: json?["autoClear"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "monthlyIncome": monthlyIncome,
        "minBillAmount": minBillAmount,
        "maxBillAmount": maxBillAmount,
        "dueDateLookAheadDays": dueDateLookAheadDays,
        "fontSize": fontSize,
        "autoClear": autoClear,
    };
}
