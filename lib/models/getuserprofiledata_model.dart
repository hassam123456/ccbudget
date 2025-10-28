// To parse this JSON data, do
//
//     final getUserProfileDataModel = getUserProfileDataModelFromJson(jsonString);

import 'dart:convert';

GetUserProfileDataModel? getUserProfileDataModelFromJson(String str) => GetUserProfileDataModel.fromJson(json.decode(str));

String getUserProfileDataModelToJson(GetUserProfileDataModel? data) => json.encode(data?.toJson());

class GetUserProfileDataModel {
    bool? status;
    String? message;
    Data? data;

    GetUserProfileDataModel({
        this.status,
        this.message,
        this.data,
    });

    factory GetUserProfileDataModel.fromJson(Map<String, dynamic>? json) => GetUserProfileDataModel(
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
    String? name;
    String? email;

    Data({
        this.id,
        this.name,
        this.email,
    });

    factory Data.fromJson(Map<String, dynamic>? json) => Data(
        id: json?["id"],
        name: json?["name"],
        email: json?["email"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
    };
}
