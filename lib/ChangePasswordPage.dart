import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final oldPass = TextEditingController();
    final newPass = TextEditingController();
    final confirmPass = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("تغيير كلمة المرور"),
        centerTitle: true,
      ),

      body: Padding(
        padding:  EdgeInsets.all(16.0),
        child: Column(
          children: [
            // كلمة المرور الحالية
            TextField(
              controller: oldPass,
              obscureText: true,
              decoration:  InputDecoration(
                labelText: "كلمة المرور الحالية",
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 16),

            // كلمة المرور الجديدة
            TextField(
              controller: newPass,
              obscureText: true,
              decoration:  InputDecoration(
                labelText: "كلمة المرور الجديدة",
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 16),

            // تأكيد كلمة المرور
            TextField(
              controller: confirmPass,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "تأكيد كلمة المرور",
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 30),

            // زر الحفظ
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child:  Text("حفظ"),
                onPressed: () {
                  if (newPass.text != confirmPass.text) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(
                        backgroundColor: Colors.red,
                        content: Text("كلمة المرور الجديدة غير متطابقة"),
                      ),
                    );
                    return;
                  }

                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text("تم تغيير كلمة المرور بنجاح"),
                      backgroundColor: Colors.green,
                    ),
                  );

                  Navigator.pop(context); // رجوع للصفحة السابقة
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
