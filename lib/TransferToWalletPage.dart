import 'package:flutter/material.dart';
import 'transaction_model.dart';
import 'globals.dart';


class TransferToWalletPage extends StatefulWidget {
  final List<TransactionModel> transactions;
  const TransferToWalletPage({super.key, required this.transactions});
  @override
  _TransferToWalletPageState createState() => _TransferToWalletPageState();
}

class _TransferToWalletPageState extends State<TransferToWalletPage> {
  String? selectedAccount = "ريال يمني";
  TextEditingController phoneController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  final List<String> accounts = ["ريال يمني", "ريال سعودي", "دولار"];

  // التحقق من رقم الهاتف
  bool validateYemenNumber(String number) {
    RegExp pattern = RegExp(r"^(70|71|73|77|78)[0-9]{7}$");
    return pattern.hasMatch(number);
  }

  // رسالة التأكيد قبل التحويل
  void showConfirmDialog(String number, String amount) {
    double amountValue = double.tryParse(amount) ?? 0;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("تأكيد التحويل"),
          content: Text(
            "سيتم التحويل إلى رقم: $number\n"
            "المبلغ: $amount\n"
            "من حسابك: $selectedAccount",
          ),
          actions: [
            TextButton(
              child: Text("إلغاء"),
              onPressed: () => Navigator.pop(context),
            ),

            ElevatedButton(
              child: Text("تأكيد"),
              onPressed: () {
                Navigator.pop(context);
                currentBalance -= amountValue;

                widget.transactions.add(
                  TransactionModel(
                    title: "تحويل إلى محفظة",
                    amount: "$amount ${selectedAccount ?? ''}",
                    date: DateTime.now().toString().substring(0, 16),
                    details: "تحويل إلى: $number",
                  ),
                );

                setState(() {
                  phoneController.clear();
                  amountController.clear();
                  selectedAccount = "ريال يمني";
                });
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("تم إرسال طلب التحويل")));
              },
            ),
          ],
        );
      },
    );
  }

  void onTransferPressed() {
    String phone = phoneController.text.trim();
    String amount = amountController.text.trim();

    if (!validateYemenNumber(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "الرجاء إدخال رقم صحيح يبدأ بـ 70/71/73/77/78 ويتكون من 9 أرقام",
          ),
        ),
      );
      return;
    }

    if (amount.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("الرجاء إدخال المبلغ")));
      return;
    }

    showConfirmDialog(phone, amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff5f8fa),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "تحويل إلى محفظة",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // القائمة المنسدلة كاملة العرض
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: DropdownButtonFormField<String>(
                value: selectedAccount,
                isExpanded: true,
                decoration: InputDecoration(
                  labelText: "من حساب",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: accounts.map((acc) {
                  return DropdownMenuItem(value: acc, child: Text(acc));
                }).toList(),
                onChanged: (value) {
                  setState(() => selectedAccount = value);
                },
              ),
            ),

            SizedBox(height: 16),

            // رقم الموبايل
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "رقم الموبايل",
                prefixIcon: Icon(Icons.phone_android),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 16),

            // المبلغ
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "المبلغ",
                prefixIcon: Icon(Icons.monetization_on),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            SizedBox(height: 40),

            // زر التحويل
            Container(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "تحويل",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                onPressed: onTransferPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
