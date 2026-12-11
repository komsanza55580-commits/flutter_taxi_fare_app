import 'package:flutter/material.dart';
import 'views/splash_sceen_ui.dart';
import 'views/taxi_fare_ui.dart';

void main() {
  runApp(const FlutterTaxiFareApp());
}

class FlutterTaxiFareApp extends StatelessWidget {
  const FlutterTaxiFareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Taxi Fare Calculator',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFEF7FF),
        // ถ้าใช้ฟอนต์ไทยของอาจารย์ (เช่น Prompt) ให้ประกาศใน pubspec.yaml แล้วเปิดบรรทัดนี้
        // fontFamily: 'Prompt',
      ),
      home: const SplashScreenUi(),
    );
  }
}