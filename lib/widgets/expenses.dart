

import 'package:flutter/material.dart';
import 'package:flutter_app/models/expense.dart';
import 'package:flutter_app/widgets/chart/chart.dart';
import 'package:flutter_app/widgets/expenses_list.dart/expenses_list.dart';
import 'package:flutter_app/widgets/new_expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {

  final List<Expense> _registeredExpenses = [
    Expense(title: 'Flutter course', amount: 19.99, date: DateTime.now(), catergory: Catergory.work),
    Expense(title: 'Cinema', amount: 15.50, date: DateTime.now(), catergory: Catergory.leisure),
  ];

  void _openExpeneseButtonOverlay(){
    showModalBottomSheet(
      isScrollControlled: true,
      context: context, 
      builder: (ctx) => NewExpense(onAddExpense: _addExpense,)
      );
  }

  void _addExpense (Expense expense){
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense (Expense expense){

    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 3),
        content: Text(''),
        action: SnackBarAction(
          label: 'Undo', 
          onPressed: (){
            setState(() {
              _registeredExpenses.insert(expenseIndex, expense);
            });
          }
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {

    Widget mainContect = const Center(child: Text('There is no available expneses'),);

    if (_registeredExpenses.isNotEmpty){
      mainContect = ExpensesList(
              expenses: _registeredExpenses,
              onRemove: _removeExpense,
            );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter expense trcker'),
        actions: [
          IconButton(
            onPressed: _openExpeneseButtonOverlay, 
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          Chart(expenses: _registeredExpenses),
          Expanded(
            child: mainContect,
          ),
        ],
      ),
    );
  }
}