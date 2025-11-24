import 'package:flutter/material.dart';

import 'globals.dart';

class ChargeBalancePage extends StatefulWidget {
  const ChargeBalancePage({super.key});

  @override
  State<ChargeBalancePage> createState() => _ChargeBalancePageState();
}

class _ChargeBalancePageState extends State<ChargeBalancePage> {
  final phoneController = TextEditingController();
  final amountController = TextEditingController();

  // التحقق من صحة رقم الهاتف
  bool isValidPhone(String phone) {
    if (phone.length != 9) return false;

    return phone.startsWith("77") ||
        phone.startsWith("78") ||
        phone.startsWith("73") ||
        phone.startsWith("70");
  }

  // الأنواع
  String selectedChargeType = "فواتير";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F8FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "شحن رصيد",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // رقم الهاتف
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                controller: phoneController,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        phoneController.clear();
                      });
                    },
                    icon: Icon(Icons.cancel),
                  ),
                  border: InputBorder.none,
                  hintText: "رقم الموبايل *",
                ),
              ),
            ),

            SizedBox(height: 12),

            Text(
              "استعلام",
              style: TextStyle(
                fontSize: 15,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 15),

            // أزرار أنواع الشحن
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 10,
              runSpacing: 10,
              children: [
                typeButton("فواتير"),
                typeButton("دفع مسبق"),
                typeButton("سداد و تفعيل الباقات"),
                typeButton("تفعيل الباقات فقط"),
                typeButton("سداد و تفعيل الباقات مع السلفة"),
              ],
            ),

            SizedBox(height: 20),

            // إذا كان نوع الشحن فواتير أو دفع مسبق → اعرض واجهة السداد
            if (selectedChargeType == "فواتير" ||
                selectedChargeType == "دفع مسبق")
              buildBillsUI()
            else
              buildPackagesUI(), // غير ذلك → اعرض الباقات كما كانت
          ],
        ),
      ),
    );
  }

  // واجهة فواتير + دفع مسبق
  Widget buildBillsUI() {
    return Column(
      children: [
        // حقل المبلغ
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: TextField(
            controller: amountController,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "المبلغ *",
            ),
          ),
        ),

        SizedBox(height: 30),

        // زر السداد
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => confirmPayment(),
            child: Text(
              "سداد",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  // شاشة الباقات
  Widget buildPackagesUI() {
    return Column(
      children: [
        packageCard("باقة توفير 7 جيجا", "3,000", "فوري - شهري"),
        packageCard("باقة توفير 6 جيجا", "2,250", "فوري - شهري"),
        packageCard("باقة توفير 5 جيجا", "2,300", "فوري - أسبوعي"),
      ],
    );
  }

  // زر نوع الشحن
  Widget typeButton(String text) {
    bool selected = selectedChargeType == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedChargeType = text;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.blue),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // بطاقة باقة
  Widget packageCard(String title, String price, String desc) {
    return Card(
      color: Colors.white70,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(title, style: TextStyle(fontSize: 18)),
            SizedBox(height: 5),
            Text(desc, style: TextStyle(color: Colors.grey.shade700)),
            SizedBox(height: 8),
            Text(
              "$price ريال يمني",
              style: TextStyle(
                fontSize: 18,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),

            Center(
              child: GestureDetector(
                onTap: () => showConfirmDialog(title, price),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "اشتراك",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // تأكيد سداد الفواتير أو الدفع المسبق
  void confirmPayment() {
    String phone = phoneController.text.trim();
    String amount = amountController.text.trim();

    if (!isValidPhone(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("رقم الهاتف غير صحيح!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (amount.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("الرجاء إدخال المبلغ"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("تأكيد السداد"),
        content: Text("سيتم خصم $amount ريال للرقم:\n$phone"),
        actions: [
          TextButton(
            child: Text("تراجع"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: Text("موافقة"),
            onPressed: () {
              int amount = int.tryParse(amountController.text) ?? 0;
              currentBalance -= amount;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("تم تنفيذ العملية بنجاح ✔")),
              );
            },
          ),
        ],
      ),
    );
  }

  // نافذة تأكيد الباقات
  void showConfirmDialog(String packageName, String price) {
    String phone = phoneController.text.trim();

    if (!isValidPhone(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "رقم الهاتف غير صحيح! يجب أن يكون 9 أرقام ويبدأ بـ 77 أو 78 أو 73 أو 70",
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("تأكيد العملية"),
          content: Text(
            "سيتم خصم $price ريال للاشتراك في ($packageName) للرقم:\n$phone",
          ),
          actions: [
            TextButton(
              child: Text("تراجع"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("موافقة"),
              onPressed: () {
                int amount4 = int.tryParse(price) ?? 0;
                currentBalance -= amount4;
                Navigator.pop(context);
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("تم التنفيذ بنجاح ✔")));
              },
            ),
          ],
        );
      },
    );
  }
}
