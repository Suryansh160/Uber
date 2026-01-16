import 'package:flutter/material.dart';
import '/screens/login_screen.dart';
import '/screens/main_page.dart';
import '/assistants/assistant_methods.dart';
import 'package:uber/global/global.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  startTimer() {
    Future.delayed(const Duration(seconds: 3), () {
      currentUser = auth.currentUser;
      if (currentUser != null) {
        currentUser != null
            ? AssistantMethods.readCurrentOnlineUserInfo()
            : null;
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (c) => const LoginScreen()));
      } else {
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (c) => const LoginScreen()));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Text(
      'Trippo',
      style: TextStyle(
          fontSize: 30, color: Colors.blue, fontWeight: FontWeight.bold),
    )));
  }
}
