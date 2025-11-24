import 'package:flutter/material.dart';
import 'transaction_model.dart';
import 'globals.dart';

class BankTransferPage extends StatefulWidget {
  final List<TransactionModel> transactions;
  const BankTransferPage({super.key, required this.transactions});

  @override
  State<BankTransferPage> createState() => _BankTransferPageState();
}

class _BankTransferPageState extends State<BankTransferPage> {
  String? fromBank;
  String? toWallet;
  TextEditingController amountController = TextEditingController();

  // نافذة التأكيد
  void showConfirmDialog() {
    double amount = double.tryParse(amountController.text) ?? 0;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("تأكيد عملية التحويل"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("من الحساب البنكي: ${fromBank ?? ''}"),
              SizedBox(height: 8),
              Text("إلى حساب: ${toWallet ?? ''}"),
              SizedBox(height: 8),
              Text("المبلغ: $amount YER"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                currentBalance += amount;

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("تم التحويل بنجاح")));

                widget.transactions.add(
                  TransactionModel(
                    title: "التحويل من الحساب البنكي",
                    amount: "$amount",
                    date: DateTime.now().toString().substring(0, 16),
                    details: "من حساب البنك$fromBank الى $toWallet",
                  ),
                );

                // مسح الحقول
                setState(() {
                  fromBank = null;
                  toWallet = null;
                  amountController.clear();
                });
              },
              child:  Text("تأكيد"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('التحويل من الحساب البنكي'),
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildDropdown(
              label: 'الحساب البنكي',
              value: fromBank,
              items: const [
                DropdownMenuItem(value: 'Bank A', child: Text('Bank A')),
                DropdownMenuItem(value: 'Bank B', child: Text('Bank B')),
                DropdownMenuItem(value: 'Bank C', child: Text('Bank C')),
              ],
              onChanged: (v) => setState(() => fromBank = v),
            ),
             SizedBox(height: 15),

            buildDropdown(
              label: 'إلى حساب',
              value: toWallet,
              items:  [
                DropdownMenuItem(value: 'YER Wallet', child: Text('ريال يمني')),
              ],
              onChanged: (v) => setState(() => toWallet = v),
            ),
             SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'المبلغ',
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (fromBank == null ||
                      toWallet == null ||
                      amountController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('يرجى تعبئة جميع الحقول')),
                    );
                    return;
                  }
                  showConfirmDialog();
                },
                child:  Text('تحويل'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDropdown({
    required String label,
    required String? value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border:  OutlineInputBorder(),
      ),
      items: items,
      onChanged: onChanged,
    );
  }
}
