import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

class UserController with ChangeNotifier {
  final _repo = UserRepository();

  UserModel? user;
  bool isLoading = false;

  Future<void> fetchProfile(String token) async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay
    user = UserModel(id: "id1", fullName: "Test User", phone: "1234567890");
    // user = await _repo.getProfile(token);
    isLoading = false;
    notifyListeners();
  }

  Future<bool> updateProfile(String token, UserModel updated) async {
    isLoading = true;
    notifyListeners();

    final success = await _repo.updateProfile(token, updated);

    if (success) user = updated;

    isLoading = false;
    notifyListeners();

    return success;
  }

  Future<void> copyWith(String fullName) async {
    if (user != null) {
      user = user!.copyWith(fullName: fullName);
      notifyListeners();
    }
  }
}
