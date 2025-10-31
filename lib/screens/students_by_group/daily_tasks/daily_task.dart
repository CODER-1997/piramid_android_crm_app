import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:piramid_teacher_app/screens/students_by_group/daily_tasks/daily_task_card.dart';

class DailyTask extends StatelessWidget {
  final String group;
  final String groupId;

  DailyTask({required this.group, required this.groupId});

  RxList students = [].obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [


             StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('PiramidStudents')
                    .where('items.isDeleted', isEqualTo: false)
                    .where('items.groupId', isEqualTo: groupId)
                    .snapshots(),
                builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (snapshot.hasData) {
                    var list = snapshot.data!.docs;

                    students.clear();
                    for (int i = 0; i < list.length; i++) {
                      students.add({
                        'name': list[i]['items']['name'],
                        'id': list[i].id,
                        'surname': list[i]['items']['surname'],
                        'payments': list[i]['items']['payments'],
                        'studyDays': list[i]['items']['studyDays'],
                        'uniqueId': list[i]['items']['uniqueId'],
                        'phone': list[i]['items']['phone'],
                        'isFreeOfcharge': list[i]['items']['isFreeOfcharge'],
                      });
                    }

                    return students.length != 0
                        ?   Container(
                      height: Get.height,
                          child: ListView.builder(
                                                itemCount: students.length,
                                                itemBuilder: (context, index) {
                          return StudentCard(student: students[index]);


                                                },
                                              ),
                        )

                        : Container(
                      alignment: Alignment.center,
                      height: Get.height * .8,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/empty.png',
                            width: 150,
                          ),
                          Text(
                            'This group has not any students ',
                            style: TextStyle(
                                color: Colors.black, fontSize: 16),
                          ),
                          SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    );
                  }
                  // If no data available

                  else {
                    return Text('No data'); // No data available
                  }
                }),
          ],
        ),
      ),
    );
  }
}


