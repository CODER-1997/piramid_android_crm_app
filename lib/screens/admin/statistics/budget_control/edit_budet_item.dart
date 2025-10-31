import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:piramid_teacher_app/constants/custom_widgets/FormFieldDecorator.dart';
import 'package:piramid_teacher_app/constants/custom_widgets/gradient_button.dart';
import 'package:piramid_teacher_app/constants/input_formatter.dart';
import 'package:piramid_teacher_app/constants/theme.dart';
import 'package:piramid_teacher_app/controllers/statistics/budget_controller.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../../controllers/teacher_controller/teacher_controller.dart';

class EditBudgetItem extends StatelessWidget {

  final String docId;


  BudgetController budgetController = Get.put(BudgetController());

  EditBudgetItem({required this.docId});


  RxList budgetTypes = [
    "Food",
    "Taxes",
    "Printing",
    "Rent",
    "Teachers fee",
    "Penalty of road",
    "Maraka",
    'Fuel',
    'Gas',
    'Electr',
    'For nothing ',
    'Cool drinks and snacks',
    'Medicine'
  ].obs;

  RxString selectedBudgetType = "".obs;

  TextEditingController _textEditingController = TextEditingController();
  TextEditingController _textEditingController2 = TextEditingController();







  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
       onTap:(){



      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (_) {
          return     SizedBox(
            height: Get.height / 1.5,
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
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(

                          controller: _textEditingController,
                          inputFormatters: [ThousandSeparatorInputFormatter()],
                          keyboardType: TextInputType.number,
                          decoration: buildInputDecoratione('Enter sum:'),
                        ),
                      ), Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          onChanged: (val){
                            selectedBudgetType.value = val;
                          },

                          controller: _textEditingController2,
                           keyboardType: TextInputType.number,
                          decoration: buildInputDecoratione('Spent for:'),
                        ),
                      ),
                      Obx(()=> Wrap(children: [
                        for(var item in budgetTypes)
                          GestureDetector(
                            onTap: (){
                              selectedBudgetType.value = item;
                              _textEditingController2.clear();
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                              padding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: selectedBudgetType.value == item ? Colors.green:Colors.white,
                                  border: Border.all(color: selectedBudgetType.value == item ? Colors.white:Colors.black,
                                      width: 1)
                              ),
                              child: Text(item.toString().capitalizeFirst!,style: TextStyle(
                                  fontSize: 14,
                                  color: selectedBudgetType.value == item ? Colors.white:Colors.black
                              ),),
                            ),
                          )


                      ],)
                      )



                    ],
                  ),



                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                        onTap: (){
                          if(_textEditingController.text.isNotEmpty && selectedBudgetType.value.isNotEmpty){
                            budgetController.editBudgetItem(docId,_textEditingController.text.toString().removeAllWhitespace,selectedBudgetType.value);
                            Get.back();
                          }
                          else {
                            Get.snackbar(
                              "Error !",
                              "Fields are empty!",
                              backgroundColor: Colors.red,
                              colorText: Colors.white,
                              icon: Icon(Icons.error),
                              snackPosition: SnackPosition.TOP,
                            );
                          }


                        },
                        child:  CustomButton(
                          text: 'Edit',color: Colors.green,)),
                  )

                ],),
            ),
          );
        },
      );


    } ,child: Icon(Icons.edit),);

















  }
}


