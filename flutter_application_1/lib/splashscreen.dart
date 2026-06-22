import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/opening.dart';

class Splashqadify extends StatefulWidget {
  const Splashqadify({super.key});

  @override
  State<Splashqadify> createState() => _SplashqadifyState();
}

class _SplashqadifyState extends State<Splashqadify> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Opening()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 4, 78),
              Color.fromARGB(255, 0, 0, 0),
            ],
          ),
        ),
        child: Center(child: Image.asset("assets/splashh.png")),
      ),
    );
  }
}
