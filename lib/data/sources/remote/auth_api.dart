import '../../../core/services/api_client.dart';
import '../../../core/constants/api_constants.dart';

class AuthApi {
  Future<bool> sendOtp(String phone) async {
    try {
      final res = await ApiClient.post(ApiConstants.sendOtp, {"phone": phone});
      return res.data["success"] == true;
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> verifyOtp(String phone, String otp) async {
    try {
      final res = await ApiClient.post(ApiConstants.verifyOtp, {
        "phone": phone,
        "otp": otp,
      });
      if (res.data["success"] == true) {
        return "token_value"; // Replace with actual token extraction logic
      } // JWT returned by backend
      return null;
    } catch (e) {
      rethrow;
    }
  }
}
