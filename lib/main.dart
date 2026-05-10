import 'package:flutter/material.dart';
import 'splashpage.dart';

void main() {
  runApp(const ReadyFixApp());
}

class ReadyFixApp extends StatelessWidget {
  const ReadyFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ReadyFix",
      home: const SplashPage(),
    );
  }
}