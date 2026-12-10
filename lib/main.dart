import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      "title": "Американо",
      "price": 900,
      "buttonText": "Купить",
      "image": "assets/americano.webp",
      "description": "Классический чёрный кофе с мягкой горчинкой",
    },
    {
      "title": "Капучино",
      "price": 1100,
      "buttonText": "Купить",
      "image": "assets/capuccino.webp",
      "description": "Баланс эспрессо и пышной молочной пены",
    },
    {
      "title": "Раф",
      "price": 1100,
      "buttonText": "Купить",
      "image": "assets/raff.webp",
      "description": "Нежный сливочный кофе с ванилью",
    },
    {
      "title": "Эспрессо",
      "price": 800,
      "buttonText": "Купить",
      "image": "assets/esspresso.webp",
      "description": "Крепкий концентрированный шот",
    },
    {
      "title": "Зеленый чай",
      "price": 1000,
      "buttonText": "Купить",
      "image": "assets/green_tea.webp",
      "description": "Лёгкий листовой чай с цветочными нотами",
    },
    {
      "title": "Марокканский чай",
      "price": 1400,
      "buttonText": "Купить",
      "image": "assets/maroccan_tea.webp",
      "description": "Пряный чай с мятой, лаймом и корицей",
    },
    {
      "title": "Ташкентский чай",
      "price": 1200,
      "buttonText": "Купить",
      "image": "assets/tashkent_tea.webp",
      "description": "Сладкий цитрусовый микс с мятой",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 249, 246, 242),
        appBar: AppBar(
          title: const Text(
            "Меню напитков",
            style: TextStyle(color: Colors.white),
          ),
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: Color.fromARGB(255, 62, 39, 35),
          actions: const [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 16),
            Icon(Icons.tune, color: Colors.white),
            SizedBox(width: 16),
          ],
        ),
        body: ListView.separated(
          padding: EdgeInsets.only(bottom: 80),
          itemBuilder: (context, index) {
            final item = products[index];
            return ListTile(
              leading: Image.asset(item["image"]),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item["title"],
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(item["description"]),
                ],
              ),
              subtitle: Text(
                "${item["price"]} ₸",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              trailing: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 198, 124, 78),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return Divider();
          },
          itemCount: products.length,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print("floating action button pressed");
          },
          child: const Icon(Icons.shopping_cart, color: Colors.white),
          backgroundColor: const Color.fromARGB(255, 47, 45, 44),
        ),
      ),
    );
  }
}
