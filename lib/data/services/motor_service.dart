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
        // PERBAIKAN 1: Ubah key dari "type" menjadi "genre" agar sesuai dengan backend
        if (type != null && type.trim().isNotEmpty) "genre": type.trim(),
      }),
    );

    if (response.statusCode != 200) {
      // PERBAIKAN 2: Tangkap dan tampilkan pesan error asli dari Flask
      String errorMessage = "Failed to generate motors";
      try {
        final errorData = jsonDecode(response.body);
        if (errorData['error'] != null) {
          errorMessage = errorData['error'];
        }
      } catch (_) {}

      throw Exception("Server Error: $errorMessage");
    }
  }
}
