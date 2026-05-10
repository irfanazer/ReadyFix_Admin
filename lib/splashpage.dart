import 'dart:async';
import 'package:flutter/material.dart';
import 'authpage.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        _opacity = 1.0;
      });
    });

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const AuthPage(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA32E34),
      body: Center(
        child: AnimatedOpacity(
          duration: const Duration(seconds: 4),
          opacity: _opacity,
          child: Image.asset(
            'assets/readyfix.png',
            width: 150,
          ),
        ),
      ),
    );
  }
}