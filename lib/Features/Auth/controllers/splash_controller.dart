import 'dart:developer';
import 'dart:io';

import 'package:chatio/Features/Auth/views/login_screen.dart';
import 'package:chatio/Features/Dashboard/Views/dashboard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../views/force_update.dart';

class SplashController extends GetxController   {


  int logoDuration = 1500;

  Future<void> checkAppVersion(BuildContext context) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;
      final doc = await FirebaseFirestore.instance.collection('settings').doc('app_versions').get();
      final latestVersion = Platform.isAndroid ? doc['android_app_version'] : doc['ios_version'];
      if (_isVersionGreater(latestVersion, currentVersion)) {
        Get.offAll(() => ForceUpdate());
      } else {

        Future.delayed(Duration(milliseconds: logoDuration),(){
          if(FirebaseAuth.instance.currentUser != null){

            Get.offAll(() => Dashboard(),transition: Transition.circularReveal,duration: Duration(seconds: 1));

          } else {
            Get.to(() => LoginScreen());
          }

        });
        log("No update required");
      }
    } catch (e) {
      print("Version check failed: $e");
    }
  }

  bool _isVersionGreater(String latest, String current) {
    List<int> latestParts = latest.split('.').map(int.parse).toList();
    List<int> currentParts = current.split('.').map(int.parse).toList();
    for (int i = 0; i < latestParts.length; i++) {
      if (latestParts[i] > currentParts[i]) return true;
      if (latestParts[i] < currentParts[i]) return false;
    }
    return false;
  }


}
