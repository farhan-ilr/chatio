import 'package:chatio/Settings/Constants/strings.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'Features/Auth/views/splash_screen.dart';

void main()  async {

  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp();

  runApp( GetMaterialApp(
    title: 'Chatio',
    theme: ThemeData(
      brightness: Brightness.light,
      fontFamily: fontRegular,
    ),
    home: Splashscreen(),

  ));
}



