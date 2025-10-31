import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screen_lock/flutter_screen_lock.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:piramid_teacher_app/constants/theme.dart';

import '../../constants/custom_widgets/settings_item.dart';
import '../../constants/text_styles.dart';
import '../../constants/utils.dart';
import '../../controllers/auth/login_controller.dart';
import '../admin_profile/support_center.dart';
import '../settings/change_language_screen.dart';

class Profil extends StatelessWidget {
  var box = GetStorage();
  FireAuth authController = Get.put(FireAuth());
  DateTime _selectedDate = DateTime.now();
  RxString selectedDate = '${DateFormat('MMMM, y').format(DateTime.now())}'.obs;

  void setNextMonth() {
    _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);

    selectedDate.value =DateFormat('MMMM, y').format(_selectedDate);
  }

  void setPreviousMonth() {
    _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
    selectedDate.value =DateFormat('MMMM, y').format(_selectedDate);

  }

  RxList classes = [].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: homePagebg,
      appBar: AppBar(
        title: Text(
          "profile".tr.capitalizeFirst!,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: Get.width,
              margin: EdgeInsets.all(8),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Teacher info',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                          'Id: ',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w700)),    Text(
                          '${box.read('teacherId')}',
                         ),
                    ],
                  ),



                  SizedBox(
                    height: 4,
                  ),
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                          'Fullname: ',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.w700)),    Text(
                          '${box.read('teacherName')}  ${box.read('teacherSurname')}',
                         ),
                    ],
                  ),

                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(children: [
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
            ],),
          ),
            StreamBuilder<DocumentSnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('PiramidTeachers')
                    .doc(box.read('teacherDocId'))
                    .snapshots(),
                builder: (BuildContext context,
                    AsyncSnapshot<DocumentSnapshot> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (snapshot.hasData) {
                    var documentData =  snapshot.data!.data() as Map<String, dynamic>;
                    List data = documentData['items']['classHours'] ?? [];
                    classes.clear();
                    for(var item in data){
                      if(DateFormat('MMMM, y').format(_selectedDate).toString() ==convertDateToMonthYear((item['Date'])).toString()){
                        classes.add(item);
                      }
                    }





                    return
                      SingleChildScrollView(
                        child: Column(children: [
                          Obx(()=>

                              Row(

                                children: [
                                  SizedBox(width: 16,),
                                  Container(child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      IconButton(onPressed: (){
                                        setPreviousMonth();
                                        classes.clear();
                                        for(var item in data){
                                          if(DateFormat('MMMM, y').format(_selectedDate).toString() ==convertDateToMonthYear((item['Date'])).toString()){
                                            classes.add(item);
                                          }
                                        }
                                      }, icon: Icon(Icons.arrow_back_ios)),
                                      Text("${selectedDate.value}"),
                                      IconButton(onPressed: (){
                                        setNextMonth();
                                        classes.clear();
                                        for(var item in data){
                                          if(DateFormat('MMMM, y').format(_selectedDate).toString() ==convertDateToMonthYear((item['Date'])).toString()){
                                            classes.add(item);
                                          }
                                        }


                                      }, icon: Icon(Icons.arrow_forward_ios_rounded))
                                    ],),),
                                  Expanded(child: Container()),

                                  Container(
                                    padding: EdgeInsets.all(16),
                                    margin: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),

                                    ),
                                    child: Text('Darslar soni: ${classes.length}'),
                                  ),
                                  SizedBox(width: 16,),

                                ],
                              ),
                          ),

                        ],),
                      );

                  }
                  // If no data available

                  else {
                    return Text('No data'); // No data available
                  }
                })

          ],
        ),
      ),
    );
  }
}
