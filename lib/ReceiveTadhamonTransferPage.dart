import 'package:flutter/material.dart';
import 'globals.dart';

class ReceiveTadhamonTransferPage extends StatefulWidget {
  const ReceiveTadhamonTransferPage({super.key});

  @override
  State<ReceiveTadhamonTransferPage> createState() =>
      _ReceiveTadhamonTransferPageState();
}

class _ReceiveTadhamonTransferPageState
    extends State<ReceiveTadhamonTransferPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final transferNumberCtrl = TextEditingController();
  final amountCtrl = TextEditingController();

  String? selectedAccount;

  // تنظيف الحقول
  void clearFields() {
    transferNumberCtrl.clear();
    amountCtrl.clear();
    selectedAccount = null;
    setState(() {});
  }

  // نافذة التأكيد
  void showConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("تأكيد استلام الحوالة"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("رقم الحوالة: ${transferNumberCtrl.text}"),
              SizedBox(height: 8),
              Text("إلى الحساب: ${selectedAccount ?? ''}"),
              SizedBox(height: 8),
              Text("المبلغ: ${amountCtrl.text}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                int amount = int.tryParse(amountCtrl.text) ?? 0;
                Navigator.pop(context);
                currentBalance += amount; // إغلاق التأكيد

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تم استلام الحوالة بنجاح")),
                );

                clearFields();
              },
              child: Text("تأكيد"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("استلام حوالة تضامن باي"), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // رقم الحوالة
              TextFormField(
                controller: transferNumberCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "رقم الحوالة *",
                  prefixIcon: Icon(Icons.qr_code_2),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "أدخل رقم الحوالة";
                  }
                  if (value.length < 5) {
                    return "رقم الحوالة غير صحيح";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),

              // الحساب
              DropdownButtonFormField(
                value: selectedAccount,
                items: [
                  DropdownMenuItem(value: "YER", child: Text("ريال يمني")),
                ],
                decoration: InputDecoration(
                  labelText: "إلى حساب *",
                  prefixIcon: Icon(Icons.account_balance_wallet),
                ),
                onChanged: (value) {
                  selectedAccount = value;
                  setState(() {});
                },
                validator: (value) => value == null ? "اختر الحساب" : null,
              ),

              SizedBox(height: 15),

              // المبلغ
              TextFormField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "المبلغ *",
                  prefixIcon: Icon(Icons.monetization_on),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "أدخل المبلغ";
                  }
                  final amount = int.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return "المبلغ غير صحيح";
                  }
                  return null;
                },
              ),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showConfirmDialog();
                    }
                  },
                  child: Text("استلام"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
