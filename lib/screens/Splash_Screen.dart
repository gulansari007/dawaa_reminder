// screens/Splash_Screen.dart
import 'package:dawaa_remind/bloc/views/screens/Dashboard_Screen.dart';
import 'package:dawaa_remind/screens/dashboards_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), (){
      Get.offAll(() => DashboardView());
    });
  }
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Dawaa Remind', style: TextStyle(fontSize: 19, color: Colors.blueGrey),),
      ),
    );
  }
}