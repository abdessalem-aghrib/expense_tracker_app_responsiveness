import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

enum Category { travel, work, food, cinema, other }

Uuid uuid = Uuid();

Map<Category, IconData> categoryIcons = {
  Category.travel: Icons.flight_rounded,
  Category.work: Icons.work_rounded,
  Category.food: Icons.fastfood_rounded,
  Category.cinema: Icons.camera,
  Category.other: Icons.menu,
};

DateFormat formatter = DateFormat('dd-MM-yyyy');

class ExpenseModel {
  String id;
  String title;
  double amount;
  DateTime date;
  Category category;

  ExpenseModel({
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : id = uuid.v4();

  String get formattedDate => formatter.format(date);
}
