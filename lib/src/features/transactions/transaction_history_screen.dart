
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revbank2/src/data/mock_data.dart';
import 'package:revbank2/src/models/transaction.dart';

final transactionsProvider = Provider<List<Transaction>>((ref) => mockTransactions);

class TransactionHistoryScreen extends ConsumerWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactions = ref.watch(transactionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
      ),
      body: Column(
        children: [
          _buildFilterChips(context),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: transaction.isDeposit
                          ? Colors.green.withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      child: Icon(
                        transaction.isDeposit ? Icons.arrow_downward : Icons.arrow_upward,
                        color: transaction.isDeposit ? Colors.green : Colors.red,
                      ),
                    ),
                    title: Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(transaction.category),
                    trailing: Text(
                      '${transaction.isDeposit ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: transaction.isDeposit ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FilterChip(label: const Text('All'), onSelected: (value) {}),
          FilterChip(label: const Text('Deposits'), onSelected: (value) {}),
          FilterChip(label: const Text('Withdrawals'), onSelected: (value) {}),
        ],
      ),
    );
  }
}
