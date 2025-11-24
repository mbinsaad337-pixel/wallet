import 'package:flutter/material.dart';
import 'CancelTadhamonTransferPage.dart';

import 'ReceiveTadhamonTransferPage.dart';
import 'SendTadhamonTransferPage.dart';



class TadamunPayPage extends StatelessWidget {
  const TadamunPayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F8FA),
      appBar: AppBar(
        centerTitle: true,
        title: Text("تضامن باي", style: TextStyle(fontWeight: FontWeight.bold)),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
      ),

      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Column(
          children: [
            buildServiceCard(
              title: "إرسال حوالة تضامن باي",
              icon: Icons.send,
              color: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SendTadhamonTransferPage()),
                );
              },
            ),

            const SizedBox(height: 16),

            buildServiceCard(
              title: "استلام حوالة تضامن باي",
              icon: Icons.download_rounded,
              color: Colors.green,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  ReceiveTadhamonTransferPage()),
                );
              },
            ),

             SizedBox(height: 16),

            buildServiceCard(
              title: "إلغاء حوالة تضامن باي",
              icon: Icons.cancel_rounded,
              color: Colors.red,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) =>  CancelTadhamonTransferPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildServiceCard({
    required String title,
    required IconData icon,
    required Color color,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding:  EdgeInsets.symmetric(vertical: 18, horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 4,
              offset:  Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style:  TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),

            CircleAvatar(
              radius: 20,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 22),
            ),
          ],
        ),
      ),
    );
  }
}








