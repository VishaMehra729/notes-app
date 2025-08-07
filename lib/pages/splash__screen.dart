import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final String appName = 'NoteShaala';
  String displayText = '';
  int _charIndex = 0;
  final Duration charDelay = const Duration(milliseconds: 150);

  @override
  void initState() {
    super.initState();
    _startTypewriter();

    // Navigate to MainPage after exactly 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacementNamed(context, '/main');
    });
  }

  void _startTypewriter() {
    Timer.periodic(charDelay, (timer) {
      if (_charIndex < appName.length) {
        setState(() {
          displayText += appName[_charIndex];
          _charIndex++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.sticky_note_2_outlined,
              size: 80,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 20),
            Text(
              displayText,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
                fontFamily: 'Fredoka',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Vishal Mehra from India, Jaipur',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
