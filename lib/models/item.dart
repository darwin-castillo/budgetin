// lib/models/transaction_model.dart

import 'package:flutter/material.dart';

class Item {
  final String id;
  final String title;
  final String? description;
  final String? amountUSD;
  final String amountBS;
  final IconData icon;

  Item({
    required this.id,
    required this.title,
    this.description,
    this.amountUSD,
    required this.amountBS,
    required this.icon,
  });
}
