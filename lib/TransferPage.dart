import 'package:flutter/material.dart';
import 'transaction_model.dart';
import 'SarafahPage.dart';
import 'BankTransferPage.dart';
import 'TransferToWalletPage.dart';
class TransferPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const TransferPage({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F8FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
        title:  Text(
          "التحويلات المالية",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      // ------------------------
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          transferCard(
            title: "تحويل إلى محفظة",
            icon: Icons.account_balance_wallet_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      TransferToWalletPage(transactions: transactions),
                ),
              );
            },
          ),

          SizedBox(height: 12),

          transferCard(
            title: "مصــارفة",
            icon: Icons.swap_horiz,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SarafahPage(transactions: transactions),
                ),
              );
            },
          ),

           SizedBox(height: 12),

          transferCard(
            title: "التحويل من الحساب البنكي",
            icon: Icons.account_balance_outlined,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BankTransferPage(transactions: transactions),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // -------------------------
  //       تصميم الكارد
  // -------------------------
  Widget transferCard({
    required String title,
    required IconData icon,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 32, color: Colors.blue),
              Text(
                title,
                style:  TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
//              الصفحات الفرعية
// --------------------------------------------------


// Full Flutter page with confirmation dialog and exchange rate logic


