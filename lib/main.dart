import 'package:flutter/material.dart';
import 'screens/auth_screens.dart';

void main() {
  runApp(const TercesApp());
}

class TercesApp extends StatelessWidget {
  const TercesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Terces',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF333333), // Fundo cinza escuro
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4FC3F7), // Azul claro dos botões
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}