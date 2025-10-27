import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_constant.dart';
import 'bill_payment_details_page.dart';
import 'dummy_data.dart';
import 'models.dart';

class BillPaymentCategoryPage extends StatelessWidget {
  final Function(Transaction) onTransaction;
  final List<Account> accounts;

  const BillPaymentCategoryPage({
    super.key,
    required this.onTransaction,
    required this.accounts,
  });

  @override
  Widget build(BuildContext context) {
    final billers = DummyData.billers;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pay a Bill',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppConstant.TEXT_PRIMARY,
          ),
        ),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppConstant.PADDING_MEDIUM,
          mainAxisSpacing: AppConstant.PADDING_MEDIUM,
          childAspectRatio: 1.2,
        ),
        itemCount: billers.length,
        itemBuilder: (context, index) {
          final biller = billers[index];
          return _buildCategoryCard(context, biller)
              .animate()
              .fadeIn(delay: (100 * index).ms)
              .scale(begin: const Offset(0.9, 0.9));
        },
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, Biller biller) {
    return Card(
      color: AppConstant.SURFACE_COLOR,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BillPaymentDetailsPage(
                biller: biller,
                onTransaction: onTransaction,
                accounts: accounts,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(biller.icon, size: 40, color: AppConstant.SECONDARY_COLOR),
            const SizedBox(height: AppConstant.PADDING_MEDIUM),
            Text(
              biller.name,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppConstant.TEXT_PRIMARY,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}