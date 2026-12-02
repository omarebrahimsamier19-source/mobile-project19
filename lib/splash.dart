import 'package:animate_do/animate_do.dart';
import 'package:final_ieee/onboarding.dart';
import 'package:final_ieee/Login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {

  @override
  void initState() {
    super.initState();
    checkOnboarding();
  }

  void checkOnboarding() async {

    final prefs = await SharedPreferences.getInstance();
    bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

    await Future.delayed(Duration(seconds: 3));

    if (seenOnboarding) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Login()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding()),
      );
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff54408C),
      body: Center(
        child: FadeInDown(
          child: Image.asset("assets/images/Bazar.png"),
        ),
      ),
    );
  }
}