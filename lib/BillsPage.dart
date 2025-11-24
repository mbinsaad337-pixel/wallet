import 'package:flutter/material.dart';
import 'globals.dart';

class BillsPage extends StatefulWidget {
  const BillsPage({super.key});

  @override
  State<BillsPage> createState() => _BillsPageState();
}

class _BillsPageState extends State<BillsPage> {
  Widget buildBillCard(String title, VoidCallback onTap,String linkimage) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              blurRadius: 6,
              spreadRadius: 1,
              color: Colors.black12,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(linkimage, width: 80),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "سداد الفواتير",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Center(
          child: Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              buildBillCard("الانترنت - يمن نت", () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => InternetBillPage()),
                );
              },"assets/icons/YemenNet.png"),

              buildBillCard("التلفون الثابت", () {},"assets/icons/hatfiy.png"),
              buildBillCard("عدن نت", () {},"assets/icons/Adennet.png"),
              buildBillCard("يمن فورجي", () {},"assets/icons/fore_G.png",),
            ],
          ),
        ),
      ),
    );
  }
}

//////////////////////////
class InternetBillPage extends StatefulWidget {
  const InternetBillPage({super.key});

  @override
  State<InternetBillPage> createState() => _InternetBillPageState();
}

// yemen net

class _InternetBillPageState extends State<InternetBillPage> {
  final  phoneController = TextEditingController();
  final  amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F8FA),
      appBar: AppBar(
        title: Text("سداد فواتير"),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.pop(context);
                });
              },
              child: Icon(Icons.arrow_forward),
            ),
          ),
        ],
        leading:  Icon(Icons.settings),
      ),

      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [
            // عنوان "الإنترنت"
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 SizedBox(width: 10),
                 Text(
                  "الانترنت",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // حقل رقم الهاتف
            Container(
              padding:  EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: phoneController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  labelText: "رقم الهاتف ",
                  prefixIcon: Icon(Icons.person),
                ),
              ),
            ),

            SizedBox(height: 10),

            Container(
              alignment: Alignment.centerRight,
              child: Text(
                "إستعلام",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 10),

            // حقل المبلغ
            Container(
              padding:  EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration:  InputDecoration(
                  border: InputBorder.none,
                  labelText: "المبلغ",
                  prefixIcon: Icon(Icons.account_balance_wallet),
                ),
              ),
            ),

             Spacer(),

            // زر سداد
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  String phone = phoneController.text.trim();
                  String amount = amountController.text.trim();

                  // التحقق من رقم الهاتف
                  if (phone.length != 8) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("⚠️ يجب أن يكون رقم الهاتف 8 أرقام"),
                      ),
                    );
                    return;
                  }

                  // التحقق من المبلغ
                  if (amount.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("⚠️ الرجاء إدخال مبلغ السداد")),
                    );
                    return;
                  }

                  // إظهار رسالة التأكيد
                  showDialog(
                    
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("تأكيد السداد"),
                        content: Text(
                          "هل تريد سداد مبلغ $amount ريال لرقم الهاتف $phone ؟",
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
                              int amountValue = int.tryParse(amount) ?? 0;
                              
                              currentBalance -= amountValue;

                              // تنفيذ العملية بعد التأكيد
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("✔️ تم السداد بنجاح")),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },

                child:  Text(
                  "سداد",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
