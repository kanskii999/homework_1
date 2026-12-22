import 'package:flutter/material.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 246, 242),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 62, 39, 35),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "История заказов",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.favorite_border_outlined, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Text("HelloWorld"),
          Text("HelloWorld"),
          Text("HelloWorld"),
          Text("HelloWorld"),
          Text("HelloWorld"),
          Text("HelloWorld"),
        ],
      ),
    );
  }
}
