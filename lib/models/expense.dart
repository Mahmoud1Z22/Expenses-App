
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

const uuid = Uuid();
final formatter = DateFormat.yMd();
enum Catergory {food , travel, leisure , work}

const catergoryIcons = {
  Catergory.food: Icons.lunch_dining,
  Catergory.travel: Icons.flight_takeoff,
  Catergory.leisure: Icons.movie,
  Catergory.work: Icons.work,
};

class Expense {

  Expense({
    required this.title,
    required this.amount,
    required this.date,
    required this.catergory,
  }): id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Catergory catergory;

  String get formattedDate {
    return formatter.format(date);
  }

}

class ExpenseBucket {

  ExpenseBucket({required this.category , required this.expenses});

  ExpenseBucket.forCategory(List<Expense> allExpenses , this.category) : 
      expenses=allExpenses.where(
        (expense) => expense.catergory == category 
      ).toList();

  final Catergory category;
  final List<Expense> expenses;

  double get totalExpenses{
    double sum = 0;
    
    for(final expense in expenses){
      sum += expense.amount;
    }

    return sum;
  }
  

}