
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../models/budget_model.dart';

class BudgetController extends GetxController {

  RxBool isLoading = false.obs;

  final CollectionReference _dataCollection =
  FirebaseFirestore.instance.collection('PiramidBudgets');

  void addNewBudgetItem(String type,String value,bool isIncome) async {
    isLoading.value = true;
    try {
      BudgetModel newData = BudgetModel(
        date:  DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now()), budgetType: type, value: value, isIncome: isIncome,
          );
      // Create a new document with an empty list
      await _dataCollection.add({
        'items': newData.toMap(),
      });


      isLoading.value = false;

    } catch (e) {
      print(e);
      Get.snackbar(
        'Error:${e}',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    }
    isLoading.value = false;

// Firestore
  }
  void editBudgetItem(String documentId,String value,String budgetType) async {
    print('workin...');
    isLoading.value = true;

    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    // Function to update a specific document field by document ID
    try {
      isLoading.value = true;

      // Reference to the document
      DocumentReference documentReference =  _firestore.collection('PiramidBudgets').doc(documentId);

      // Update the desired field
       await documentReference.update({
          'items.value': value,
          'items.budgetType': budgetType,

      });
       isLoading.value = false;
     } catch (e) {
      print('Error updating document field: $e');
      isLoading.value = false;
    }
    isLoading.value = false;
  }
  void deleteBudgetItem(String documentId) async {
    isLoading.value = true;

    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    // Function to update a specific document field by document ID
    try {
      isLoading.value = true;

      // Reference to the document
      DocumentReference documentReference =
      _firestore.collection('PiramidBudgets').doc(documentId);

      // Update the desired field
      await documentReference.delete();
       isLoading.value = false;
    } catch (e) {
      print('Error updating document field: $e');
      isLoading.value = false;
    }
    isLoading.value = false;
  }






}