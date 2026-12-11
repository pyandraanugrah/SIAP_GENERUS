import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';

class SiapGenerusApp extends StatelessWidget {
  final FirebaseAuth? auth;

  const SiapGenerusApp({super.key, this.auth});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIAP-GENERUS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: LoginScreen(auth: auth),
    );
  }
}
