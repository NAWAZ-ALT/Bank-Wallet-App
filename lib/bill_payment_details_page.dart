import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'app_constant.dart';
import 'models.dart';

class BillPaymentDetailsPage extends StatefulWidget {
  final Biller biller;
  final Function(Transaction) onTransaction;
  final List<Account> accounts;

  const BillPaymentDetailsPage({
    super.key,
    required this.biller,
    required this.onTransaction,
    required this.accounts,
  });

  @override
  _BillPaymentDetailsPageState createState() => _BillPaymentDetailsPageState();
}

class _BillPaymentDetailsPageState extends State<BillPaymentDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  Account? _selectedAccount;
  final _amountController = TextEditingController();
  final _consumerIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.accounts.isNotEmpty) {
      _selectedAccount = widget.accounts.first;
    }
  }

  void _handlePayBill() {
    if (_formKey.currentState!.validate()) {
      final amount = double.tryParse(_amountController.text) ?? 0.0;
      if (amount <= 0 || _selectedAccount == null || amount > _selectedAccount!.balance) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Invalid amount or insufficient funds.'),
            backgroundColor: AppConstant.ERROR_COLOR,
          ),
        );
        return;
      }

      final newTransaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        accountId: _selectedAccount!.id,
        title: '${widget.biller.name} Bill',
        amount: amount,
        date: DateTime.now(),
        type: TransactionType.debit,
        category: 'Bills',
      );

      widget.onTransaction(newTransaction);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully paid \$${amount.toStringAsFixed(2)} to ${widget.biller.name}!'),
          backgroundColor: AppConstant.SUCCESS_COLOR,
        ),
      );

      // Pop twice to go back to the dashboard/home screen
      int count = 0;
      Navigator.of(context).popUntil((_) => count++ >= 2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pay ${widget.biller.name}', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(widget.biller.icon, size: 60, color: AppConstant.SECONDARY_COLOR),
              const SizedBox(height: AppConstant.PADDING_LARGE),
              _buildDropdown(),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              _buildTextFormField(
                controller: _consumerIdController,
                label: 'Consumer ID / Account Number',
                icon: Icons.person_pin,
                validator: (val) => val!.isEmpty ? 'Enter a valid ID' : null,
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              _buildTextFormField(
                controller: _amountController,
                label: 'Amount',
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val!.isEmpty) return 'Enter amount';
                  if (double.tryParse(val) == null) return 'Enter a valid number';
                  return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              ElevatedButton(
                onPressed: _handlePayBill,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppConstant.PRIMARY_COLOR,
                  padding: const EdgeInsets.symmetric(vertical: AppConstant.PADDING_MEDIUM),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
                  ),
                ),
                child: Text('Pay Bill Now', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY, fontWeight: FontWeight.bold, fontSize: AppConstant.FONT_SUBTITLE)),
              ),
            ].animate(interval: 100.ms).fadeIn(duration: 300.ms).slideY(begin: 0.2),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonFormField<Account>(
      value: _selectedAccount,
      items: widget.accounts.map((Account account) {
        return DropdownMenuItem<Account>(
          value: account,
          child: Text('${account.name} (\$${account.balance.toStringAsFixed(2)})', style: GoogleFonts.poppins()),
        );
      }).toList(),
      onChanged: (Account? newValue) {
        setState(() {
          _selectedAccount = newValue;
        });
      },
      decoration: InputDecoration(
        labelText: 'From Account',
        labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
        prefixIcon: const Icon(Icons.account_balance_wallet, color: AppConstant.TEXT_SECONDARY),
        filled: true,
        fillColor: AppConstant.SURFACE_COLOR,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          borderSide: BorderSide.none,
        ),
      ),
      dropdownColor: AppConstant.SURFACE_COLOR,
      style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
    );
  }

  TextFormField _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppConstant.TEXT_SECONDARY),
        prefixIcon: Icon(icon, color: AppConstant.TEXT_SECONDARY),
        filled: true,
        fillColor: AppConstant.SURFACE_COLOR,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS),
          borderSide: BorderSide.none,
        ),
      ),
      validator: validator,
    );
  }
}