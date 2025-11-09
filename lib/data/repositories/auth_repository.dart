import '../sources/remote/auth_api.dart';

class AuthRepository {
  final _api = AuthApi();

  Future<bool> sendOtp(String phone) => _api.sendOtp(phone);

  Future<String?> verifyOtp(String phone, String otp) =>
      _api.verifyOtp(phone, otp);
}
