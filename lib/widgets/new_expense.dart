import 'package:flutter/material.dart';
import 'package:flutter_app/models/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {

  final _titalController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Catergory _selectedCategory = Catergory.leisure;


  void _submitExpenseDate(){
    final enteredAmount = double.tryParse(_amountController.text);
    final amountIsValid = enteredAmount == null || enteredAmount <= 0;

    if (_titalController.text.trim().isEmpty || amountIsValid || _selectedDate == null){
      showDialog(
        context: context, 
        builder: (ctx) => AlertDialog(
          title: Text('Invalid input'),
          content: Text('You have and invalid input ...'),
          actions: [
            TextButton(
              onPressed: (){
                Navigator.pop(ctx);
              }, 
              child: Text('Okay'))
          ],
        )
      );
    return;
    }

    widget.onAddExpense(Expense(title: _titalController.text, amount: enteredAmount, date: _selectedDate!, catergory: _selectedCategory));
    
    Navigator.pop(context);
    
  }

  void _setDatePicker() async{
    final now = DateTime.now();
    final firstDate = DateTime(now.year -1 ,now.month , now.day);
    final pickedDate = await showDatePicker(
      context: context, 
      firstDate: firstDate, 
      lastDate: now
    );

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  @override
  void dispose(){
    _titalController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 48, 16,16),
      child: Column(
        children: [
          TextField(
            controller: _titalController,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text('Title'),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixText: '\$ ',
                    label: Text('Amount'),
                  ),
                ),
              ),
              const SizedBox(width: 16,),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text( _selectedDate == null ? 'No date selected': formatter.format(_selectedDate!)),
                    IconButton(
                      onPressed: _setDatePicker, 
                      icon: Icon(
                        Icons.calendar_month,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 16,),
          Row(
            children: [
              DropdownButton(
                value: _selectedCategory,
                items: Catergory.values.map(
                  (catergory) => DropdownMenuItem(
                    value: catergory,
                    child: Text(catergory.name.toUpperCase()),
                  )
                ).toList(), 
                onChanged: (value){
                  if(value == null){
                    return;
                  }
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),
              const Spacer(),
              TextButton(
                onPressed: (){
                  Navigator.pop(context);
                }, 
                child: Text('Cancel')
              ),
              ElevatedButton(
                onPressed: _submitExpenseDate, 
                child: Text('Save Expense')
              ),
            ],
          ),
        ],
      ),
    );
  }
}