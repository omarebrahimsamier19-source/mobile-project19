import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/data/database.dart';
import 'package:final_ieee/screens/home.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/onboarding.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    goToOnboarding();
  }

  void goToOnboarding() async {
    await Future.delayed(const Duration(seconds: 2));
    final loggedIn = await restoreSession();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => loggedIn ? const Home() : const Onboarding()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: FadeInDown(child: Image.asset("assets/images/Bazar.png")),
      ),
    );
  }
}
