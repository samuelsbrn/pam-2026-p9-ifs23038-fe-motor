class ApiConstants {
  // Gunakan URL backend:
  static const String baseUrl = "http://127.0.0.1:5000";

  static const String login = "$baseUrl/auth/login";
  static const String motivations = "$baseUrl/motivations";
  static const String generateMotivation = "$baseUrl/motivations/generate";
  static const String motors = "$baseUrl/motors";
  static const String generateMotor = "$baseUrl/motors/generate";
}