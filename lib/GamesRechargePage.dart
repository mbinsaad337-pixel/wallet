import 'package:flutter/material.dart';
class GamesRechargePage extends StatefulWidget {
  const GamesRechargePage({super.key});

  @override
  State<GamesRechargePage> createState() => _GamesRechargePageState();
}

class _GamesRechargePageState extends State<GamesRechargePage> {
  final _formKey = GlobalKey<FormState>();

  final userIdCtrl = TextEditingController();
  final amountCtrl = TextEditingController();

  String? selectedGame;

  List<String> games = [
    "شحن كلاش أوف كلانس",
    "شحن شدات ببجي",
    "شحن ببجي نيو ستيت",
    "شحن ببجي مباشر",
  ];

  void clearFields() {
    userIdCtrl.clear();
    amountCtrl.clear();
    selectedGame = null;
    setState(() {});
  }

  Future<void> showConfirmDialog() async {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title:  Text("تأكيد العملية"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("اللعبة: $selectedGame"),
            Text("معرف اللاعب: ${userIdCtrl.text}"),
            Text("المبلغ: ${amountCtrl.text}"),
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

              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(
                content: Text("تم تنفيذ عملية الشحن بنجاح"),
              ));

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
      appBar: AppBar(title: 
       Text("شحن الألعاب الإلكترونية")),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // اختيار اللعبة
              DropdownButtonFormField(
                value: selectedGame,
                items: games
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                decoration:  InputDecoration(
                  labelText: "اختر اللعبة *",
                  prefixIcon: Icon(Icons.games),
                ),
                onChanged: (v) {
                  selectedGame = v;
                  setState(() {});
                },
                validator: (v) => v == null ? "الرجاء اختيار اللعبة" : null,
              ),

               SizedBox(height: 20),

              // معرف اللاعب
              TextFormField(
                controller: userIdCtrl,
                decoration:  InputDecoration(
                  labelText: "معرف اللاعب *",
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    value!.isEmpty ? "أدخل معرف اللاعب" : null,
              ),

               SizedBox(height: 20),

              // المبلغ
              TextFormField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration:  InputDecoration(
                  labelText: "المبلغ *",
                  prefixIcon: Icon(Icons.monetization_on),
                ),
                validator: (value) {
                  if (value!.isEmpty) return "أدخل المبلغ";
                  if (int.tryParse(value) == null) return "المبلغ غير صحيح";
                  return null;
                },
              ),

               SizedBox(height: 30),

              // زر الشحن
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showConfirmDialog();
                    }
                  },
                  child:  Text("شحن"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}