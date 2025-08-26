import 'package:flutter/material.dart';
import 'package:flutter_app/models/expense.dart';
import 'package:flutter_app/widgets/expenses_list.dart/expenses_item.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key , required this.expenses ,required this.onRemove});
  
  final List<Expense> expenses;
  final void Function(Expense expense) onRemove;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx , index) => Dismissible(
        background: Container(
          color: Theme.of(context).colorScheme.error.withOpacity(0.70),
          margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        ),
        onDismissed: (direction) => onRemove(expenses[index]),
        key: ValueKey(expenses[index]), 
        
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ExpensesItem(expenses[index]),
        )
      ,) ,
    );
  }
}