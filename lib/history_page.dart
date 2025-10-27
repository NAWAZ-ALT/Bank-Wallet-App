import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'models.dart';
import 'widgets.dart';

class HistoryPage extends StatelessWidget {
  final List<Transaction> transactions;
  const HistoryPage({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Transaction History',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppConstant.TEXT_PRIMARY,
          ),
        ),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
      ),
      body: transactions.isEmpty
          ? Center(
              child: Text(
                'No transactions yet.',
                style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionTile(transaction: transactions[index])
                    .animate()
                    .fadeIn(delay: (50 * index).ms)
                    .slideY(begin: 0.1);
              },
            ),
    );
  }
}