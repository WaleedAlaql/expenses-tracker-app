import 'package:expenses_tracker_app/model/expense.dart';
import 'package:expenses_tracker_app/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onRemoveExpense,
  });

  final List<Expense> expenses;
  final void Function(Expense expense) onRemoveExpense;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (ctx, index) => Dismissible(
        key: ValueKey(expenses[index]),
        background: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.red,
          ),
          margin: EdgeInsets.symmetric(vertical: 6),
        ),
        onDismissed: ((direction) {
          onRemoveExpense(expenses[index]);
        }),
        child: ExpenseItem(
          expenses[index],
        ),
      ),
    );
  }
}
