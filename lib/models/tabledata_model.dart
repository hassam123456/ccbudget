import 'package:flutter/material.dart';

class TableDataModel {
    final String type;
  final String creditor;
  final String description;
  final String amountDue;
  final String dueDate;
  final String dayOfMonthDue;
  final Icon autopay;
  final Icon paid;

  TableDataModel({
     required this.type,
    required this.creditor,
    required this.description,
    required this.amountDue,
    required this.dueDate,
    required this.dayOfMonthDue,
    required this.autopay,
    required this.paid,
  });
}
