import 'package:flutter/material.dart';
import '../../data/repositories/auth_repository.dart';

class AuthController with ChangeNotifier {
  final _repo = AuthRepository();

  bool isLoading = false;
  String? token;
  String? error;

  Future<bool> sendOtp(String phone) async {
    error = null;
    isLoading = true;
    notifyListeners();

    try {
      // final ok = await _repo.sendOtp(phone);
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay
      final ok = true; // Simulated success
      isLoading = false;
      notifyListeners();
      return ok;
    } catch (e) {
      isLoading = false;
      error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> verifyOtp(String phone, String otp) async {
    error = null;
    isLoading = true;
    notifyListeners();

    try {
      // token = await _repo.verifyOtp(phone, otp);
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simulate network delay
      token = "token_value"; // Simulated token
      isLoading = false;
      notifyListeners();
      return token != null;
    } catch (e) {
      isLoading = false;
      error = e.toString();
      notifyListeners();
      return false;
    }
  }
}
