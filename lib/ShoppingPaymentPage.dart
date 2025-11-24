// Flutter page: سداد مشتريات مع تأكيد وتنظيف + مسح باركود
// ملاحظة: لعمل مسح الباركود استخدم حزمة مثل: mobile_scanner

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'globals.dart';

class PurchasePaymentPage extends StatefulWidget {
  const PurchasePaymentPage({super.key});

  @override
  State<PurchasePaymentPage> createState() => _PurchasePaymentPageState();
}

class _PurchasePaymentPageState extends State<PurchasePaymentPage> {
  String? fromAccount;
  final pointController = TextEditingController();
  final amountController = TextEditingController();

  // فتح الكاميرا لمسح الباركود
  void scanBarcode() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title:  Text("مسح الباركود")),
          body: MobileScanner(
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              if (barcodes.isNotEmpty) {
                final String code = barcodes.first.rawValue ?? '';
                Navigator.pop(context);
                setState(() => pointController.text = code);
              }
            },
          ),
        ),
      ),
    );
  }

  // نافذة التأكيد
  void showConfirmDialog() {
    String point = pointController.text;
    double amount = double.tryParse(amountController.text) ?? 0;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("تأكيد السداد"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("رقم النقطة: $point"),
               SizedBox(height: 8),
              Text("المبلغ: $amount"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child:  Text("إلغاء"),
            ),
            ElevatedButton(
              onPressed: () {
                currentBalance -= amount;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("تم السداد بنجاح")),
                );
                clearFields();
              },
              child:  Text("تأكيد"),
            )
          ],
        );
      },
    );
  }

  // تنظيف الفيلدات
  void clearFields() {
    setState(() {
      fromAccount = null;
      pointController.clear();
      amountController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('سداد مشتريات'),
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            // من حساب
            DropdownButtonFormField<String>(
              value: fromAccount,
              decoration: const InputDecoration(
                labelText: 'من حساب',
                border: OutlineInputBorder(),
              ),
              items:  [
                DropdownMenuItem(value: 'YER', child: Text('ريال يمني')),
              ],
              onChanged: (v) => setState(() => fromAccount = v),
            ),
             SizedBox(height: 15),

            // رقم النقطة + زر الكاميرا
            TextField(
              controller: pointController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'رقم النقطة',
                border:  OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon:  Icon(Icons.qr_code_scanner),
                  onPressed: scanBarcode,
                ),
              ),
            ),
             SizedBox(height: 15),

            // المبلغ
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
                  if (fromAccount == null || pointController.text.isEmpty || amountController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text('يرجى تعبئة جميع الحقول')),
                    );
                    return;
                  }

                  double amount = double.tryParse(amountController.text) ?? 0;
                  if (amount < 100 || amount > 1000000) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('الحد 100 - 1,000,000 ريال')), 
                    );
                    return ;    
                    
                  }

                  showConfirmDialog();
                },
                child:  Text('سداد'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
