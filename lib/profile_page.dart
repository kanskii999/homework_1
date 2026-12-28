import 'package:flutter/material.dart';
import 'package:homework_1/auth_screen.dart';

import 'order_history_page.dart';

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

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 80,
                  backgroundImage: const AssetImage("assets/profile-pic.jpg"),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    child: const Text(
                      "Вася Пупкин",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const Text(
              "Награды:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: GridView.count(
                crossAxisCount: 1,
                scrollDirection: Axis.horizontal,
                mainAxisSpacing: 12,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.amber,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.red,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.green,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.blue,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.yellow,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: const Color.fromARGB(255, 242, 234, 224),
              child: ListTile(
                leading: const Icon(
                  Icons.receipt_long,
                  color: Color.fromARGB(255, 198, 124, 78),
                ),
                title: const Text(
                  "История заказов",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Посмотреть прошлые покупки"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OrderHistoryPage(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Избранное:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Color.fromARGB(255, 62, 39, 35),
                  side: const BorderSide(
                    color: Color.fromARGB(255, 62, 39, 35),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const AuthScreen()),
                  );
                },
                icon: const Icon(Icons.logout),
                label: Text(
                  "Выйти из аккаунта",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
