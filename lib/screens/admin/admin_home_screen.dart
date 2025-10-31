import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:piramid_teacher_app/screens/admin/groups/groups.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/monthly_statistics/monthly_statistics.dart';
import 'package:piramid_teacher_app/screens/admin/students/students.dart';
import 'package:piramid_teacher_app/screens/admin/teachers/teachers.dart';
import 'package:upgrader/upgrader.dart';
import '../../constants/theme.dart';
import '../admin_profile/profile.dart';

class AdminHomeScreen extends StatelessWidget {
  static RxInt currentIndex = 0.obs;
  RxList screens = [
    AdminGroups(),
    AdminStudents(),
    Teachers(),
    MonthlyStatistics(),
    Profile()
  ].obs;
  GetStorage box = GetStorage();

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      backgroundColor: homePagebg,
      body: UpgradeAlert(
        upgrader: Upgrader(
            minAppVersion: '1.0.0+12',
            appcastConfig: AppcastConfiguration(
              supportedOS: ['android'],
              url: "",
            )),
        child: Container(
          height: Get.height,
          // padding: EdgeInsets.only(left: 16,right: 16,top: 16),
          child: screens[currentIndex.value],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.white,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.black,
        currentIndex: currentIndex.value,
        onTap: (int index) {
          currentIndex.value = index;
        },
        items: [
          BottomNavigationBarItem(
            icon: FaIcon(size: 18, FontAwesomeIcons.rocket),
            label: 'groups'.tr.capitalizeFirst,
          ),

          BottomNavigationBarItem(
            icon: FaIcon(size: 18, FontAwesomeIcons.peopleGroup),
            label: 'students'.tr.capitalizeFirst,
          ),
          BottomNavigationBarItem(
            icon: FaIcon(size: 18, FontAwesomeIcons.chalkboardUser),
            label: 'teachers'.tr.capitalizeFirst,
          ),

          BottomNavigationBarItem(
            icon: FaIcon(
              size: 18,
              FontAwesomeIcons.chartPie,
            ),
            label: 'statistics'.tr.capitalizeFirst,
          ),
          BottomNavigationBarItem(
            icon: FaIcon(
              size: 18,
              FontAwesomeIcons.gear,
            ),
            label: 'profile'.tr.capitalizeFirst,
          ),
          // BottomNavigationBarItem(
          //   icon: Icon(Icons.groups),
          //   label: 'Groups'.tr.capitalizeFirst,
          // ),
        ],
      ),
    ));
  }
}
