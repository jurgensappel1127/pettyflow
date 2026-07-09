import 'package:flutter/material.dart';

import '../features/authentication/login_screen.dart';
import 'theme.dart';

class PettyFlowApp extends StatelessWidget {
  const PettyFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PettyFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const LoginScreen(),
    );
  }
}