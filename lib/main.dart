// File: lib/main.dart

import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gig Manager',
      theme: ThemeData(
        // Menggunakan Electric Blue sebagai warna dasar
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF007BFF)),
        useMaterial3: true,
        // Tema untuk semua input field
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(10.0),
            ), // Sudut lebih membulat
            borderSide: BorderSide(color: Colors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            borderSide: BorderSide(
              color: Color(0xFF007BFF),
              width: 2.0,
            ), // Warna primary saat fokus
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: 16.0,
            horizontal: 16.0,
          ),
          labelStyle: TextStyle(
            color: Color(0xFF6C757D),
          ), // Medium Gray untuk label
          hintStyle: TextStyle(
            color: Color(0xFFADB5BD),
          ), // Light Gray untuk hint
        ),
        // Tema untuk semua Elevated Button
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(
              0xFF007BFF,
            ), // Background Biru Elektrik
            foregroundColor: Colors.white, // Teks Putih
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0), // Sudut lebih membulat
            ),
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // Tema untuk TextButton (untuk link "Daftar")
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF007BFF), // Teks Biru Elektrik
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}
