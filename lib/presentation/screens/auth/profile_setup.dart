import 'package:flutter/material.dart';
import '../../../presentation/controllers/user_controller.dart';
import 'package:provider/provider.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Provider.of<UserController>(context);
    final nameCtrl = TextEditingController(text: userController.user?.fullName);

    return Scaffold(
      appBar: AppBar(title: const Text("Profile Setup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(label: Text("Full Name")),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final updated = userController.user!.copyWith(
                  fullName: nameCtrl.text,
                );

                await userController.updateProfile("token_here", updated);

                Navigator.pop(context);
              },
              child: userController.isLoading
                  ? CircularProgressIndicator()
                  : Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
