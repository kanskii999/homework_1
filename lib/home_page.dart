import 'package:flutter/material.dart';

final List<Map<String, dynamic>> favorites = const [
  {
    "title": "Капучино",
    "price": 1100,
    "buttonText": "Купить",
    "image": "assets/capuccino.webp",
    "description": "Баланс эспрессо и пышной молочной пены",
  },
  {
    "title": "Айс-латте карамель",
    "price": 1300,
    "buttonText": "Купить",
    "image": "assets/iced-caramel.jpg",
    "description": "Холодный латте со льдом и солёной карамелью",
  },
  {
    "title": "Чизкейк",
    "price": 1400,
    "buttonText": "Купить",
    "image": "assets/cheesecake.jpg",
    "description": "Нежный сливочный чизкейк со свежей малиной и джемом",
  },
  {
    "title": "Раф",
    "price": 1100,
    "buttonText": "Купить",
    "image": "assets/raff.webp",
    "description": "Нежный сливочный кофе с ванилью",
  },
  {
    "title": "Айс-мокко",
    "price": 1500,
    "buttonText": "Купить",
    "image": "assets/iced-mocha.jpg",
    "description": "Шоколадный кофе со льдом и взбитыми сливками",
  },
  {
    "title": "Миндальный круассан",
    "price": 1000,
    "buttonText": "Купить",
    "image": "assets/croissant.jpg",
    "description": "Хрустящий слоёный круассан с миндальным кремом",
  },
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.9,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final item = favorites[index];
              return Card(
                color: const Color.fromARGB(255, 242, 234, 224),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Image.asset(
                      item["image"],
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Text(
                      item["title"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text("${item["price"]} ₸"),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
