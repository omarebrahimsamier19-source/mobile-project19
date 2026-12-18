import 'dart:ui';
import 'package:final_ieee/data/database.dart';
import 'package:flutter/material.dart';
import 'package:final_ieee/data/app_state.dart';
import 'package:final_ieee/theme/app_theme.dart';
import 'package:final_ieee/screens/splash.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  connectDatabase();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: darkMode,
      builder: (context, dark, _) => MaterialApp(
        title: 'Bazar',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
        ),
        home: const Splash(),
      ),
    );
  }
}
