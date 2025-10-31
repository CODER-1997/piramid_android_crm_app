import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:piramid_teacher_app/constants/text_styles.dart';
import 'package:piramid_teacher_app/controllers/auth/login_controller.dart';
import 'package:piramid_teacher_app/screens/admin_profile/support_center.dart';

import '../../constants/custom_widgets/settings_item.dart';
import '../../constants/theme.dart';
import '../admin/statistics/budget_control.dart';
import '../settings/change_language_screen.dart';

class Profile extends StatelessWidget {
  Rx count = 0.obs;
  var box = GetStorage();

  FireAuth authController = Get.put(FireAuth());
  final inputController = InputController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: homePagebg,
        appBar: AppBar(
          backgroundColor: homePagebg,
          title: Text(
            "profile".tr.capitalizeFirst!,
            style: appBarStyle,
          ),
        ),
        body: Container(
          child: SingleChildScrollView(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Get.to(ChangeLanguageScreen());
                                  },
                                  child: SettingsItem(
                                      icon: Icons.translate,
                                      title: 'app_lang'.tr)),
                              SizedBox(
                                height: 16,
                              ),
                              GestureDetector(
                                  onTap: () {
                                    Get.to(SupportCenter());
                                  },
                                  child: SettingsItem(
                                      icon: Icons.support_agent,
                                      title: 'help'.tr.capitalizeFirst!)),
                              SizedBox(
                                height: 16,
                              ),
                              GestureDetector(
                                  onTap: () {
                                    authController.logOut();
                                  },
                                  child: SettingsItem(
                                      icon: Icons.logout,
                                      title: 'log_out'.tr.capitalizeFirst!)),
                              SizedBox(
                                height: 16,
                              ),
                              GestureDetector(
                                  onTap: () {
                                    if(box.read('passcode')== null){





                                    screenLockCreate(
                                      inputController: InputController(),
                                      context: context,

                                      onConfirmed: (String value) {
                                        box.write('passcode', value);
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content: Text('pass_created'.tr.capitalizeFirst!
                                              ),
                                          backgroundColor: Colors.green,
                                          dismissDirection:
                                              DismissDirection.startToEnd,
                                        ));
                                      },
                                    );}
                                    else {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return Dialog(
                                            backgroundColor: Colors.white,
                                            insetPadding: EdgeInsets.symmetric(horizontal: 16),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(12.0)),
                                            //this right here
                                            child: Container(
                                              padding: EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(12)),
                                              width: Get.width,
                                              height: 180,
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    crossAxisAlignment: CrossAxisAlignment.center,
                                                    children: [
                                                      SizedBox(
                                                        height: 16,
                                                      ),
                                                      Text(
                                                        'Do you want to update your passcode',
                                                        style: appBarStyle.copyWith(

                                                        ),
                                                        textAlign: TextAlign.center,
                                                      ),
                                                      SizedBox(
                                                        height: 16,
                                                      ),
                                                    ],
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.spaceEvenly,
                                                    children: [
                                                      TextButton(
                                                        onPressed: () async {
                                                          screenLockCreate(
                                                            inputController: InputController(),
                                                            context: context,

                                                            onConfirmed: (String value) {
                                                              box.write('passcode', value);
                                                              Navigator.pop(context);
                                                              Navigator.pop(context);
                                                              ScaffoldMessenger.of(context)
                                                                  .showSnackBar(SnackBar(
                                                                content: Text('Password updated'.tr.capitalizeFirst!
                                                                ),
                                                                backgroundColor: Colors.green,
                                                                dismissDirection:
                                                                DismissDirection.startToEnd,
                                                              ));
                                                            },
                                                          );

                                                        },
                                                        child: Text(
                                                          'update'.tr.capitalizeFirst!,
                                                          style: appBarStyle.copyWith(
                                                              color: Colors.green),
                                                        ),
                                                      ),
                                                      TextButton(
                                                          onPressed:(){
                                                            box.write('passcode', null);
                                                            Navigator.pop(context);

                                                          },
                                                          child: Text(
                                                            'remove'.tr.capitalizeFirst!,
                                                            style: appBarStyle.copyWith(
                                                                color: Colors.red),
                                                          )),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    }
                                  },
                                  child: SettingsItem(
                                      icon: Icons.lock,
                                      title:
                                          'lock_screen'.tr.capitalizeFirst!)),
                              SizedBox(
                                height: 16,
                              ),
                              InkWell(
                                onTap: () {
                                  Get.to(BudgetControl());
                                },
                                child: Container(
                                  height: Get.height / 10,
                                  padding: EdgeInsets.all(16),
                                  margin: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [Colors.blue, Colors.purple],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Budget control',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700),
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'income,outcome',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12),
                                          ),
                                          Icon(
                                            CupertinoIcons.chart_bar_alt_fill,
                                            color: Colors.white,
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Obx(() => Visibility(
                    visible: authController.isLoading.value,
                    child: CircularProgressIndicator(
                      color: Colors.red,
                    )))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
