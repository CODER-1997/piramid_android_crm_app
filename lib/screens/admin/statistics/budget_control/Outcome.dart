import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get_common/get_reset.dart';
import 'package:get/get_navigation/src/nav2/get_router_delegate.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/budget_control/add_budet_item.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/budget_control/delete_budget_item.dart';

import 'edit_budet_item.dart';

class Outcome extends StatelessWidget {
  const Outcome({super.key});
  
  
  Color getColor(String txt){
      
    if(txt =="Printing"){
      return Colors.green;
    } if(txt =="Food"){
      return Colors.brown;
    }if(txt =="Rent"){
      return Colors.orange;
    }if(txt =="Teachers fee"){
      return Colors.purple;
    }
    
    else return Colors.red;
    
  }

  Widget getWidget(String txt){

    if(txt =="Printing"){
      return Icon(Icons.print,color: Colors.green,);
    }
    if(txt =="Food"){
      return Icon(Icons.coffee_outlined ,color: Colors.brown,);
    } if(txt =="Rent"){
      return Icon(Icons.home ,color: Colors.orange,);
    }if(txt =="Teachers fee"){
      return Icon(Icons.school ,color: Colors.purple,);
    }

    else return Icon(Icons.monetization_on,color: Colors.red,);

  }








  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffececec),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('PiramidBudgets')
              .where('items.isIncome', isEqualTo: false)
              .snapshots(),
          builder: (context, AsyncSnapshot<QuerySnapshot> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (snapshot.hasData) {
            


              return  ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (context, i) {
                    var item = snapshot.data!.docs[i];
                    return  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12)
                              
                        ),
                        child: Slidable(
                          endActionPane: ActionPane(
                            motion: const DrawerMotion(),
                            children: [

                              SlidableAction(
                                onPressed: (_) => {
                                showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.white,
                                shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                ),
                                builder: (_) {
                                return  DeleteBudgetItem(docId: item.id);
                                },
                                )},
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Delete',
                              ),
                            ],
                          ),





                          child: ListTile(



                            leading: getWidget(item['items']['budgetType']),


                             trailing:  Column(
                               mainAxisAlignment: MainAxisAlignment.start,
                               crossAxisAlignment: CrossAxisAlignment.end,
                               children: [
                                 EditBudgetItem(docId: item.id,),
                                  SizedBox(height: 8,),
                                  Text( item['items']['date'],style: TextStyle(
                                    color: Color(0xff6c6c6c),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 10
                                                             ),),

                               ],
                             ),

                            title:  Text("- " +item['items']['value'] + " so'm",style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w800,
                              fontSize: 14
                            ),),
                            subtitle: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color:getColor(item['items']['budgetType']),

                                        borderRadius: BorderRadius.circular(21)
                                    ),
                                    padding: EdgeInsets.all(4),
                                    constraints: BoxConstraints(
                                      maxHeight: 111
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text( item['items']['budgetType'].toString().length < 22 ?
                                        item['items']['budgetType'].toString():item['items']['budgetType'].toString().substring(0,20) + "...."

                                          ,style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 10
                                        ),
                                        overflow: TextOverflow.clip,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Container(
                                    constraints: BoxConstraints(
                                        maxHeight: 111
                                    ),
                                    color: Colors.white,
                                    child: Text( '',style: TextStyle(
                                        color: Color(0xff6c6c6c),
                                        fontWeight: FontWeight.w800,
                                        fontSize: 10
                                    ),),
                                  ),
                                ),
                              ],
                            ),

                          ),
                        ),
                      ),
                    );
                  });
                  
            }
            // If no data available

            else {
              return Text('No data'); // No data available
            }
          }),


      floatingActionButton: AddBudgetItem(isIncome: false,),
    );
  }
}

