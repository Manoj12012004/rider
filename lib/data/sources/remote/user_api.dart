import '../../../core/services/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../models/user_model.dart';

class UserApi {
  Future<UserModel> getProfile(String token) async {
    final res = await ApiClient.get(ApiEndpoints.userProfile);

    return UserModel.fromJson(res.data);
  }

  Future<bool> updateProfile(String token, UserModel user) async {
    final res = await ApiClient.put(ApiEndpoints.userProfile, user.toJson());

    return res.data["success"] == true;
  }
}
