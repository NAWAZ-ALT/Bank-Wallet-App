import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_constant.dart';
import 'models.dart';
import 'dummy_data.dart';
import 'widgets.dart';
import 'dashboard_page.dart';
import 'accounts_page.dart';
import 'history_page.dart';
import 'profile_page.dart';
import 'send_money_page.dart';
import 'bill_payment_category_page.dart';

class HomePage extends StatefulWidget {
  final User user;
  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late User _user;
  List<Account> _accounts = List.from(DummyData.accounts);
  List<Transaction> _transactions = List.from(DummyData.transactions);

  void _addTransaction(Transaction transaction) {
    setState(() {
      _transactions.insert(0, transaction);
      // Update account balance
      final accountIndex =
          _accounts.indexWhere((acc) => acc.id == transaction.accountId);
      if (accountIndex != -1) {
        final account = _accounts[accountIndex];
        final newBalance = transaction.type == TransactionType.credit
            ? account.balance + transaction.amount
            : account.balance - transaction.amount;
        _accounts[accountIndex] = account.copyWith(balance: newBalance);
        
        // This is needed to update the pages list with new data
        _updatePages();
      }
    });
  }
  
  void _updateUser(User updatedUser) {
    setState(() {
      _user = updatedUser;
      _updatePages();
    });
  }

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _user = widget.user;
    _updatePages();
  }

  void _updatePages() {
     _pages = [
      DashboardPage(user: _user, accounts: _accounts, transactions: _transactions),
      AccountsPage(accounts: _accounts),
      HistoryPage(transactions: _transactions),
      ProfilePage(user: _user, onUpdateUser: _updateUser),
    ];
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemTapped: (index) => setState(() => _selectedIndex = index),
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () => _showTransferOptions(),
              backgroundColor: AppConstant.SECONDARY_COLOR,
              child: const Icon(Icons.send, color: AppConstant.BACKGROUND_COLOR),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  void _showTransferOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppConstant.SURFACE_COLOR,
      shape: const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(top: Radius.circular(AppConstant.BORDER_RADIUS)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(AppConstant.PADDING_LARGE),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Actions',
                style: GoogleFonts.poppins(
                  fontSize: AppConstant.FONT_TITLE,
                  fontWeight: FontWeight.w600,
                  color: AppConstant.TEXT_PRIMARY,
                ),
              ),
              const SizedBox(height: AppConstant.PADDING_MEDIUM),
              ListTile(
                leading: const Icon(Icons.arrow_upward,
                    color: AppConstant.SECONDARY_COLOR),
                title: Text('Send Money',
                    style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => SendMoneyPage(
                                accounts: _accounts,
                                onTransaction: _addTransaction,
                              )));
                },
              ),
              const Divider(color: Colors.white24),
              ListTile(
                leading: const Icon(Icons.arrow_downward,
                    color: AppConstant.SUCCESS_COLOR),
                title: Text('Add Funds',
                    style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const Divider(color: Colors.white24),
              ListTile(
                leading: const Icon(Icons.receipt_long,
                    color: AppConstant.PRIMARY_COLOR),
                title: Text('Pay a Bill',
                    style: GoogleFonts.poppins(color: AppConstant.TEXT_PRIMARY)),
                onTap: () {
                  Navigator.pop(context);
                   Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => BillPaymentCategoryPage(
                                accounts: _accounts,
                                onTransaction: _addTransaction,
                              )));
                },
              ),
            ],
          ),
        );
      },
    );
  }
}