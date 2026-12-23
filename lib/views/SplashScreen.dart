import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/customs/custom%20image.dart';
import 'package:swimmer_app/views/Login_view.dart';

// استبدلي ده بملف الشاشة الرئيسية بتاعتك

class MySplashScreen extends StatefulWidget {
  const MySplashScreen({Key? key});

  @override
  State<MySplashScreen> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreen> {
  @override
  void initState() {
    super.initState();
    // الانتقال بعد 3 ثواني تلقائياً
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginView(),
        ), // شاشتك الرئيسية هنا
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(splashScreenImage),
            fit: BoxFit.cover,
          ),
        ),
        //   child: Center(

        //     child: circleImage(height: 200, width: 200, opacity: 0.9,image: klogo,),
        //   ),
        // ),
      ),
    );
  }
}
