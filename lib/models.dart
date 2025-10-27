import 'package:flutter/material.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
  });
  
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}

class Account {
  final String id;
  final String name;
  final double balance;
  final String last4Digits;
  final Color color;

  Account({
    required this.id,
    required this.name,
    required this.balance,
    required this.last4Digits,
    required this.color,
  });

  Account copyWith({
    String? id,
    String? name,
    double? balance,
    String? last4Digits,
    Color? color,
  }) {
    return Account(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      last4Digits: last4Digits ?? this.last4Digits,
      color: color ?? this.color,
    );
  }
}

enum TransactionType { credit, debit }

class Transaction {
  final String id;
  final String accountId;
  final String title;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String category;

  Transaction({
    required this.id,
    required this.accountId,
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
    required this.category,
  });
}

enum BillCategory { electricity, water, internet, mobile, gas }

class Biller {
  final String id;
  final String name;
  final IconData icon;
  final BillCategory category;

  Biller({
    required this.id,
    required this.name,
    required this.icon,
    required this.category,
  });
}