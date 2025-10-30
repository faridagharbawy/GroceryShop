import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
 
 void initState() {
  Future.delayed(Duration(milliseconds: 800), () {
    Navigator.push(context,
     MaterialPageRoute(builder: (context) => HomePage() ));
  }
  );
  super.initState();
 }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: 
      Center(child: SvgPicture.asset("assets/images/logo/logo.svg")),
    );
  }
}