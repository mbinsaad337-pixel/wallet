import 'package:flutter/material.dart';
import 'package:flutter_application_3/homepage.dart';
import 'transaction_model.dart';

class TransactionsPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const TransactionsPage({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("المعاملات"),
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => homepage(transactions: transactions),
              ),

            );
          },
          child: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
      ),
      body: transactions.isEmpty
          ?  Center(
              child: Text(
                "لا توجد معاملات حالياً",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return Card(
                  margin:  EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text(
                      tx.title,
                      style:  TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(tx.details),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          tx.amount,
                          style:  TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        Text(tx.date, style:  TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
