import 'package:flutter/material.dart';
import 'package:healthmate_app/features/health_records/pages/splash_screen.dart';
//import 'pages/splash_screen.dart'; // <-- must match folder/file

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // <- now Flutter will find it
    );
  }
}
