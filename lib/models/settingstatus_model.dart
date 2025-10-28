import 'dart:convert';

SettingStatusModel? settingStatusModelFromJson(String str) => SettingStatusModel.fromJson(json.decode(str));

String settingStatusModelToJson(SettingStatusModel? data) => json.encode(data?.toJson());

class SettingStatusModel {
    bool? status;
    String? message;
    Data? data;

    SettingStatusModel({
        this.status,
        this.message,
        this.data,
    });

    factory SettingStatusModel.fromJson(Map<String, dynamic> json) => SettingStatusModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    bool? status;

    Data({
        this.status,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
    };
}
