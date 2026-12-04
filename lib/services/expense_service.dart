import 'dart:convert';
import 'dart:math';

import 'package:expenz/models/expense_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ExpenseService {
  List<Expense> expensesList = [];

  static String _expenseKey = 'expenses';

  Future<void> saveExpenses(Expense expense, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String>? existingExpenses = prefs.getStringList(_expenseKey);

      //Convert the existing expenses to a list of Expense objects
      List<Expense> existingExpenseObjects = [];

      if (existingExpenses != null) {
        existingExpenseObjects = existingExpenses
            .map((e) => Expense.fromJSON(json.decode(e)))
            .toList();
      }

      //Add the new expense to the list
      existingExpenseObjects.add(expense);

      //Convert the list of Expense object back to a list of strings
      List<String> updatedExpense = existingExpenseObjects
          .map((e) => json.encode(e.toJSON()))
          .toList();
      await prefs.setStringList(_expenseKey, updatedExpense);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Expense saved successfully!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      print(error.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error on Adding Expense!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  //Lead the expense from shared preferences
  Future<List<Expense>> loadExpenses() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? existingExpenses = prefs.getStringList(_expenseKey);
    //Convert the existing expenses to a list of Expense objects
    List<Expense> loadedExpenses = [];
    if (existingExpenses != null) {
      loadedExpenses = existingExpenses
          .map((e) => Expense.fromJSON(json.decode(e)))
          .toList();
    }

    return loadedExpenses;
  }

  // Delete an expense from shared preferences by its ID.
  Future<void> deleteExpense(int id, BuildContext context) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> existingExpenses = prefs.getStringList(_expenseKey) ?? [];
      List<Expense> exsistingExpenseObjects = [];
      if (existingExpenses != null) {
        exsistingExpenseObjects = existingExpenses
            .map((e) => Expense.fromJSON(json.decode(e)))
            .toList();
      }

      // Remove the expense with the given ID from the list.
      exsistingExpenseObjects.removeWhere((expense) => expense.id == id);

      List<String> updatedExpenses = exsistingExpenseObjects
          .map((e) => json.encode(e.toJSON()))
          .toList();

      await prefs.setStringList(_expenseKey, updatedExpenses);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Expense deleted successfully!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      print(error.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error on Deleting Expense!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }

  //delete all expenses from shared preference

  Future<void> deleteAllExpenses(BuildContext context) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.remove(_expenseKey);

      //show message
      if(context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('All Expense Deleted!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (error) {
      if(context.mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error Deleting Expenses!'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
}
