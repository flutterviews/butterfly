import 'package:butterfly/painters/background_code.dart';
import 'package:butterfly/widgets/butterfly.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF0f1419),
        body: CustomPaint(
          painter: BackgroundCodePainter(),
          child: Padding(padding: const EdgeInsets.symmetric(vertical: 40), child: FlutterViewsLogo()),
        ),
      ),
    );
  }
}
