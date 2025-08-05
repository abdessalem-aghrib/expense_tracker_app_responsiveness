import 'package:expense_tracker_app/models/expense_model.dart';
import 'package:expense_tracker_app/widgets/custom_alert_dialog.dart';
import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {
  final Function(ExpenseModel) onAddExpense;

  const NewExpense({required this.onAddExpense, super.key});

  @override
  State<NewExpense> createState() => _NewExpenseState();
}

class _NewExpenseState extends State<NewExpense> {
  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  DateTime? selectedDate;

  Category selectedCategory = Category.other;

  void openDatePickerDialog() async {
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2030);

    showDatePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
    ).then((value) {
      setState(() {
        selectedDate = value;
      });
    });
  }

  void saveExpense() {
    double? amount = double.tryParse(amountController.text);

    if (titleController.text.isEmpty ||
        amount == null ||
        amount <= 0 ||
        selectedDate == null) {

      CustomAlertDialog.showCustomAlertDialog(
        context: context,
        title: 'Invalid Input',
        body:
            'Please make sure a valid title, amount, date and category was entered.',
      );
    } else {
      ExpenseModel expense = ExpenseModel(
        title: titleController.text,
        amount: amount,
        date: selectedDate!,
        category: selectedCategory,
      );

      widget.onAddExpense(expense);

      // close the bottom sheet
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double keyboardSpace = MediaQuery.of(context).viewInsets.bottom;

    print('keyboardSpace : $keyboardSpace');

    return LayoutBuilder(
      builder: (context, constraints) {
        double maxWidth = constraints.maxWidth;

        return Container(
          height: double.infinity,
          padding: EdgeInsets.fromLTRB(15, 15, 15, 15 + keyboardSpace),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10,
              children: [
                if (maxWidth > 600)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: titleController,
                          maxLength: 40,
                          decoration: InputDecoration(label: Text('Title')),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          decoration: InputDecoration(
                            label: Text('Amount'),
                            prefix: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              child: Text(
                                'DZD',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  TextField(
                    controller: titleController,
                    maxLength: 40,
                    decoration: InputDecoration(label: Text('Title')),
                  ),

                if (maxWidth > 600)
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButton(
                          value: selectedCategory,
                          items: Category.values
                              .map(
                                (item) => DropdownMenuItem(
                                  value: item,
                                  child: Text(item.name.toUpperCase()),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedCategory = value;
                              });
                            }
                          },
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedDate == null
                                  ? 'No Date Selected'
                                  : formatter.format(selectedDate!),
                            ),
                            IconButton(
                              onPressed: openDatePickerDialog,
                              icon: Icon(Icons.calendar_month_rounded),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          decoration: InputDecoration(
                            label: Text('Amount'),
                            prefix: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              child: Text(
                                'DZD',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              selectedDate == null
                                  ? 'No Date Selected'
                                  : formatter.format(selectedDate!),
                            ),
                            IconButton(
                              onPressed: openDatePickerDialog,
                              icon: Icon(Icons.calendar_month_rounded),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                SizedBox(height: 15),

                if (maxWidth > 600)
                  Row(
                    children: [
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                      SizedBox(width: 5),
                      ElevatedButton(
                        onPressed: saveExpense,
                        child: Text('Save Expense'),
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      DropdownButton(
                        value: selectedCategory,
                        items: Category.values
                            .map(
                              (item) => DropdownMenuItem(
                                value: item,
                                child: Text(item.name.toUpperCase()),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedCategory = value;
                            });
                          }
                        },
                      ),
                      Spacer(),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Cancel'),
                      ),
                      SizedBox(width: 5),
                      ElevatedButton(
                        onPressed: saveExpense,
                        child: Text('Save Expense'),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    super.dispose();

    titleController.dispose();
  }
}
