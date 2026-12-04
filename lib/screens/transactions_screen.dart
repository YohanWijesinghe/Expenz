import 'package:expenz/constants/colors.dart';
import 'package:expenz/constants/constants.dart';
import 'package:expenz/models/expense_model.dart';
import 'package:expenz/models/income_model.dart';
import 'package:expenz/widgets/expense_card.dart';
import 'package:expenz/widgets/income_card.dart';
import 'package:flutter/material.dart';

class TransactionsScreen extends StatefulWidget {
  final List<Expense> expensesList;
  final List<Income> incomeList;
  final void Function(Expense) onDismissedExpense;
  final void Function(Income) onDismissedIncome;
  const TransactionsScreen({
    super.key,
    required this.expensesList,
    required this.incomeList,
    required this.onDismissedExpense,
    required this.onDismissedIncome,
  });

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(kDefalutPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "See your financial report",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: kMainColor,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Expenses",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kBlack,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.35,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        widget.expensesList.isEmpty
                            ? Center(
                                child: Text(
                                  "No expenses found",
                                  style: TextStyle(fontSize: 16, color: kGrey),
                                ),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                itemCount: widget.expensesList.length,
                                itemBuilder: (context, index) {
                                  final expense = widget.expensesList[index];
                                  return Dismissible(
                                    key: ValueKey(expense.id),
                                    direction: DismissDirection.startToEnd,
                                    onDismissed: (direction) {
                                      widget.onDismissedExpense(expense);
                                    },
                                    child: ExpenseCard(
                                      title: expense.title,
                                      date: expense.date,
                                      amount: expense.amount,
                                      category: expense.category,
                                      description: expense.description,
                                      time: expense.time,
                                    ),
                                  );
                                },
                              ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Income",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kBlack,
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.35,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        widget.incomeList.isEmpty
                            ? Center(
                                child: Text(
                                  "No income found",
                                  style: TextStyle(fontSize: 16, color: kGrey),
                                ),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                itemCount: widget.incomeList.length,
                                itemBuilder: (context, index) {
                                  final income = widget.incomeList[index];
                                  return Dismissible(
                                    key: ValueKey(income.id),
                                    direction: DismissDirection.startToEnd,
                                    onDismissed: (direction) {
                                      widget.onDismissedIncome(income);
                                    },
                                    child: IncomeCard(
                                      title: income.title,
                                      date: income.date,
                                      amount: income.amount,
                                      category: income.category,
                                      description: income.description,
                                      time: income.time,
                                    ),
                                  );
                                },
                              ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
