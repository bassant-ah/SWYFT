import 'package:flutter/material.dart';

import 'package:swimmer_app/views/SplashScreen.dart';

void main() {
  runApp(swimmer_app());
}

class swimmer_app extends StatelessWidget {
  const swimmer_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MySplashScreen(),
    );
  }
}
