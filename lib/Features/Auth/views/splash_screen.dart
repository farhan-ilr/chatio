import 'package:chatio/Settings/Constants/Colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../Dashboard/Views/dashboard.dart';
import '../controllers/splash_controller.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen>  with TickerProviderStateMixin{

  final SplashController _controller = Get.put(SplashController());

  @override
  void initState() {


    _controller.checkAppVersion(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [primaryColor.withValues(alpha: 0.3),primaryColor.withValues(alpha: 0.1)],begin: Alignment.topCenter,end: Alignment.bottomCenter,stops: [0.1,1.0])
        ),
        child: Center(
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: Duration(milliseconds: _controller.logoDuration),
              curve: Curves.fastOutSlowIn,
              builder: (BuildContext context, double value, Widget? child) {
                return Transform.scale(scale: value, child: child);
              },
              child: Image.asset("assets/logo/logo_transp.png", fit: BoxFit.cover, width: Get.width / 2),
            ),
          ),
        ),
      ),

    );
  }
}
