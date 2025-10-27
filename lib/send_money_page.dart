import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_constant.dart';
import 'models.dart';

class SendMoneyPage extends StatefulWidget {
  final List<Account> accounts;
  final Function(Transaction) onTransaction;

  const SendMoneyPage({super.key, required this.accounts, required this.onTransaction});

  @override
  _SendMoneyPageState createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final _formKey = GlobalKey<FormState>();
  Account? _selectedAccount;
  final _amountController = TextEditingController();
  final _recipientController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.accounts.isNotEmpty) {
      _selectedAccount = widget.accounts.first;
    }
  }

  void _handleSendMoney() {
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
        title: 'Sent to ${_recipientController.text}',
        amount: amount,
        date: DateTime.now(),
        type: TransactionType.debit,
        category: 'Transfer',
      );
      
      widget.onTransaction(newTransaction);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully sent \$$amount!'),
          backgroundColor: AppConstant.SUCCESS_COLOR,
        ),
      );
      
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Send Money', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
        backgroundColor: AppConstant.BACKGROUND_COLOR,
        iconTheme: const IconThemeData(color: AppConstant.TEXT_PRIMARY),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstant.PADDING_MEDIUM),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('From Account', style: GoogleFonts.poppins(color: AppConstant.TEXT_SECONDARY)),
              const SizedBox(height: AppConstant.PADDING_SMALL),
              DropdownButtonFormField<Account>(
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
                  filled: true,
                  fillColor: AppConstant.SURFACE_COLOR,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppConstant.BORDER_RADIUS)),
                ),
                dropdownColor: AppConstant.SURFACE_COLOR,
                style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE),
              TextFormField(
                controller: _recipientController,
                decoration: const InputDecoration(labelText: 'Recipient Email/ID'),
                 style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
                validator: (val) => val!.isEmpty ? 'Enter recipient' : null,
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(labelText: 'Amount', prefixText: '\$'),
                 style: const TextStyle(color: AppConstant.TEXT_PRIMARY),
                keyboardType: TextInputType.number,
                validator: (val) {
                   if (val!.isEmpty) return 'Enter amount';
                   if (double.tryParse(val) == null) return 'Enter a valid number';
                   return null;
                },
              ),
              const SizedBox(height: AppConstant.PADDING_LARGE * 2),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleSendMoney,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstant.PRIMARY_COLOR,
                    padding: const EdgeInsets.symmetric(vertical: AppConstant.PADDING_MEDIUM)
                  ),
                  child: Text('Send Money', style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}