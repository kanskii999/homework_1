import 'package:flutter/material.dart';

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
    "title": "Айс-латте карамель",
    "price": 1300,
    "buttonText": "Купить",
    "image": "assets/iced-caramel.jpg",
    "description": "Холодный латте со льдом и солёной карамелью",
  },
  {
    "title": "Айс-мокко",
    "price": 1500,
    "buttonText": "Купить",
    "image": "assets/iced-mocha.jpg",
    "description": "Шоколадный кофе со льдом и взбитыми сливками",
  },
  {
    "title": "Чизкейк",
    "price": 1400,
    "buttonText": "Купить",
    "image": "assets/cheesecake.jpg",
    "description": "Нежный сливочный чизкейк со свежей малиной и джемом",
  },
  {
    "title": "Миндальный круассан",
    "price": 1000,
    "buttonText": "Купить",
    "image": "assets/croissant.jpg",
    "description": "Хрустящий слоёный круассан с миндальным кремом",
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

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 249, 246, 242),
      child: Stack(
        children: [
          ListView.separated(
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
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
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
              return Divider(
                height: 10,
                thickness: 1,
                indent: 16,
                endIndent: 16,
                color: Color.fromARGB(255, 198, 124, 78),
              );
            },
            itemCount: products.length,
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: () {
                print("floating action button pressed");
              },
              child: const Icon(Icons.shopping_cart, color: Colors.white),
              backgroundColor: const Color.fromARGB(255, 198, 124, 78),
            ),
          ),
        ],
      ),
    );
  }
}
