import 'package:chatio/Features/Dashboard/Controllers/dashboard_controller.dart';
import 'package:chatio/Settings/Constants/colors.dart';
import 'package:chatio/Settings/Constants/strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  DashBoardController controller = Get.put(DashBoardController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashBoardController>(
      builder: (controller) {
        return Scaffold(
          body: controller.pages[controller.selectedPageIndex],
          backgroundColor: Colors.white,
          bottomNavigationBar: Container(
            decoration: BoxDecoration(boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.8), spreadRadius: 5, blurRadius: 5, offset: Offset(0, 7))]),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              onTap: (index) {
                controller.selectedPageIndex = index;
                controller.update();
              },
              currentIndex: controller.selectedPageIndex,
              iconSize: 20,
              selectedItemColor: primaryColor,
              showSelectedLabels: true,
              showUnselectedLabels: true,
              unselectedFontSize: 15,
              selectedFontSize: 15,
              selectedLabelStyle: TextStyle(fontFamily: fontRegular, fontWeight: FontWeight.bold, color: Colors.black,fontSize: 10),
              unselectedLabelStyle: TextStyle(fontFamily: fontRegular, fontWeight: FontWeight.w500, color: Colors.black,fontSize: 10),
              items: [
                BottomNavigationBarItem(
                  icon: Column(
                    children: [
                      const SizedBox(height: 10),
                      Image.asset("assets/icons/message.png", width: 20, height: 20, color: controller.selectedPageIndex == 0 ? primaryColor : Colors.grey),
                      const SizedBox(height: 5),
                    ],
                  ),
                  label: 'Messages',
                ),
                BottomNavigationBarItem(
                  icon: Column(
                    children: [
                      const SizedBox(height: 10),
                      Image.asset("assets/icons/settings.png", width: 20, height: 20, color: controller.selectedPageIndex == 1 ? primaryColor : Colors.grey),
                      const SizedBox(height: 5),
                    ],
                  ),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
