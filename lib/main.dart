import 'package:flutter/material.dart';
import 'package:restofood/config.dart';
import 'package:restofood/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RestoFood',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
        fontFamily: 'lamasan',
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
