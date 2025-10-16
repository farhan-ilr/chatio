import 'package:chatio/Settings/Constants/Colors.dart';
import 'package:chatio/Settings/Constants/strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

import '../../../Settings/Common/buttons.dart';

class ForceUpdate extends StatelessWidget {
  const ForceUpdate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Container(
          margin: EdgeInsets.all(40),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 5)]),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LottieBuilder.asset("assets/lotties/upate.json", width: Get.width / 2, height: Get.width / 2),
              const SizedBox(height: 10),
              Text("Update Required", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text("A new version of Chatio is available.\nPlease update to continue using\nthe app.", textAlign: TextAlign.center, style: TextStyle(fontSize: 14)),
              SizedBox(height: 30),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: CommonButton(
                  height: 50,
                  borderRadius: BorderRadius.circular(1000),
                    onPressed: () {

                    },
                    bg: primaryColor,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.download_rounded,color: Colors.white,),
                        const SizedBox(width: 5),
                        Text('Update',style: TextStyle(fontFamily: fontBold,color: Colors.white,fontSize: 16),)
                      ],
                    ),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
