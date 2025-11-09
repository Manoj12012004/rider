class ApiConstants {
  static const String baseUrl =
      'http://10.0.2.2:8000'; // For Android Emulator, points to localhost:3000

  // Auth endpoints
  static const String sendOtp = '/auth/send-otp';
  static const String verifyOtp = '/auth/verify-otp';
}
