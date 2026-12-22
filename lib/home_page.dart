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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  Image.asset('assets/preview.jpg'),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Начни\nсвой день\nс кофе!",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              198,
                              124,
                              78,
                            ),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Начать заказ",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 13),
              child: const Text(
                "Рекомендуем попробовать",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final favorite = favorites[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(
                      color: Color.fromARGB(255, 198, 124, 78),
                      width: 1.5,
                    ),
                  ),
                  color: const Color.fromARGB(255, 242, 234, 224),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      Image.asset(
                        favorite["image"],
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        favorite["title"],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      Text("${favorite["price"]} ₸"),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
