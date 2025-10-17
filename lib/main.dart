import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const SayangBarangApp());
}

class SayangBarangApp extends StatelessWidget {
  const SayangBarangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SayangBarang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Warna utama aplikasi
        primaryColor: Colors.pinkAccent,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.pinkAccent,
          secondary: Colors.black,
          brightness: Brightness.dark,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Poppins'),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pinkAccent,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
          ),
        ),
      ),
      // Halaman pertama aplikasi
      home: const SplashScreen(),
    );
  }
}
