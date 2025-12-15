import 'package:flutter/material.dart';
import 'package:take_exam/core/gen/assets.gen.dart';
import 'package:take_exam/features/onboarding_splash/screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnboardingScreen( )),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundImage.provider())
        ),
        child: Center(
          child: Assets.images.logo.image(width: 121, height: 59)
        ),
      ),
    );
  }
}
