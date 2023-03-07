import 'package:flutter/material.dart';
import 'dart:async';
import 'choose_device_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  void initState() {
    super.initState();
    startTime();
  }

  startTime() async {
    var duration = Duration(seconds: 2);
    return Timer(duration, navigateToDeviceScreen);
  }

  navigateToDeviceScreen() {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => ChooseDeviceScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //letter spacing in figma is basically px * 0.01em and 1 em to px is 0.16px so its current px size * 0.16 for letter spacing
          children: [Text("HOMEBREW", style: TextStyle(fontFamily: 'Norwester', color: Color(0xFFFFFFFF), fontSize: 48, letterSpacing: 7.68)), Text("Great Coffee at Home", style: TextStyle(fontFamily: 'Kollektif', color: Color(0xFFFFFFFF),fontSize: 18, letterSpacing: 2.88))],
        ),
      ),
      backgroundColor: Color(0xFF4C748B),
    );
  }
}
