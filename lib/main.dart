import 'package:flutter/material.dart';
import 'Welcome.dart';

ValueNotifier<bool> isDarkMode = ValueNotifier(false);

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkMode, // المتغير الذي يتحكم بالوضع الليلي
      builder: (context, value, child) {
        return MaterialApp(
          theme: ThemeData(
            fontFamily: "fontarabic",
            brightness: Brightness.light,
          ),

          darkTheme: ThemeData(
            fontFamily: "fontarabic",
            brightness: Brightness.dark,
          ),

          themeMode: value ? ThemeMode.dark : ThemeMode.light,

          debugShowCheckedModeBanner: false,
          home: Welcompage(transations: []),
        );
      },
    );
  }
}

//--------------Welcom-----------------------------
