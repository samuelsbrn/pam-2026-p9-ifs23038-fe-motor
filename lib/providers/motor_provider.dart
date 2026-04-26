import 'package:flutter/material.dart';

import '../data/models/motor_model.dart';
import '../data/services/motor_service.dart';

class MotorProvider extends ChangeNotifier {
  final List<Motor> motors = [];

  int page = 1;
  bool isLoading = false;
  bool hasMore = true;
  bool isGenerating = false;
  String? errorMessage;

  Future<void> fetchMotors() async {
    if (isLoading || !hasMore) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await MotorService.getMotors(page);
      final data = result["data"] as List<dynamic>;

      if (data.isEmpty) {
        hasMore = false;
      } else {
        motors.addAll(data.map((item) => Motor.fromJson(item)).toList());
        page++;
      }
    } catch (_) {
      errorMessage = "Gagal memuat data motor";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> generate(int total, {String? type}) async {
    isGenerating = true;
    errorMessage = null;
    notifyListeners();

    try {
      await MotorService.generateMotors(total, type: type);

      motors.clear();
      page = 1;
      hasMore = true;

      await fetchMotors();
    } catch (_) {
      errorMessage = "Gagal generate motor";
    } finally {
      isGenerating = false;
      notifyListeners();
    }
  }
}
