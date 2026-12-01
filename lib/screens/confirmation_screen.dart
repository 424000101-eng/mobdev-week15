import 'package:flutter/material.dart';

import '../models/registration_args.dart';

/// Confirmation screen (route "/confirmation").
class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the arguments passed by Navigator.pushNamed().
    final args = ModalRoute.of(context)?.settings.arguments;

    return Scaffold(
      appBar: AppBar(title: const Text('Confirmation')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: args is RegistrationArgs
              ? _buildDetails(context, args)
              : const Center(child: Text('No registration data received.')),
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context, RegistrationArgs args) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Registration Submitted',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Text('Full Name: ${args.name}', style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 8),
        Text(
          'Email Address: ${args.email}',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 32),
        OutlinedButton(
          key: const Key('backButton'),
          onPressed: () => Navigator.pop(context),
          child: const Text('Back'),
        ),
      ],
    );
  }
}
