import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'app_constant.dart';
import 'models.dart';
import 'widgets.dart';

class DashboardPage extends StatelessWidget {
  final User user;
  final List<Account> accounts;
  final List<Transaction> transactions;

  const DashboardPage({
    super.key,
    required this.user,
    required this.accounts,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    double totalBalance = accounts.fold(0, (sum, item) => sum + item.balance);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, ${user.name.split(' ')[0]}!',
              style: GoogleFonts.poppins(
                  color: AppConstant.TEXT_PRIMARY,
                  fontWeight: FontWeight.w600,
                  fontSize: AppConstant.FONT_TITLE),
            ),
            Text(
              'Welcome back to your wallet',
              style: GoogleFonts.poppins(
                  color: AppConstant.TEXT_SECONDARY, fontSize: AppConstant.FONT_BODY),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppConstant.TEXT_PRIMARY),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTotalBalanceCard(totalBalance),
            const SizedBox(height: AppConstant.PADDING_LARGE),
            Text(
              'Your Cards',
              style: GoogleFonts.poppins(
                fontSize: AppConstant.FONT_TITLE,
                fontWeight: FontWeight.w600,
                color: AppConstant.TEXT_PRIMARY,
              ),
            ),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            SizedBox(
              height: 210,
              child: PageView.builder(
                controller: PageController(viewportFraction: 0.9),
                itemCount: accounts.length,
                itemBuilder: (context, index) {
                  return AccountCard(account: accounts[index])
                      .animate()
                      .fadeIn(duration: 300.ms, delay: (100 * index).ms)
                      .slideX(begin: 0.5);
                },
              ),
            ),
            const SizedBox(height: AppConstant.PADDING_LARGE),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Transactions',
                  style: GoogleFonts.poppins(
                    fontSize: AppConstant.FONT_TITLE,
                    fontWeight: FontWeight.w600,
                    color: AppConstant.TEXT_PRIMARY,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('View All',
                      style: GoogleFonts.poppins(color: AppConstant.SECONDARY_COLOR)),
                ),
              ],
            ),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transactions.take(5).length,
              itemBuilder: (context, index) {
                return TransactionTile(transaction: transactions[index])
                    .animate()
                    .fadeIn(duration: 300.ms, delay: (100 * index).ms)
                    .slideY(begin: 0.2);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalBalanceCard(double totalBalance) {
    return Card(
      elevation: AppConstant.ELEVATION,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
      ),
      color: AppConstant.SURFACE_COLOR,
      child: Padding(
        padding: const EdgeInsets.all(AppConstant.PADDING_LARGE),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Balance',
                  style: GoogleFonts.poppins(
                    color: AppConstant.TEXT_SECONDARY,
                    fontSize: AppConstant.FONT_SUBTITLE,
                  ),
                ),
                const SizedBox(height: AppConstant.PADDING_SMALL),
                Text(
                  NumberFormat.currency(locale: 'en_US', symbol: '\$')
                      .format(totalBalance),
                  style: GoogleFonts.poppins(
                    color: AppConstant.TEXT_PRIMARY,
                    fontSize: AppConstant.FONT_DISPLAY,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.visibility_off_outlined,
                  color: AppConstant.TEXT_SECONDARY),
            )
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms).scaleXY(begin: 0.9, end: 1.0);
  }
}