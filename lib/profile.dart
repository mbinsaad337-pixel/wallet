import 'package:flutter/material.dart';
import 'package:flutter_application_3/login.dart';
import 'ThemePage.dart';
import 'ChangePasswordPage.dart';
import 'globals.dart';



class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title:  Text("الملف الشخصي"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [

            /// ------------------- صورة + اسم + رقم -------------------
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding:  EdgeInsets.all(16),
                child: Row(
                  children: [
                     CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage("assets/icons/mohammed.jpg"),
                    ),
                     SizedBox(width: 16),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        Text("أحمد محمد",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text("رقم الهاتف: 772987982"),
                      ],
                    )
                  ],
                ),
              ),
            ),

             SizedBox(height: 16),

            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Padding(
                padding:  EdgeInsets.all(20),
                child: Row(
                  children:  [
                    Icon(Icons.account_balance_wallet, size: 32),
                    SizedBox(width: 12),
                    Text("رصيد المحفظة:",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Spacer(),
                    Text("$currentBalance",
                        style: TextStyle(fontSize: 18, color: Colors.green)),
                  ],
                ),
              ),
            ),

             SizedBox(height: 25),

            Text("إعدادات الحساب",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            _buildTile(
              icon: Icons.edit,
              title: "تعديل البيانات",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  EditProfilePage()),
                );
              },
            ),

            _buildTile(
              icon: Icons.lock,
              title: "تغيير كلمة المرور",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  ChangePasswordPage()),
                );
              },
            ),

          

            _buildTile(
              icon: Icons.language,
              title: "اللغة",
              trailing:  Text("العربية"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LanguagePage()),
                );
              },
            ),

            _buildTile(
              icon: isDark ? Icons.dark_mode : Icons.light_mode,
              title: "الوضع الليلي",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  ThemePage()),
                );
              },
            ),

             SizedBox(height: 25),

            /// ------------------- تسجيل الخروج -------------------
            Card(
              color: Colors.red.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: ListTile(
                leading:  Icon(Icons.logout, color: Colors.red),
                title:  Text("تسجيل الخروج",
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                onTap: () {
                  _showLogoutDialog(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ------------------- Widgets Helper -------------------

  Widget _buildTile({
    required IconData icon,
    required String title,
    Widget? trailing,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: trailing ??  Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title:  Text("تأكيد تسجيل الخروج"),
        content: Text("هل تريد تسجيل الخروج من الحساب؟"),
        actions: [
          TextButton(
            child: Text("إلغاء"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child:  Text("خروج", style: TextStyle(color: Colors.red)),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>loginpage(transactions: [])));
            },
          ),
        ],
      ),
    );
  }
}

/// ------------------- تعديل الملفات -------------------

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تعديل البيانات")),
      body:  Center(child: Text("صفحة تعديل البيانات")),
    );
  }
}



/// ------------------- تعديل اللغة -------------------


class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("اختيار اللغة")),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                
              },
              child:  Text("العربية"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                
              },
              child:  Text("English"),
            ),
          ],
        ),
      ),
    );
  }
}