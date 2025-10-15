
import '../models/transaction.dart';

final List<Transaction> mockTransactions = [
  Transaction(
    id: '1',
    title: 'Mobile Top-up',
    category: 'Mobile',
    amount: 20.00,
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Transaction(
    id: '2',
    title: 'Bank Transfer',
    category: 'Transfer',
    amount: 150.00,
    date: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Transaction(
    id: '3',
    title: 'Deposit',
    category: 'Deposit',
    amount: 500.00,
    date: DateTime.now().subtract(const Duration(days: 3)),
    isDeposit: true,
  ),
  Transaction(
    id: '4',
    title: 'Grocery Shopping',
    category: 'Groceries',
    amount: 75.50,
    date: DateTime.now().subtract(const Duration(days: 4)),
  ),
  Transaction(
    id: '5',
    title: 'Netflix Subscription',
    category: 'Entertainment',
    amount: 15.99,
    date: DateTime.now().subtract(const Duration(days: 5)),
  ),
];
