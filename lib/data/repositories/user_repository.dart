import '../sources/remote/user_api.dart';
import '../models/user_model.dart';

class UserRepository {
  final _api = UserApi();

  Future<UserModel> getProfile(String token) => _api.getProfile(token);

  Future<bool> updateProfile(String token, UserModel user) =>
      _api.updateProfile(token, user);
}
