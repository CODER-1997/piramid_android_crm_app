import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart_sz/ValueSettings.dart';
import 'package:pie_chart_sz/pie_chart_sz.dart';

class BudgetDiagrams extends StatelessWidget {
  List<Color>? colors = [
    Colors.purple,
    Colors.blue,
    Colors.orange,
    Colors.red,
    Colors.teal,
  ];

  List<double>? values = [
    50,
    20,
    20,
    5,
    5,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      Center(
        child: PieChartSz(

          colors: colors,
          values: values,
          gapSize: 0.2,
          centerText: "Outcomes ",
          centerTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          valueSettings: Valuesettings(
            showValues: true,
            ValueTextStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      )
    ],),);
  }
}
