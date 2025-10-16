import 'dart:developer';

import 'package:chatio/Features/Auth/controllers/authcontroller.dart';
import 'package:chatio/Features/Dashboard/Views/dashboard.dart';
import 'package:chatio/Settings/Constants/Colors.dart';
import 'package:chatio/Settings/Constants/strings.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../Settings/Common/buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  AuthController controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Container(
              decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryColor.withValues(alpha: 0.5), primaryColor.withValues(alpha: 0.0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
              width: Get.width,
              height: Get.height,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),

                  // AppBar(toolbarHeight: 0, backgroundColor: Colors.white, surfaceTintColor: Colors.white),
                  Expanded(child: Image.asset("assets/logo/logo_text.png", width: Get.width / 2.3)),

                  Container(
                    margin: EdgeInsets.only(left: 30, right: 30, bottom: 50),
                    width: Get.width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Checkbox(

                              value: controller.isAcceptedTerms,
                              onChanged: (value) {
                                controller.isAcceptedTerms = !controller.isAcceptedTerms;
                                controller.update();
                              },
                              focusColor: primaryColor,
                              hoverColor: primaryColor,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                              activeColor: primaryColor,
                            ),
                            Expanded(child: Text("   By Continuing Login I Accept All The\n   Term's & Condition",style: TextStyle(fontFamily: fontLight,fontWeight: FontWeight.w600),)),
                          ],
                        ),
                        const SizedBox(height: 10),

                        Container(
                          width: Get.width,
                          alignment: Alignment.center,
                          child: AnimatedContainer(
                            alignment: Alignment.center,
                            duration: Duration(milliseconds: 500),
                            width: controller.isLoginLoading ? 50 : Get.width,
                            height: controller.isLoginLoading ? 50 : 60,
                            decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(1000),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: Offset(0, 5))]),
                            child: controller.isLoginLoading ? Center(child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(width: 28,height: 28,child: CircularProgressIndicator(color: Colors.white,strokeWidth: 2)),
                            )) :  CommonButton(
                              borderRadius: BorderRadius.circular(1000),
                              onPressed: ()  async {
                                if(controller.isAcceptedTerms){
                                  User? user = await controller.signInWithGoogle();
                                  if(user != null){
                                    final user = FirebaseAuth.instance.currentUser;
                                    await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
                                      'uid': user.uid,
                                      'name': user.displayName,
                                      'email': user.email,
                                      'photoURL': user.photoURL,
                                      'provider': 'google',
                                      'createdAt': FieldValue.serverTimestamp(),
                                    });

                                    Get.offAll(() => Dashboard());
                                  } else {
                                    log("User Not Found");
                                  }
                                } else {
                                  Get.snackbar("Accept Term's & Condition", "To continue Login you need to accept all term's & condition",backgroundColor: Colors.red,colorText: Colors.white,snackPosition: SnackPosition.BOTTOM);
                                }
                              },
                              bg: primaryColor,
                              child: Row(
                                children: [
                                  const SizedBox(width: 25),
                                  Image.asset("assets/icons/google.png", width: Get.width / 15),
                                  Expanded(child: Text('Continue with Google', style: TextStyle(fontFamily: fontSemiBold, color: Colors.white, fontSize: 18), maxLines: 1, textAlign: TextAlign.center)),
                                  const SizedBox(width: 25),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Container(
                          width: Get.width,
                          alignment: Alignment.center,
                          child: AnimatedContainer(
                            alignment: Alignment.center,
                            duration: Duration(milliseconds: 500),
                            width: controller.isLoginLoading ? 50 : Get.width,
                            height: controller.isLoginLoading ? 50 : 60,
                            decoration: BoxDecoration(
                                color: primaryColor,
                                borderRadius: BorderRadius.circular(1000),
                                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 10, offset: Offset(0, 5))]),
                            child: controller.isLoginLoading ? Center(child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SizedBox(width: 28,height: 28,child: CircularProgressIndicator(color: Colors.white,strokeWidth: 2)),
                            )) :  CommonButton(
                              borderRadius: BorderRadius.circular(1000),
                              onPressed: ()  async {
                                if(controller.isAcceptedTerms){
                                  User? user = await controller.signInWithGoogle();
                                  if(user != null){
                                    final user = FirebaseAuth.instance.currentUser;
                                    await FirebaseFirestore.instance.collection('users').doc(user!.uid).set({
                                      'uid': user.uid,
                                      'name': user.displayName,
                                      'email': user.email,
                                      'photoURL': user.photoURL,
                                      'provider': 'google',
                                      'createdAt': FieldValue.serverTimestamp(),
                                    });

                                    Get.offAll(() => Dashboard());
                                  } else {
                                    log("User Not Found");
                                  }
                                } else {
                                  Get.snackbar("Accept Term's & Condition", "To continue Login you need to accept all term's & condition",backgroundColor: Colors.red,colorText: Colors.white,snackPosition: SnackPosition.BOTTOM);
                                }
                              },
                              bg: primaryColor,
                              child: Row(
                                children: [
                                  const SizedBox(width: 25),
                                  Image.asset("assets/icons/google.png", width: Get.width / 15),
                                  Expanded(child: Text('Continue with Google', style: TextStyle(fontFamily: fontSemiBold, color: Colors.white, fontSize: 18), maxLines: 1, textAlign: TextAlign.center)),
                                  const SizedBox(width: 25),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
