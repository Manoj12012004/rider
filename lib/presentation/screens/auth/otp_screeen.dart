import 'package:flutter/material.dart';
import '../../../presentation/controllers/auth_controller.dart';
import '../../../app/routes.dart';
import '../../../presentation/controllers/user_controller.dart';
import 'package:provider/provider.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Safely read the phone argument. It can be null (e.g. after a hot-reload
    // or if the route was pushed without arguments). Handle that case to
    // avoid the "type 'Null' is not a subtype of type 'String'" cast error.
    final phone = ModalRoute.of(context)?.settings.arguments as String?;
    final otpCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: otpCtrl,
              decoration: const InputDecoration(label: Text("OTP")),
            ),
            const SizedBox(height: 20),
            Consumer<AuthController>(
              builder: (context, auth, _) {
                // If phone is null, we can't proceed. Show an error and allow
                // the user to go back to the login screen.
                if (phone == null) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'No phone number provided. Please go back and try again.',
                        style: TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Back to Login'),
                      ),
                    ],
                  );
                }

                return ElevatedButton(
                  onPressed: auth.isLoading
                      ? null
                      : () async {
                          final ok = await auth.verifyOtp(phone, otpCtrl.text);

                          if (ok) {
                            // token should be non-null when ok == true, but guard
                            // defensively to avoid runtime exceptions.
                            final token = auth.token;
                            if (token != null) {
                              Provider.of<UserController>(
                                context,
                                listen: false,
                              ).fetchProfile(token);

                              Navigator.pushReplacementNamed(
                                context,
                                AppRoutes.home,
                              );
                            } else {
                              // Show a simple error if token unexpectedly null.
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Authentication failed: missing token.',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                  child: auth.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text("Verify"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
