import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'screens/confirmation_screen.dart';
import 'screens/form_screen.dart';

void main() {
  runApp(const MyApp());
}

/// App root: registers the two named routes.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 15 - Navigation and Forms',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.form,
      routes: {
        AppRoutes.form: (context) => const FormScreen(),
        AppRoutes.confirmation: (context) => const ConfirmationScreen(),
      },
    );
  }
}
