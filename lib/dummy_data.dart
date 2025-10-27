import 'package:flutter/material.dart';
import 'models.dart';

class DummyData {
  static final User user = User(
    id: 'u1',
    name: 'Alexender Smith',
    email: 'alex.smith@example.com',
    avatarUrl: 'https://ui-avatars.com/api/?name=Alex+Smith&background=673AB7&color=fff&size=128',
  );

  static List<Account> accounts = [
    Account(
      id: 'a1',
      name: 'Primary Checking',
      balance: 5480.50,
      last4Digits: '1234',
      color: const Color(0xFF673AB7), // Deep Purple
    ),
    Account(
      id: 'a2',
      name: 'Savings Account',
      balance: 12345.99,
      last4Digits: '5678',
      color: const Color(0xFF009688), // Teal
    ),
     Account(
      id: 'a3',
      name: 'Business Account',
      balance: 850.25,
      last4Digits: '9876',
      color: const Color(0xFFE91E63), // Pink
    ),
  ];

  static List<Transaction> transactions = [
    Transaction(
      id: 't1',
      accountId: 'a1',
      title: 'Netflix Subscription',
      amount: 15.99,
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: TransactionType.debit,
      category: 'Entertainment',
    ),
    Transaction(
      id: 't2',
      accountId: 'a1',
      title: 'Salary Deposit',
      amount: 2500.00,
      date: DateTime.now().subtract(const Duration(days: 3)),
      type: TransactionType.credit,
      category: 'Income',
    ),
    Transaction(
      id: 't3',
      accountId: 'a2',
      title: 'Starbucks Coffee',
      amount: 5.75,
      date: DateTime.now().subtract(const Duration(days: 4)),
      type: TransactionType.debit,
      category: 'Food',
    ),
    Transaction(
      id: 't4',
      accountId: 'a1',
      title: 'Amazon Purchase',
      amount: 78.50,
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: TransactionType.debit,
      category: 'Shopping',
    ),
    Transaction(
      id: 't5',
      accountId: 'a2',
      title: 'Transfer from Checking',
      amount: 500.00,
      date: DateTime.now().subtract(const Duration(days: 7)),
      type: TransactionType.credit,
      category: 'Transfer',
    ),
  ];

  static List<Biller> billers = [
    Biller(id: 'b1', name: 'City Power', icon: Icons.lightbulb_outline, category: BillCategory.electricity),
    Biller(id: 'b2', name: 'Aqua Flow', icon: Icons.water_drop_outlined, category: BillCategory.water),
    Biller(id: 'b3', name: 'ConnectNet', icon: Icons.wifi, category: BillCategory.internet),
    Biller(id: 'b4', name: 'AirVoice Mobile', icon: Icons.phone_android, category: BillCategory.mobile),
    Biller(id: 'b5', name: 'GasCorp Energy', icon: Icons.local_fire_department_outlined, category: BillCategory.gas),
    Biller(id: 'b6', name: 'State Electric', icon: Icons.lightbulb, category: BillCategory.electricity),
  ];
}