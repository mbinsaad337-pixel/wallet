import 'package:flutter/material.dart';
import '../main.dart'; // حتى نصل للـ isDarkMode
import 'ChangePasswordPage.dart';

class GeneralSettingsPage extends StatefulWidget {
  const GeneralSettingsPage({super.key});

  @override
  State<GeneralSettingsPage> createState() => _GeneralSettingsPageState();
}

class _GeneralSettingsPageState extends State<GeneralSettingsPage> {
  bool isArabic = true; // اللغة الافتراضية

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("الإعدادات العامة"),
        centerTitle: true,
      ),

      body: ListView(
        padding:  EdgeInsets.all(16),
        children: [

          // تغيير كلمة المرور
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading:  Icon(Icons.lock),
              title:  Text("تغيير كلمة المرور"),
              trailing:  Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  ChangePasswordPage()),
                );
              },
            ),
          ),

           SizedBox(height: 16),

          // الوضع الليلي
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: SwitchListTile(
              title:  Text("الوضع الليلي"),
              secondary:  Icon(Icons.dark_mode),
              value: isDarkMode.value,
              onChanged: (value) {
                isDarkMode.value = value;
                setState(() {});
              },
            ),
          ),

           SizedBox(height: 16),

          // تغيير اللغة
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading:  Icon(Icons.language),
              title:  Text("اللغة"),
              subtitle: Text(isArabic ? "العربية" : "English"),
              trailing:  Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _showLanguageDialog(),
            ),
          ),
        ],
      ),
    );
  }

  // نافذة اختيار اللغة
  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:  Text("اختر اللغة"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile(
                title:  Text("العربية"),
                value: true,
                groupValue: isArabic,
                onChanged: (v) {
                  setState(() => isArabic = true);
                  Navigator.pop(context);
                },
              ),
              RadioListTile(
                title:  Text("English"),
                value: false,
                groupValue: isArabic,
                onChanged: (v) {
                  setState(() => isArabic = false);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
