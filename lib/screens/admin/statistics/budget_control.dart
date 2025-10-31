import 'package:piramid_teacher_app/screens/admin/statistics/budget_control/Income.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/budget_control/Outcome.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:piramid_teacher_app/screens/admin/statistics/budget_control/budget_diagrams.dart';


import '../../../constants/theme.dart';


class BudgetControl extends StatefulWidget {



  @override
  State<BudgetControl> createState() => _BudgetControlState();
}

class _BudgetControlState extends State<BudgetControl>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;



  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffe8e8e8),
      appBar: AppBar(

        automaticallyImplyLeading: false,
        backgroundColor: dashBoardColor,
        toolbarHeight: 64,

        bottom: TabBar(
          padding: EdgeInsets.zero,
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: [
            Container(
                alignment: Alignment.center,
                width: Get.width / 2,
                height: 50,
                decoration: BoxDecoration(),
                child: Text(
                  'Outcome',
                  style: TextStyle(color: Colors.white),
                )),
            Text(
              'Income',
              style: TextStyle(color: Colors.white),
            ),
            Text(
              'Chart',
              style: TextStyle(color: Colors.white),
            ),

          ],
        ),
      ),
      body:   TabBarView(
        controller: _tabController,
        children: [
          Outcome(),
          Income(),
          BudgetDiagrams()


        ],
      ),
    );
  }
}
