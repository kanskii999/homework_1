import 'package:flutter/material.dart';
import 'package:homework_1/home_page.dart';
import 'package:homework_1/products_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    ProductsPage(),
    Center(child: Text("Профиль", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 246, 242),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 62, 39, 35),
        title: Text(
          "Aroma Coffee",
          style: TextStyle(
            fontSize: 26,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.notification_add_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: _pages[_currentIndex],
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 249, 246, 242),
        child: Column(
          children: [
            Container(
              height: 110,
              padding: const EdgeInsets.only(left: 16, bottom: 16),
              alignment: Alignment.bottomLeft,
              decoration: BoxDecoration(color: Color.fromARGB(255, 62, 39, 35)),
              child: SizedBox(
                width: double.infinity,
                child: Text(
                  "Aroma Coffee",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
            ListTile(
              title: Text('Главная', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 0;
                  Navigator.pop(context);
                });
              },
            ),
            const Divider(
              height: 10,
              thickness: 1,
              indent: 16,
              endIndent: 16,
              color: Color.fromARGB(255, 84, 81, 81),
            ),
            ListTile(
              title: Text('Меню', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 1;
                  Navigator.pop(context);
                });
              },
            ),
            const Divider(
              height: 10,
              thickness: 1,
              indent: 16,
              endIndent: 16,
              color: Color.fromARGB(255, 84, 81, 81),
            ),
            ListTile(
              title: Text('Акции и бонусы', style: TextStyle(fontSize: 18)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(
              height: 10,
              thickness: 1,
              indent: 16,
              endIndent: 16,
              color: Color.fromARGB(255, 84, 81, 81),
            ),
            ListTile(
              title: Text('Избранное', style: TextStyle(fontSize: 18)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(
              height: 10,
              thickness: 1,
              indent: 16,
              endIndent: 16,
              color: Color.fromARGB(255, 84, 81, 81),
            ),
            ListTile(
              title: Text('Профиль', style: TextStyle(fontSize: 18)),
              onTap: () {
                setState(() {
                  _currentIndex = 2;
                  Navigator.pop(context);
                });
              },
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 4),
              decoration: BoxDecoration(color: Color.fromARGB(255, 62, 39, 35)),
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.white),
                title: Text(
                  'Поддержка',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color.fromARGB(255, 62, 39, 35),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Главная"),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: "Меню"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Профиль"),
        ],
      ),
    );
  }
}
