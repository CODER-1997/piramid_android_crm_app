import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:piramid_teacher_app/controllers/statistics/budget_controller.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/budget_control.dart';

import '../../../../constants/custom_widgets/gradient_button.dart';

class DeleteBudgetItem extends StatelessWidget {

  final String docId;
   DeleteBudgetItem({required this.docId});

BudgetController budgetController = Get.put(BudgetController());
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: Get.height / 1.95,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 16,),
                    Container(
                      height: 4,
                      width: 55,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color:CupertinoColors.black
                      ),
                    ),
                    






                  ],
                ),
                 SizedBox(height: 16,),
                 Image.asset('assets/delete_2.png',width:
                Get.width/2,),
                SizedBox(height: 32,),
                Text("Item will be deleted permanently !", style: TextStyle(
                    color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.w700
                ),)
                 



              ],
            ),



            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: InkWell(
                      onTap: (){
                          budgetController.deleteBudgetItem(docId);
                         Get.back();
                      },
                      child:  CustomButton(
                        text: 'Delete',color: Colors.red,)),
                ),
                 SizedBox(height: 4,),
                 Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: InkWell(
                      onTap: (){
                         Get.back();
                      },
                      child:  CustomButton(
                        text: 'Cancel',color: Colors.green,)),
                ),
              ],
            )

          ],),
      ),
    );
  }
}
