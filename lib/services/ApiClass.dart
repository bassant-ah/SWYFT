import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:swimmer_app/services/loginResult.dart';

final String URL =
    "https://swyft-backend-production-4ca5b533.up.railway.app/api/auth/login";

class API {
  Future<LoginResult> Login({
    required String email,
    required String password,
  }) async {
    try {
      http.Response response = await http.post(
        Uri.parse(URL),
        body: jsonEncode(<String, String>{
          "email": email,
          "password": password,
        }),
        headers: {"Content-Type": "application/json", "Accept": "*/*"},
      );
      final body = jsonDecode(response.body);
      print("Status: ${response.statusCode}");
      print("Body: ${response.body}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return LoginResult(
          success: true,
          statusCode: response.statusCode,
          data: body,
        );
      } else {
        return LoginResult(
          success: false,
          statusCode: response.statusCode,
          message: body["message"]?.toString(),
        );
      }
    } catch (e) {
      return LoginResult(
        success: false,
        statusCode: 0,
        message: "Network error, check your connection",
      );
    }
  }
}
