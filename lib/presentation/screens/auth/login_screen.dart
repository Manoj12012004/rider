import 'package:flutter/material.dart';
import '../../../presentation/controllers/auth_controller.dart';
import '../../../app/routes.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(label: Text("Phone Number")),
            ),
            const SizedBox(height: 20),
            Consumer<AuthController>(
              builder: (context, auth, _) {
                return Column(
                  children: [
                    if (auth.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          auth.error!,
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ElevatedButton(
                      onPressed: auth.isLoading
                          ? null
                          : () async {
                              final ok = await auth.sendOtp(controller.text);
                              if (ok) {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.otp,
                                  arguments: controller.text.trim(),
                                );
                              }
                            },
                      child: auth.isLoading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text("Send OTP"),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
