import 'package:flutter/material.dart';
import 'transaction_model.dart';

class SarafahPage extends StatefulWidget {
  final List<TransactionModel> transactions;

  const SarafahPage({super.key, required this.transactions});

  @override
  State<SarafahPage> createState() => _SarafahPageState();
}

class _SarafahPageState extends State<SarafahPage> {
  String? fromAccount;
  String? toAccount;
  TextEditingController amountController = TextEditingController();

  // حساب سعر الصرف
  double calculateExchange(double amount) {
    if (fromAccount == null || toAccount == null) return 0;

    if (fromAccount == 'SAR' && toAccount == 'YER') return amount * 425;
    if (fromAccount == 'YER' && toAccount == 'SAR') return amount / 428;
    if (fromAccount == 'USD' && toAccount == 'YER') return amount * 1616;
    if (fromAccount == 'YER' && toAccount == 'USD') return amount / 1680;

    return 0;
  }

  // نافذة التأكيد
  void showConfirmDialog() {
    double amount = double.tryParse(amountController.text) ?? 0;
    double total = calculateExchange(amount);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("تأكيد عملية التحويل"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("سعر الصرف: ${getRateText()}"),
               SizedBox(height: 8),
              Text("المبلغ المدخل: $amount"),
               SizedBox(height: 8),
              Text("المبلغ بعد الصرف: $total"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                //  إضافة العملية إلى سجل المعاملات 
                widget.transactions.add(
                  TransactionModel(
                    title: "عملية مصارفة",
                    amount:
                        "$amount $fromAccount → ${total.toStringAsFixed(2)} $toAccount",
                    date: DateTime.now().toString().substring(0, 16),
                    details:
                        "من: $fromAccount\nإلى: $toAccount\nسعر الصرف: ${getRateText()}",
                  ),
                );

                //  تنظيف الفيلدات بعد عملية التحويل
                setState(() {
                  fromAccount = null;
                  toAccount = null;
                  amountController.clear();
                });

                ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(content: Text("تم التحويل بنجاح")),
                );
              },
              child:  Text("تأكيد"),
            ),
          ],
        );
      },
    );
  }

  String getRateText() {
    if (fromAccount == 'SAR' && toAccount == 'YER') return '425';
    if (fromAccount == 'YER' && toAccount == 'SAR') return '1 / 428';
    if (fromAccount == 'USD' && toAccount == 'YER') return '1616';
    if (fromAccount == 'YER' && toAccount == 'USD') return '1 / 1680';
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text('مصارفة'), centerTitle: true),
      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            buildDropdown(
              label: 'من حساب',
              value: fromAccount,
              onChanged: (v) => setState(() => fromAccount = v),
            ),
             SizedBox(height: 15),

            buildDropdown(
              label: 'إلى حساب',
              value: toAccount,
              onChanged: (v) => setState(() => toAccount = v),
            ),
             SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration:  InputDecoration(
                labelText: 'المبلغ',
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (fromAccount == null ||
                      toAccount == null ||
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
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(value: 'YER', child: Text('ريال يمني')),
        DropdownMenuItem(value: 'SAR', child: Text('ريال سعودي')),
        DropdownMenuItem(value: 'USD', child: Text('دولار')),
      ],
      onChanged: onChanged,
    );
  }
}
