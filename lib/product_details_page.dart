import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  final String title, fullDescription, image, ingredients;
  final int price;
  final List<String> sizes;
  const ProductDetailsPage({
    super.key,
    required this.title,
    required this.image,
    required this.fullDescription,
    required this.price,
    required this.ingredients,
    required this.sizes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 246, 242),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 62, 39, 35),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          title,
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: const Color.fromARGB(255, 198, 124, 78),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(image, height: 280, fit: BoxFit.contain),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                title,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(fullDescription, style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              Text(
                "Состав: $ingredients",
                style: TextStyle(fontSize: 17, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 30),
              if (sizes.isNotEmpty) ...[
                Text("Размер", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    for (final size in sizes) ...[
                      ElevatedButton(onPressed: () {}, child: Text(size)),
                      const SizedBox(width: 12),
                    ],
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Row(
                children: [
                  Text(
                    "${(price)} ₸",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 198, 124, 78),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {},
                    child: Text(
                      "Добавить в корзину",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
