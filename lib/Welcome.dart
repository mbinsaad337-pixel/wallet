import 'package:flutter/material.dart';
import 'transaction_model.dart';
import 'login.dart';
import 'RegisterPage.dart';
class Welcompage extends StatefulWidget {
  final List<TransactionModel> transations;
  const Welcompage({super.key, required this.transations});

  @override
  State<Welcompage> createState() => _WelcompageState();
}

class _WelcompageState extends State<Welcompage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 11, 151),
      body: Center(
        child: Container(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'مرحبا بكم',
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
              SizedBox(height: 35),
              Image.asset('assets/icons/TIIB2024-11-07-873960.png', width: 200),
              SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => loginpage(transactions: []),
                      ),
                    );
                  });
                },

                child: Text(
                  "تسجيل الدخول",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                  });
                },

                child: Text(
                  " حساب جديد   ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
