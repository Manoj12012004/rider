import 'package:flutter/material.dart';

class SelectDestinationScreen extends StatelessWidget {
  const SelectDestinationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Destination')),
      body: const Center(child: Text('Select Destination Screen')),
    );
  }
}
