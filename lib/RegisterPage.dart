import 'package:flutter/material.dart';
import 'login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final fullName = TextEditingController();
  final phoneNumber = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  bool showPass = false;
  bool showConfirmPass = false;

  // دالة التحقق
  bool validate() {
    if (fullName.text.isEmpty ||
        phoneNumber.text.isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty) {
      showSnack("⚠️ يرجى تعبئة جميع الحقول", false);
      return false;
    }

    if (password.text != confirmPassword.text) {
      showSnack("⚠️ كلمتا المرور غير متطابقتان", false);
      return false;
    }

    if (phoneNumber.text.length != 9 || !phoneNumber.text.startsWith("7")) {
      showSnack("⚠️  أدخل رقم صحيح مكوّن من 9 أرقام ويبدا برقم7", false);
      return false;
    }

    showSnack("تم تسجيل الدخول بنجاح", true);
    return true;
  }

  void showSnack(String msg, bool issucce) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: TextStyle(fontSize: 16)),
        backgroundColor: issucce ? Colors.green : Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(20),
        actions: [Icon(Icons.menu)],
      ),

      body: Container(
        padding: EdgeInsets.all(10),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // العنوان والصور — نفس loginpage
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
                      "إنشاء حساب جديد",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // اسم المستخدم
                TextField(
                  controller: fullName,
                  decoration: InputDecoration(
                    hint: Text("الاسم الكامل"),
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // رقم الهاتف
                TextField(
                  controller: phoneNumber,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hint: Text("رقم الهاتف"),
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // كلمة المرور
                TextField(
                  controller: password,
                  obscureText: !showPass,
                  decoration: InputDecoration(
                    hint: Text("كلمة المرور"),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: GestureDetector(
                      onTap: () => setState(() {
                        showPass = !showPass;
                      }),
                      child: Icon(
                        showPass ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // تأكيد كلمة المرور
                TextField(
                  controller: confirmPassword,
                  obscureText: !showConfirmPass,
                  decoration: InputDecoration(
                    hint: Text("تأكيد كلمة المرور"),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: GestureDetector(
                      onTap: () => setState(() {
                        showConfirmPass = !showConfirmPass;
                      }),
                      child: Icon(
                        showConfirmPass
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                SizedBox(height: 25),

                // زر إنشاء الحساب
                GestureDetector(
                  onTap: () {
                    if (validate()) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => loginpage(transactions: [],)),
                      );
                      // يرجع للصفحة السابقة (تسجيل الدخول)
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
                        "إنشاء حساب",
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
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "تسجيل الدخول",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                    Text("هل لديك حساب بالفعل؟ "),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
