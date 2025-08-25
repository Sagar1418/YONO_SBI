import 'package:flutter/material.dart';
import '../routes.dart';

class SplashScreen extends StatefulWidget {
  @override _SplashScreenState createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Center(
          child: Container(
  width: 120,
  height: 120,                // match your width (or let it size itself)
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),   // rounds all corners
    boxShadow: [
      BoxShadow(
        color: Colors.black26,                  // soft black shadow
        blurRadius: 8,                          // how much it blurs
        offset: Offset(0, 4),                   // x,y offset
      ),
    ],
    image: DecorationImage(
      image: AssetImage('assets/logo_sbi.png'),
      fit: BoxFit.cover,                       // cover the box
    ),
  ),
),
        ),
      ),
    );
  }
}
