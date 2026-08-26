import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:government_complaints/core/class/statuse_request.dart';
import 'package:government_complaints/core/services/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Crud {
  MyServices myServices = Get.find();

  //creat read update delete the forth method for database

  ///////////////////this one for log in reg and forgot passsssssssss

  Future<Either<StatusRequest, Map>> postData1(String linkurl, Map data) async {
    print("iam in crud");
    print("URL => $linkurl");
    print("Data => $data");

    try {
      var response = await http.post(
        Uri.parse(linkurl),
        body: data,
        headers: {"Accept": "application/json"},
      );

      print("Response Code: ${response.statusCode}");
      print("Response Body: ${response.body}");
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        dynamic responsebody = jsonDecode(response.body);
        return Right(responsebody);
      } else {
        print("Server Failure");
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print("Exception in CRUD => $e");
      return const Left(StatusRequest.serverFailure);
    }
  }

  //-----------------------------------------------post data with Images
  Future<Either<StatusRequest, Map>> postDataMultipart({
    required String linkurl,
    required Map<String, String> data, // القيم المدخلة من TextFormField
    List<File>? images, // الصور (اختياري)
  }) async {
    print("→ CRUD MULTIPART");
    print("URL => $linkurl");
    print("FIELDS => $data");
    print("IMAGES COUNT => ${images?.length ?? 0}");

    try {
      var uri = Uri.parse(linkurl);
      var request = http.MultipartRequest("POST", uri);

      // إضافة Header مع Token
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      request.headers.addAll({
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      });

      // إضافة القيم المدخلة من TextFormField
      request.fields.addAll(data);

      // إضافة الصور (إن وجدت)
      if (images != null && images.isNotEmpty) {
        for (int i = 0; i < images.length; i++) {
          var file = images[i];
          var multipartFile = await http.MultipartFile.fromPath(
            "files[$i]", // اسم الباراميتر داخل الباك اند
            file.path,
          );
          request.files.add(multipartFile);
        }
      }
      // إرسال الطلب
      var response = await request.send();
      var responseBody = await http.Response.fromStream(response);

      print("Status Code => ${response.statusCode}");
      print("Response => ${responseBody.body}");
      print("11111111111111");
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        final responseMap = jsonDecode(responseBody.body);
        print("00000000000000");
        return Right(responseMap);
      } else {
        print("Server Failure");
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print("Exception in Multipart CRUD => $e");
      return const Left(StatusRequest.serverFailure);
    }
  }

  //*-------------------------------------------- get complaints for citizen

  Future<Either<StatusRequest, List<Map<String, dynamic>>>>
  getAllComplaintsForCitizens(String linkUrl, int citizenId) async {
    try {
      // جلب التوكن
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      if (token == null || token.isEmpty) {
        return const Left(StatusRequest.serverFailure);
      }

      final headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      // إضافة citizen_id للـ URL
      final fullUrl = "$linkUrl$citizenId";

      print("GET request to: $fullUrl");
      print("Headers: $headers");

      // إرسال الطلب
      final response = await http.get(Uri.parse(fullUrl), headers: headers);

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if ([200, 201, 422, 405].contains(response.statusCode)) {
        final List<dynamic> responseBody = jsonDecode(response.body);

        // تحويل كل عنصر في القائمة إلى Map<String, dynamic>
        final List<Map<String, dynamic>> complaintsList = responseBody
            .map((e) => e as Map<String, dynamic>)
            .toList();
        print(complaintsList);
        return Right(complaintsList);
      } else {
        print('Server failure with status code: ${response.statusCode}');
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print("Error in getFullServicesResponse: $e");
      return const Left(StatusRequest.serverFailure);
    }
  }

  //-------------------------put data to update
  Future<Either<StatusRequest, dynamic>> updateBooking(
    String url,
    Map<String, dynamic> updatedData,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Content-Type': 'application/json', // نرسل البيانات كـ JSON
        'Authorization': 'Bearer $token',
      };

      // String url = "${AppLink.updateBooking}/$id"; // id في رابط الـ API

      var response = await http.put(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(updatedData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        dynamic responseBody = jsonDecode(response.body);
        return Right(responseBody);
      } else {
        print('Error: ${response.statusCode}');
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print('Exception: $e');
      return const Left(StatusRequest.serverFailure);
    }
  }

  //---------------------------------------------POST
  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data) async {
    print("iam in crud");
    print(linkurl);
    print(data);
    try {
      // if (await checkInternet()) {
      var response = await http.post(Uri.parse(linkurl), body: data);
      print("after response");
      debugPrint('im in crud ${response.statusCode}');
      print(response.body);
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');
        print(responsebody);

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  //-----------------------------------------------------
  Future<Either<StatusRequest, Map<String, dynamic>>> postEmailWithToken(
    String linkUrl,
    Map<String, dynamic> data,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      if (token == null || token.isEmpty) {
        return const Left(StatusRequest.serverFailure);
      }

      final headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json', // لأننا نرسل JSON
      };

      print('Sending POST to: $linkUrl');
      print('Token: $token');
      print('Data: $data');

      final response = await http.post(
        Uri.parse(linkUrl),
        headers: headers,
        body: jsonEncode(data), // تحويل Map إلى JSON String
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if ([200, 201, 422, 500, 405].contains(response.statusCode)) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);
        return Right(responseBody);
      } else {
        print('Server failure');
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print('Error in postEmailWithToken: $e');
      return const Left(StatusRequest.serverFailure);
    }
  }

  /////post and get list of map (location detail)
  Future<Either<StatusRequest, dynamic>> postDataAndGetListMap(
    String linkurl,
    Map data,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      print("token : ${token}");

      // if (await checkInternet()) {
      // Convert all values in the data map to strings
      print(data);
      Map<String, String> stringData = data.map(
        (key, value) => MapEntry(key.toString(), value.toString()),
      );
      print('iam in crud---------${stringData} ');
      var response = await http.post(
        Uri.parse(linkurl),
        headers: headers,
        body: stringData,
      );
      debugPrint('im in crud ${response.statusCode}');
      print(response);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 500 ||
          response.statusCode == 405) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class response body  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud class after response body $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  //-------------------------------------------------------new
  Future<Map<String, dynamic>> postBookingData(
    String linkurl,
    Map<String, dynamic> data,
  ) async {
    try {
      // جلب التوكن من SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      if (token == null) {
        return {"state": "failure", "message": "Token not found"};
      }

      // تهيئة الهيدر مع Authorization و JSON
      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      print("token : $token");
      print("Booking data: $data");

      // إرسال POST request
      var response = await http.post(
        Uri.parse(linkurl),
        headers: headers,
        body: jsonEncode(data),
      );

      print('HTTP status: ${response.statusCode}');
      print('Response body: ${response.body}');

      // التحقق من الاستجابة
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        return responseBody;
      } else {
        return {
          "state": "failure",
          "message": "Server failure with status ${response.statusCode}",
        };
      }
    } catch (e) {
      return {"state": "failure", "message": e.toString()};
    }
  }

  //to get a one map
  Future<Either<StatusRequest, Map>> getMethod(String linkurl) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Map<String, String> headers = {'Authorization': 'Bearer $token'};
    print(token);

    print('iam in crud getMethod');
    try {
      // if (await checkInternet()) {
      var response = await http.get(Uri.parse(linkurl), headers: headers);
      print('im in crud gettdata ${response.statusCode}');
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        Map responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  //to get a one map with id in urllllllllllll
  Future<Either<StatusRequest, Map>> getMethodById(
    String linkurl,
    String id,
  ) async {
    print('gettttttttttt');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      print(token);
      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      // if (await checkInternet()) {
      print("url---------------------->$linkurl/$id");
      var response = await http.get(Uri.parse('$linkurl$id'), headers: headers);
      print('im in crud gettdata ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        Map responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  Future<Either<StatusRequest, Map>> getMethodByIdInt(
    String linkurl,
    int id,
  ) async {
    print('gettttttttttt');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      print(token);
      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      // if (await checkInternet()) {
      print("url---------------------->$linkurl$id");
      var response = await http.get(Uri.parse('$linkurl$id'), headers: headers);
      print('im in crud gettdata ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        Map responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  Future<Either<StatusRequest, Map<String, dynamic>>> deleteMethod(
    String linkurl,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};

      var response = await http.delete(Uri.parse(linkurl), headers: headers);

      print('Delete request status code: ${response.statusCode}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print('Delete request response body: $responseBody');
        return Right(responseBody);
      } else {
        print('Failed to delete item');
        return Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print('Exception during delete request: $e');
      return Left(StatusRequest.serverFailure);
    }
  }

  //to get a list of maps
  Future<Either<StatusRequest, dynamic>> getListOfMapMethod(
    String linkUrl,
  ) async {
    try {
      // await SharedPreferences.getInstance();
      // String? token = prefs.getString("token");
      String? token =
          'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTAuMC4yLjI6ODAwMC9hcGkvY29tcExvZ2luIiwiaWF0IjoxNzIzODM0NzM2LCJleHAiOjE3MjQxOTQ3MzYsIm5iZiI6MTcyMzgzNDczNiwianRpIjoieWZiVzRVd2ZTcFp1Mm9vSyIsInN1YiI6IjIiLCJwcnYiOiJjZmU3ZWM5OWEyM2Y0Mzg4ZTdmMWQ1ZmI4NzA4Mzc1Yzg1NGVkYTY0In0.ipvxYzxgBTSAgz3S4ta3UfKJtlMY8IZn4bZXj27q65Y';

      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      print("token ${token}");
      // Get the response from the server
      var response = await http.get(Uri.parse(linkUrl), headers: headers);
      print(response.statusCode);
      // Check the status code
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        // Decode the response body
        dynamic responseBody = jsonDecode(response.body);
        print('resposbody : ${responseBody}');

        // Return the response body wrapped in a Right
        return Right(responseBody);
      } else {
        // Return a server failure wrapped in a Left
        return Left(StatusRequest.serverFailure);
      }
    } catch (_) {
      // Return a server failure wrapped in a Left in case of an exception
      return Left(StatusRequest.serverFailure);
    }
  }

  //to get a list of maps and take an ID in URL
  Future<Either<StatusRequest, dynamic>> getListOfMapMethodById(
    String linkUrl,
    int Id,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      // Get the response from the server
      var response = await http.get(
        Uri.parse('$linkUrl/$Id'),
        headers: headers,
      );

      // Check the status code
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        // Decode the response body
        dynamic responseBody = jsonDecode(response.body);

        // Return the response body wrapped in a Right
        return Right(responseBody);
      } else {
        // Return a server failure wrapped in a Left
        return Left(StatusRequest.serverFailure);
      }
    } catch (_) {
      // Return a server failure wrapped in a Left in case of an exception
      return Left(StatusRequest.serverFailure);
    }
  }

  // Method to get a list of strings like governorateeeeeeeeee
  Future<Either<StatusRequest, List<String>>> getListOfStrings(
    String linkUrl,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      var response = await http.get(Uri.parse(linkUrl), headers: headers);
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        // Decode the response body as a list of strings
        List<String> responseBody = List<String>.from(
          jsonDecode(response.body),
        );
        return Right(responseBody);
      } else {
        // Return a server failure wrapped in a Left
        return Left(StatusRequest.serverFailure);
      }
    } catch (_) {
      // Return a server failure wrapped in a Left in case of an exception
      return Left(StatusRequest.serverFailure);
    }
  }

  Future<Either<StatusRequest, Map>> postDataWithTokenAndId(
    String linkurl,
    Map data,
    int id,
  ) async {
    try {
      // if (await checkInternet()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};
      print('token : ${token}');
      print(data);
      print('iam in crude postDataWithToken');
      var response = await http.post(
        Uri.parse('$linkurl/$id'),
        body: data,
        headers: headers,
      );
      debugPrint('im in crud ${response.statusCode}');
      print(response);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 500 ||
          response.statusCode == 405) {
        print(' im in crud class11  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverFailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverFailure);
    }
  }

  Future<Either<StatusRequest, Map<String, dynamic>>> deleteMethodById(
    String linkurl,
    int id,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {'Authorization': 'Bearer $token'};

      var response = await http.delete(
        Uri.parse('$linkurl/$id'),
        headers: headers,
      );

      print('DeleteById request status code: ${response.statusCode}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print('DeleteById request response body: $responseBody');
        return Right(responseBody);
      } else {
        print('Failed to delete item');
        return Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print('Exception during delete request: $e');
      return Left(StatusRequest.serverFailure);
    }
  }

  // to get data with map
  Future<Either<StatusRequest, Map<String, dynamic>>> getUserProfile(
    String linkUrl,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      if (token == null || token.isEmpty) {
        return const Left(StatusRequest.serverFailure);
      }

      final headers = {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      };

      print("Sending GET request to: $linkUrl");
      print("Headers: $headers");

      final response = await http.get(Uri.parse(linkUrl), headers: headers);
      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if ([200, 201, 422, 405].contains(response.statusCode)) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);

        /// ✅ نتأكد أن المفتاح "data" موجود
        if (jsonData.containsKey('data')) {
          return Right(
            jsonData,
          ); // سترجع كل الرد، ويمكنك الوصول إلى data هكذا: response['data']
        } else {
          return const Left(StatusRequest.serverFailure);
        }
      } else {
        return const Left(StatusRequest.serverFailure);
      }
    } catch (e) {
      print("Error in getUserProfile: $e");
      return const Left(StatusRequest.serverFailure);
    }
  }
}
