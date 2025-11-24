import 'package:flutter/material.dart';

class VisaCardPage extends StatefulWidget {
  const VisaCardPage({super.key});

  @override
  State<VisaCardPage> createState() => _VisaCardPageState();
}

class _VisaCardPageState extends State<VisaCardPage> {
  TextEditingController cardNumberController = TextEditingController();
  TextEditingController holderNameController = TextEditingController();
  TextEditingController expiryController = TextEditingController();
  TextEditingController cvvController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  // التحقق من صحة الإدخال
  bool validateInputs() {
    if (cardNumberController.text.length != 16) {
      showError("رقم البطاقة يجب أن يكون 16 رقم");
      return false;
    }

    if (holderNameController.text.isEmpty) {
      showError("يرجى إدخال اسم حامل البطاقة");
      return false;
    }

    if (!RegExp(r"^(0[1-9]|1[0-2])\/\d{2}$").hasMatch(expiryController.text)) {
      showError("تاريخ الانتهاء غير صحيح (MM/YY)");
      return false;
    }

    if (cvvController.text.length != 3) {
      showError("CVV يجب أن يكون 3 أرقام");
      return false;
    }

    if (amountController.text.isEmpty ||
        double.tryParse(amountController.text) == null) {
      showError("يرجى إدخال مبلغ صحيح");
      return false;
    }

    return true;
  }

  // رسالة خطأ
  void showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  // نافذة التأكيد
  void showConfirmDialog() {
    double amount = double.parse(amountController.text);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("تأكيد العملية"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("اسم حامل البطاقة: ${holderNameController.text}"),
               SizedBox(height: 6),
              Text("رقم البطاقة: ${cardNumberController.text}"),
               SizedBox(height: 6),
              Text("تاريخ الانتهاء: ${expiryController.text}"),
              SizedBox(height: 6),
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
                Navigator.pop(context);

                // ⭐ تنظيف الحقول بعد التأكيد
                setState(() {
                  cardNumberController.clear();
                  holderNameController.clear();
                  expiryController.clear();
                  cvvController.clear();
                  amountController.clear();
                });

                ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(content: Text("تم تنفيذ العملية بنجاح")),
                );
              },
              child:  Text("تأكيد"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("واجهة الفيزا كارد"),
        centerTitle: true,
      ),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildField(
                controller: cardNumberController,
                label: "رقم البطاقة",
                hint: "0000 0000 0000 0000",
                keyboard: TextInputType.number,
              ),
               SizedBox(height: 15),

              buildField(
                controller: holderNameController,
                label: "اسم حامل البطاقة",
                hint: "Name on Card",
              ),
               SizedBox(height: 15),

              buildField(
                controller: expiryController,
                label: "تاريخ الانتهاء",
                hint: "MM/YY",
                keyboard: TextInputType.datetime,
              ),
               SizedBox(height: 15),

              buildField(
                controller: cvvController,
                label: "CVV",
                hint: "***",
                keyboard: TextInputType.number,
              ),
               SizedBox(height: 15),

              buildField(
                controller: amountController,
                label: "المبلغ",
                hint: "Amount",
                keyboard: TextInputType.number,
              ),

               SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (validateInputs()) {
                      showConfirmDialog();
                    }
                  },
                  child:  Text("تنفيذ العملية"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
        hintText: hint,
      ),
    );
  }
}
