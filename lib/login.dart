import 'package:flutter/material.dart';
import 'transaction_model.dart';
import 'homepage.dart';
import 'RegisterPage.dart';

class loginpage extends StatefulWidget {
  final List<TransactionModel> transactions;
  const loginpage({super.key, required this.transactions});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  bool Liked = false;
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(20),
      ),
      body: Container(
        padding: EdgeInsets.all(10),

        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                color: const Color.fromARGB(255, 1, 11, 151),

                child: Container(
                  height: 180,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/icons/TadhamonBank.png",
                        width: 120,
                        color: Colors.white,
                      ),
                      SizedBox(width: 50),
                      Image.asset(
                        "assets/icons/TIIB2024-11-07-873960.png",
                        width: 120,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "أهلا بك ",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 15),
              TextField(
                controller: phoneNumber,
                decoration: InputDecoration(
                  hint: Text("Phone Namber"),


                  prefixIcon: Icon(Icons.phone),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              SizedBox(height: 15),
              TextField(
                controller: password,
                decoration: InputDecoration(
                  hint: Text("Password"),

                  prefixIcon: Icon(Icons.lock),

                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        Liked = !Liked;
                      });
                    },
                    child: Icon(
                      Liked ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                obscureText: Liked ? false : true,
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {});
                    },
                    child: Text(
                      "نسيت كلمة المرور؟ ",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 1, 88, 159),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  String phone = phoneNumber.text.trim();
                  String pass = password.text.trim();

                  if (phone == "772987982" && pass == "12345") {
                    // تسجيل دخول ناجح
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => homepage(transactions: []),
                      ),
                    );
                  } else {
                    // رسالة خطأ
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "⚠️ الرقم أو كلمة المرور غير صحيحة",
                          style: TextStyle(fontSize: 16),
                        ),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                },

                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(255, 1, 11, 151),
                  ),
                  child: Center(
                    child: Text(
                      "دخول",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegisterPage(),
                          ),
                        );
                      });
                    },
                    child: Text(
                      "تسجيل حساب جديد",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  Text("ليس لديك حساب ؟"),
                  
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

