import 'package:flutter/material.dart';
import '../main.dart'; // تأكد أن هذا المسار يحتوي isDarkMode

class ThemePage extends StatefulWidget {
  const ThemePage({super.key});

  @override
  State<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends State<ThemePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("الوضع الليلي")),
      
      body: Padding(
        padding:  EdgeInsets.all(20),
        child: ValueListenableBuilder(
          valueListenable: isDarkMode,
          builder: (context, value, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(
                  "تفعيل الوضع الليلي",
                  style: TextStyle(fontSize: 18),
                ),

                Switch(
                  value: value,
                  onChanged: (newValue) {
                    isDarkMode.value = newValue;
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
