class BudgetModel {
   final String date;
  final String budgetType;
  final String value;
  final bool isIncome;






  BudgetModel(  {
    required this.date,
    required this.budgetType,
    required this.value,
    required this.isIncome,



  });

// Convert the object to a map
  Map<String, dynamic> toMap() {
    return {

      'date': date,
      'isIncome': isIncome,
      'value': value,
      'budgetType': budgetType,


    };
  }
}
