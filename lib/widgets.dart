import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'app_constant.dart';
import 'models.dart';

class AccountCard extends StatelessWidget {
  final Account account;
  final bool isClickable;

  const AccountCard({super.key, required this.account, this.isClickable = false});

  @override
  Widget build(BuildContext context) {
    return Transform(
      transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateY(-0.1),
      alignment: FractionalOffset.center,
      child: AspectRatio(
        aspectRatio: 1.586, // Credit card aspect ratio
        child: Card(
          elevation: AppConstant.ELEVATION,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          ),
          child: InkWell(
            onTap: isClickable ? () {} : null,
            borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                gradient: LinearGradient(
                  colors: [account.color.withOpacity(0.8), account.color],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.all(AppConstant.PADDING_LARGE),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        account.name,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Icon(Icons.wallet, color: Colors.white70, size: 30),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '**** **** **** ${account.last4Digits}',
                        style: GoogleFonts.sourceCodePro(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2.0,
                        ),
                      ),
                      const SizedBox(height: AppConstant.PADDING_MEDIUM),
                       Text('BALANCE', style: GoogleFonts.poppins(color: Colors.white70, fontSize: AppConstant.FONT_CAPTION)),
                      Text(
                        NumberFormat.currency(locale: 'en_US', symbol: '\$')
                            .format(account.balance),
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: AppConstant.FONT_HEADLINE,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.type == TransactionType.credit;
    final amountColor =
        isCredit ? AppConstant.SUCCESS_COLOR : AppConstant.TEXT_PRIMARY;
    final amountPrefix = isCredit ? '+ ' : '- ';

    return Card(
      color: AppConstant.SURFACE_COLOR,
      margin: const EdgeInsets.only(bottom: AppConstant.PADDING_MEDIUM),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              isCredit ? AppConstant.SUCCESS_COLOR.withOpacity(0.2) : AppConstant.ERROR_COLOR.withOpacity(0.2),
          child: Icon(
            isCredit ? Icons.arrow_downward : Icons.arrow_upward,
            color: isCredit ? AppConstant.SUCCESS_COLOR : AppConstant.ERROR_COLOR,
          ),
        ),
        title: Text(
          transaction.title,
          style: GoogleFonts.poppins(
              fontWeight: FontWeight.w500, color: AppConstant.TEXT_PRIMARY),
        ),
        subtitle: Text(
          DateFormat('MMM d, yyyy').format(transaction.date),
          style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY),
        ),
        trailing: Text(
          '$amountPrefix${NumberFormat.currency(locale: 'en_US', symbol: '\$').format(transaction.amount)}',
          style: GoogleFonts.poppins(
            color: amountColor,
            fontWeight: FontWeight.bold,
            fontSize: AppConstant.FONT_SUBTITLE,
          ),
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: AppConstant.SURFACE_COLOR,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(icon: Icons.dashboard, label: 'Home', index: 0),
          _buildNavItem(icon: Icons.account_balance, label: 'Accounts', index: 1),
          const SizedBox(width: 40), // The space for the FAB
          _buildNavItem(icon: Icons.history, label: 'History', index: 2),
          _buildNavItem(icon: Icons.person, label: 'Profile', index: 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      {required IconData icon, required String label, required int index}) {
    final isSelected = selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? AppConstant.SECONDARY_COLOR : AppConstant.TEXT_SECONDARY,
      ),
      onPressed: () => onItemTapped(index),
      tooltip: label,
    );
  }
}