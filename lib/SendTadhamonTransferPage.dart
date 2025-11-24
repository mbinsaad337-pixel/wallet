import 'package:flutter/material.dart';
import 'globals.dart';

class SendTadhamonTransferPage extends StatefulWidget {
  const SendTadhamonTransferPage({super.key});

  @override
  State<SendTadhamonTransferPage> createState() =>
      _SendTadhamonTransferPageState();
}

class _SendTadhamonTransferPageState extends State<SendTadhamonTransferPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final mobileCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final amountCtrl = TextEditingController();

  // Dropdown values
  String? selectedGovernorate;
  String? selectedDistrict;
  String? selectedPurpose;

  // Example dummy data
  List<String> governorates = ["حضرموت", "عدن", "صنعاء"];
  List<String> districts = ["مديرية سيئون", "مديرية المكلا"];
  List<String> purposes = ["شخصي", "تجاري"];

  // Clear everything after success
  void clearFields() {
    mobileCtrl.clear();
    nameCtrl.clear();
    amountCtrl.clear();
    selectedGovernorate = null;
    selectedDistrict = null;
    selectedPurpose = null;
    setState(() {});
  }

  // رسالة تأكيد قبل الإرسال
  void showConfirmDialog() {
    final amount = amountCtrl.text;
    final mobile = mobileCtrl.text;
    final name = nameCtrl.text;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("تأكيد إرسال الحوالة"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("الاسم: $name"),
              Text("رقم الموبايل: $mobile"),
              Text("المبلغ: $amount ريال"),
              Text("المحافظة: $selectedGovernorate"),
              Text("المديرية: $selectedDistrict"),
              Text("الغرض: $selectedPurpose"),
              SizedBox(height: 10),
              Text("هل تريد تأكيد عملية الإرسال؟"),
            ],
          ),
          actions: [
            TextButton(
              child: Text("إلغاء"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("تأكيد"),
              onPressed: () {
                int amount = int.tryParse(amountCtrl.text) ?? 0;
                currentBalance -= amount;
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("تم إرسال الحوالة بنجاح")),
                );

                clearFields(); // ← تنظيف الحقول بعد التأكيد فقط
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إرسال حوالة تضامن باي")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // رقم الموبايل
              TextFormField(
                controller: mobileCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "رقم الموبايل *",
                  prefixIcon: Icon(Icons.phone_android),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "الرجاء إدخال رقم الموبايل";
                  }
                  if (value.length != 9) {
                    return "رقم الموبايل غير صحيح";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),

              // اسم المستلم
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "اسم المستلم *",
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    value!.isEmpty ? "الرجاء إدخال الاسم" : null,
              ),

              SizedBox(height: 15),

              // المحافظة
              DropdownButtonFormField(
                value: selectedGovernorate,
                items: governorates
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                decoration: InputDecoration(
                  labelText: "المحافظة *",
                  prefixIcon: Icon(Icons.location_on),
                ),
                onChanged: (value) {
                  selectedGovernorate = value;
                  setState(() {});
                },
                validator: (value) => value == null ? "اختر المحافظة" : null,
              ),

              const SizedBox(height: 15),

              // المديرية
              DropdownButtonFormField(
                value: selectedDistrict,
                items: districts
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                decoration: InputDecoration(
                  labelText: "المديرية *",
                  prefixIcon: Icon(Icons.location_city),
                ),
                onChanged: (value) {
                  selectedDistrict = value;
                  setState(() {});
                },
                validator: (value) => value == null ? "اختر المديرية" : null,
              ),

              SizedBox(height: 15),

              // الغرض
              DropdownButtonFormField(
                value: selectedPurpose,
                items: purposes
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                decoration: InputDecoration(
                  labelText: "الغرض *",
                  prefixIcon: Icon(Icons.assignment),
                ),
                onChanged: (value) {
                  selectedPurpose = value;
                  setState(() {});
                },
                validator: (value) => value == null ? "اختر الغرض" : null,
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
                  if (value!.isEmpty) return "أدخل المبلغ";
                  final amount = int.tryParse(value);
                  if (amount == null || amount <= 0) {
                    return "المبلغ غير صحيح";
                  }
                  return null;
                },
              ),

              SizedBox(height: 25),

              // زر الإرسال
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showConfirmDialog(); // ← هنا نعرض رسالة التأكيد
                    }
                  },
                  child: Text("إرسال"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
