import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'models.dart';
import 'widgets.dart';

class AccountsPage extends StatelessWidget {
  final List<Account> accounts;

  const AccountsPage({super.key, required this.accounts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Accounts',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppConstant.TEXT_PRIMARY,
          ),
        ),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        itemCount: accounts.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppConstant.PADDING_MEDIUM),
            child: AccountCard(account: accounts[index], isClickable: true)
                .animate()
                .fadeIn(delay: (100 * index).ms)
                .slideX(begin: -0.2),
          );
        },
      ),
    );
  }
}