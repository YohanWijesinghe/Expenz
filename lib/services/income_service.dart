import 'dart:convert';

import 'package:expenz/models/income_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IncomeService {
  //define a key to store the income data in shared preferences
  static String _incomeKey = 'income';

  Future<void> saveIncome(Income income, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? existingIncome = prefs.getStringList(_incomeKey);

      //convert the existing income to a list of Income objects
      List<Income> existingIncomeObjects = [];
      if (existingIncome != null) {
        existingIncomeObjects = existingIncome
            .map((e) => Income.fromJSON(json.decode(e)))
            .toList();
      }

      //add the new income to the list
      existingIncomeObjects.add(income);

      //convert the list of Income objects back to a list of strings
      List<String> updatedIncome = existingIncomeObjects
          .map((e) => json.encode(e.toJSON()))
          .toList();
      //save the updated income list to shared preferences
      await prefs.setStringList(_incomeKey, updatedIncome);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Income saved successfully!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      print(error.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error on Adding Income!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  //load the income from shared preferences
  Future<List<Income>> loadIncome() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? existingIncome = prefs.getStringList(_incomeKey);

    //convert the existing income to a list of Income objects
    List<Income> existingIncomeObjects = [];
    if (existingIncome != null) {
      existingIncomeObjects = existingIncome
          .map((e) => Income.fromJSON(json.decode(e)))
          .toList();
    }

    return existingIncomeObjects;
  }

  //delete the income from shared preferences
  Future<void> deleteIncome(int id, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? existingIncome = prefs.getStringList(_incomeKey);

      //convert the existing income to a list of Income objects
      List<Income> existingIncomeObjects = [];
      if (existingIncome != null) {
        existingIncomeObjects = existingIncome
            .map((e) => Income.fromJSON(json.decode(e)))
            .toList();
      }

      //remove the income with the given id from the list
      existingIncomeObjects.removeWhere((income) => income.id == id);

      //convert the list of Income objects back to a list of strings
      List<String> updatedIncome = existingIncomeObjects
          .map((e) => json.encode(e.toJSON()))
          .toList();
      //save the updated income list to shared preferences
      await prefs.setStringList(_incomeKey, updatedIncome);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Income deleted successfully!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      debugPrint(error.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error on Deleting Income!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  //delete all incomes from shared preference

  Future<void> deleteAllIncomes(BuildContext context) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.remove(_incomeKey);

      //show message
      if(context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('All Income Deleted!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      if(context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error Deleting Incomes!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
}
