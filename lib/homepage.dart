import 'package:flutter/material.dart';
import 'GeneralSettingsPage.dart';
import 'TransactionPage.dart';
import 'profile.dart';
import 'BillsPage.dart';
import 'ChargeBalancePage.dart';
import 'TransferPage.dart';
import 'VisaCardPage.dart';
import 'ShoppingPaymentPage.dart';
import 'TazamonPage.dart';
import 'GamesRechargePage.dart';
import 'animated_route.dart';
import 'transaction_model.dart';
import 'globals.dart';

class homepage extends StatefulWidget {
  final List<TransactionModel> transactions;
  const homepage({super.key, required this.transactions});

  @override
  State<homepage> createState() => _homepageState();
}

class _homepageState extends State<homepage> {
  bool liked = false;
  int _currentIndex = 0;

  List<TransactionModel> transactions = [];
  // <-- تمت الإضافة

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 2, 11, 143),
          toolbarHeight: 60,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back, color: Colors.white),
          ),
          title: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'مساء الخير',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'محمد',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                },
                child: CircleAvatar(
                  radius: 26,
                  backgroundColor: const Color.fromARGB(255, 222, 82, 1),
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ),
            ],
          ),
        ),

        // -------------------- body ---------------------
        body: _currentIndex == 0
            ? homeContent()
            : _currentIndex == 1
            ? TransactionsPage(transactions: transactions)
            : GeneralSettingsPage(),

        // -------------------- Bottom Bar ---------------------
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz),
              label: "المعاملات",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "الإعدادات",
            ),
            
          ],
        ),
      ),
    );
  }

  // ---------- محتوى الصفحة الرئيسية وضعته داخل Widget لفصل الكود ----------
  Widget homeContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // ----------- بطاقة الرصيد ----------
          Container(
            height: 220,
            padding: EdgeInsets.all(15),
            child: Card(
              color: const Color.fromARGB(255, 1, 11, 151),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "assets/icons/TIIB2024-11-07-873960.png",
                    width: 120,
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            liked = !liked;
                          });
                        },
                        child: Icon(
                          liked ? Icons.visibility : Icons.visibility_off,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "الرصيد الحالي",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    liked ? "$currentBalance" : "******",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ----------- الشريط العائم --------------
          // ---------------------------------------
          Container(
            margin: EdgeInsets.only(top: 0),
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TransferPage(transactions: transactions),
                                ),
                              );
                            });
                          },
                          child: menuItemR(Icons.download, "استلام أموال"),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TransferPage(transactions: transactions),
                                ),
                              );
                            });
                          },
                          child: menuItemR(Icons.upload, "إرسال أموال"),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PurchasePaymentPage(),
                                ),
                              );
                            });
                          },
                          child: menuItem(Icons.shopping_cart, "سداد\nمشتريات"),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TransferPage(transactions: transactions),
                                ),
                              );
                            });
                          },
                          child: menuItem(Icons.sync_alt, "التحويل من\nالحساب"),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => GamesRechargePage(),
                                ),
                              );
                            });
                          },
                          child: menuItem(
                            Icons.videogame_asset,
                            "العاب و\nتطبيقات",
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (Context) => BillsPage(),
                                ),
                              );
                            });
                          },
                          child: menuItem(Icons.receipt, "سداد\nفواتير"),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChargeBalancePage(),
                                ),
                              );
                            });
                          },
                          child: menuItem(Icons.phone_android, "شحن\nرصيد"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // ----------- شبكة الخدمات السفلية ----------
          Container(
            padding: EdgeInsets.all(2),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                buildServiceCard(
                  context,
                  Icons.receipt_long,
                  "سداد الفواتير",
                  BillsPage(),
                ),
                buildServiceCard(
                  context,
                  Icons.phone_android,
                  "شحن رصيد",
                  ChargeBalancePage(),
                ),
                buildServiceCard(
                  context,
                  Icons.swap_horiz,
                  "التحويلات المالية",
                  TransferPage(transactions: transactions),
                ),
                buildServiceCard(
                  context,
                  Icons.credit_card,
                  "بطاقة الفيزا",
                  VisaCardPage(),
                ),
                buildServiceCard(
                  context,
                  Icons.shopping_cart,
                  "سداد مشتريات",
                  PurchasePaymentPage(),
                ),
                buildServiceCard(
                  context,
                  Icons.account_balance_wallet,
                  "تظامن باي",
                  TadamunPayPage(),
                ),
                buildServiceCard(
                  context,
                  Icons.videogame_asset,
                  "العاب و تطبيقات",
                  GamesRechargePage(),
                ),
                
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ----------- خدمة بناء كارد واحد فقط لتقليل التكرار ------------
  Widget buildServiceCard(
    BuildContext context,
    IconData icon,
    String text,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, AnimatedRoute(page: page));
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          height: 100,
          width: 100,
          padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.blue),
              SizedBox(height: 8),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget menuItem(
  IconData icon, 
  String title) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(
        radius: 25,
        backgroundColor: Colors.blue.withOpacity(0.1),
        child: Icon(icon, color: Colors.blue, size: 28),
      ),
      SizedBox(height: 5),
      Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    ],
  );
}

Widget menuItemR(IconData icon, String title) {
  return Column(
    mainAxisSize: MainAxisSize.min,

    children: [
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 0, 66, 119),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Icon(
              icon,
              color: const Color.fromARGB(255, 255, 255, 255),
              size: 20,
            ),
          ],
        ),
      ),
    ],
  );
}
