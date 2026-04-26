import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import 'auth_storage.dart';

class MotorService {
  static Future<Map<String, dynamic>> getMotors(int page) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.motors}?page=$page&per_page=10"),
      headers: AuthStorage.authHeaders(),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception("Failed to load motors");
  }

  static Future<void> generateMotors(int total, {String? type}) async {
    final response = await http.post(
      Uri.parse(ApiConstants.generateMotor),
      headers: {
        "Content-Type": "application/json",
        ...AuthStorage.authHeaders(),
      },
      body: jsonEncode({
        "total": total,
        if (type != null && type.trim().isNotEmpty) "type": type.trim(),
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to generate motors");
    }
  }
}
