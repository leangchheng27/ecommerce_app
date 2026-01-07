import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();  // Run ONLY ONCE when widget created 
  }

  Future<void> _initializeApp() async {
    await Future.delayed(const Duration(seconds: 6));
    
    FlutterNativeSplash.remove();

    // Give it a moment to render, then navigate
    await Future.delayed(const Duration(milliseconds: 500));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your logo/icon here
            Image(
              image: AssetImage('assets/ecommerce_logo.png'), 
              width: 150, 
              height: 150
            ),
          ],
        ),
      ),
    );
  }
}