import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:piramid_teacher_app/constants/custom_widgets/gradient_button.dart';

import '../../../constants/theme.dart';
import '../../../services/sms_service.dart';

class UnpaidMonths extends StatelessWidget {
  final List months;
  final String studentPhone;
  final String studentName;
  final String studentSurname;

  UnpaidMonths(
      {required this.months,
      required this.studentPhone,
      required this.studentName,
      required this.studentSurname});

  SMSService _smsService = SMSService();
  RxBool messageLoader = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: homePagebg,
      appBar: AppBar(
        automaticallyImplyLeading: true,
      ),
      body: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.all(12),
        child: Column(
          children: [
            SizedBox(
              height: 4,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: months.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.all(4),
                    title: Text(months[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:studentPhone.isNotEmpty ? Container(
          margin: EdgeInsets.all(4),
          child: InkWell(
              onTap: () {
                messageLoader.value = true;
                _smsService.sendSMS(
                    studentPhone,
                    "Assalomu aleykum ,"
                    "\nHurmatli ota ona farzandingiz ${studentName.capitalizeFirst!} ${studentSurname.capitalizeFirst!}ning kurs to'lovi qilinmagan ekan."
                   );
                _smsService.sendSMS(
                    studentPhone,
                        "\nOylik to'lovni qilishingizni so'rab qolamiz"
                        "\nAks holda guruhdan chetlashtirishga majbur bo'lamiz"
                            "\nMurojaat uchun: +998 91 649 00 94"

                        "\nPIRAMID IELTS CENTER "
                         );
                _smsService.sendSMS(
                    studentPhone,

                        "\nKanalimizga a'zo bo'lishni unutmang: https://t.me/teacherOzod"   );

                messageLoader.value = false;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('Your message has been sent!'),
                  backgroundColor: Colors.red,
                ));

              },
              child: Obx(() => CustomButton(
                  text:
                      messageLoader.value==true ? "Sending" : 'Notify about debt')))):SizedBox(),
    );
  }
}
