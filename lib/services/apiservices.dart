import 'dart:convert';
import 'dart:io';

import 'package:cc_budget/constants/appconstnts.dart';
import 'package:cc_budget/utiles.dart/apilogutlis.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class HttpApiClient extends GetxService {
  final String _baseUrl = AppConstants.baseApiURL;

  String get baseUrl => _baseUrl;


/// DELETE METHOD
Future<http.Response> deleteFromServer({required String endPoint}) async {
  try {
    logData(message: 'Deleting Data');
    
    // Retrieve the token from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    
    logData(message: "TOKEN is $token");

    // Perform the DELETE request
    final response = await http.delete(
      Uri.parse('$baseUrl$endPoint'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    logData(message: 'DELETE REQUEST: $baseUrl$endPoint');
    logData(message: 'RESPONSE BODY: ${response.body}');
    
    return response;
  } catch (e) {
    logData(message: "Exception $e");
    rethrow;
  }
}


  ///GET METHOD
  Future<http.Response> getFromServer({required String endPoint}) async {
    try {
      logData(message: 'Fetching All Data');
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      logData(message: "TOKEN is $token");

      final response = await http.get(Uri.parse('$baseUrl$endPoint'),
          headers: {'Authorization': 'Bearer $token'});

      logData(message: 'GET REQUEST: $baseUrl$endPoint');
      logData(message: 'RESPONSE BODY: ${response.body}');

      return response;
    } catch (e) {
      logData(message: "Exeption $e");
      rethrow;
    }
  }

  ///POST METHOD
  Future<http.Response> postToServer(
      {required String endPoint, required Map<String, dynamic>? data}) async {
    try {
       final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      final response = await http.post(
        Uri.parse('$baseUrl$endPoint'),
        body: jsonEncode(data),
        headers: {'Authorization': 'Bearer $token',},
      );
      logData(message: 'POST REQUEST: $baseUrl$endPoint');
      logData(message: 'REQUEST BODY: $data');
      logData(message: 'RESPONSE BODY: ${response.body}');
      return response;
    } catch (e) {
      logData(message: "Exeption $e");
      rethrow;
    }
  }



  ///param post method
  ///POST METHOD
  Future<http.Response> parampostToServer(
      {required String endPoint}) async {
    try {
       final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      final response = await http.post(
        Uri.parse('$baseUrl$endPoint'),
        headers: {'Authorization': 'Bearer $token'},
      );
      logData(message: 'POST REQUEST: $baseUrl$endPoint');
      // logData(message: 'REQUEST BODY: $data');
      logData(message: 'RESPONSE BODY: ${response.body}');
      return response;
    } catch (e) {
      logData(message: "Exeption $e");
      rethrow;
    }
  }


  ////formdata post api 
  Future<http.Response> postformdataToServer(
    {required String endPoint, required Map<String, dynamic>? data}) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    var uri = Uri.parse('$baseUrl$endPoint');
    var request = http.MultipartRequest('POST', uri);

   
    request.headers['Authorization'] = 'Bearer $token';

    
    data?.forEach((key, value) {
      request.fields[key] = value.toString();
    });

    logData(message: 'POST REQUEST: $baseUrl$endPoint');
    logData(message: 'REQUEST BODY: $data');

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    logData(message: 'RESPONSE BODY: ${response.body}');
    return response;
  } catch (e) {
    logData(message: "Exception $e");
    rethrow;
  }
}

/////////post files methods
  Future<http.Response> postfilesToServer({
    required String endPoint,
    required Map<String, String>? data,
    required Map<String, dynamic> files,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl$endPoint'),
      );

      request.headers['Authorization'] = 'Bearer $token';

      // Handle files in the request
       for (var entry in files.entries) {
      String key = entry.key;
      dynamic value = entry.value;

      if (value is List<File?>) {
        for (var file in value.where((file) => file != null).cast<File>()) {
          request.files.add(await http.MultipartFile.fromPath(key, file.path));
        }
      } else if (value is File?) {
        if (value != null) {
          request.files.add(await http.MultipartFile.fromPath(key, value.path));
        }
      }
    }

      request.fields.addAll(data ?? {});

      var response = await request.send();
      return http.Response.fromStream(response);
    } catch (e) {
      logData(message: "Exeption $e");
      rethrow;
    }
  }
}





