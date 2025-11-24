import 'package:flutter/material.dart';

class CancelTadhamonTransferPage extends StatefulWidget {
  const CancelTadhamonTransferPage({super.key});

  @override
  State<CancelTadhamonTransferPage> createState() =>
      _CancelTadhamonTransferPageState();
}

class _CancelTadhamonTransferPageState
    extends State<CancelTadhamonTransferPage> {
  final _formKey = GlobalKey<FormState>();
  final transferNumberCtrl = TextEditingController();

  // تنظيف الحقل بعد الإلغاء
  void clearFields() {
    transferNumberCtrl.clear();
    setState(() {});
  }

  // رسالة التأكيد
  Future<void> showConfirmDialog() async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title:  Text("تأكيد الإلغاء"),
        content:  Text("هل أنت متأكد من رغبتك في إلغاء الحوالة؟"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text("رجوع"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // اغلاق الرسالة

              // بعد التأكيد نُظهر رسالة نجاح
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                  content: Text("✨ تم إلغاء الحوالة بنجاح"),
                  duration: Duration(seconds: 2),
                ),
              );

              clearFields();
            },
            child:  Text("تأكيد"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("إلغاء حوالة تضامن باي")),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
               SizedBox(height: 15),

              // رقم الحوالة
              TextFormField(
                controller: transferNumberCtrl,
                keyboardType: TextInputType.number,
                decoration:  InputDecoration(
                  labelText: "رقم الحوالة *",
                  prefixIcon: Icon(Icons.confirmation_number),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "الرجاء إدخال رقم الحوالة";
                  }
                  if (value.length < 5) {
                    return "رقم الحوالة غير صحيح";
                  }
                  return null;
                },
              ),

               SizedBox(height: 40),

              // زر إلغاء الحوالة
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showConfirmDialog();
                    }
                  },
                  child:  Text("إلغاء"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
