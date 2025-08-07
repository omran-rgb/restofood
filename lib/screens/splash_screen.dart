import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:restofood/config.dart';
import 'package:restofood/home/home.dart';
import 'package:restofood/screens/get_started.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/logo.png",
              width: size.width * 0.8,
            )
                .animate(
                  onComplete: (v) {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                isSignup ? const Home() : GetStarted()));
                  },
                )
                .fadeIn(duration: const Duration(milliseconds: 1200))
                .fadeOut(
                    delay: const Duration(seconds: 2),
                    duration: const Duration(milliseconds: 800)),
          ],
        ),
      ),
    );
  }
}
