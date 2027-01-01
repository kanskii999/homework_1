import 'package:flutter/material.dart';
import 'package:homework_1/product_details_page.dart';

final List<Map<String, dynamic>> products = const [
  {
    "title": "Американо",
    "category": "Кофе",
    "price": 900,
    "buttonText": "Купить",
    "image": "assets/americano.webp",
    "description": "Классический чёрный кофе с мягкой горчинкой",
    "fullDescription": "Готовим на основе двойного шота свежеобжаренной 100% арабики с добавлением горячей фильтрованной воды. Чистый, насыщенный вкус с лёгкими нотами тёмного шоколада и орехов.",
    "ingredients": "Эспрессо (100% арабика), фильтрованная вода",
    "sizes": ["S", "M", "L"],
  },
  {
    "title": "Капучино",
    "category": "Кофе",
    "price": 1100,
    "buttonText": "Купить",
    "image": "assets/capuccino.webp",
    "description": "Баланс эспрессо и пышной молочной пены",
    "fullDescription": "Классический кофейный напиток с идеальным соотношением крепкого эспрессо, горячего молока и бархатистой глянцевой пенки. Обладает мягким сливочно-карамельным послевкусием.",
    "ingredients": "Эспрессо (100% арабика), пастеризованное молоко",
    "sizes": ["S", "M", "L"],
  },
  {
    "title": "Раф",
    "category": "Кофе",
    "price": 1100,
    "buttonText": "Купить",
    "image": "assets/raff.webp",
    "description": "Нежный сливочный кофе с ванилью",
    "fullDescription": "Воздушный кофейный десерт, взбитый паром из эспрессо, нежных сливок 10% и натурального ванильного сахара. Напоминает подтаявший сливочный пломбир с кофейными нотами.",
    "ingredients": "Эспрессо, сливки 10%, ванильный сахар",
    "sizes": ["S", "M", "L"],
  },
  {
    "title": "Эспрессо",
    "category": "Кофе",
    "price": 800,
    "buttonText": "Купить",
    "image": "assets/esspresso.webp",
    "description": "Крепкий концентрированный шот",
    "fullDescription": "Плотный, бодрящий шот из отборных зёрен спешелти-обжарки с золотистой пенкой крема. Яркий букет с оттенками какао, жареного фундука и лёгкой ягодной кислинкой.",
    "ingredients": "Свежемолотые зёрна 100% арабики, очищенная вода",
    "sizes": <String>[],
  },
  {
    "title": "Айс-латте карамель",
    "category": "Кофе",
    "price": 1300,
    "buttonText": "Купить",
    "image": "assets/iced-caramel.jpg",
    "description": "Холодный латте со льдом и солёной карамелью",
    "fullDescription": "Освежающий слоистый напиток на основе двойного эспрессо, холодного молока, кубиков льда и домашнего соуса из солёной карамели. Идеально бодрит в тёплую погоду.",
    "ingredients": "Эспрессо, холодное молоко, лёд, соус солёная карамель",
    "sizes": ["S", "M", "L"],
  },
  {
    "title": "Айс-мокко",
    "category": "Кофе",
    "price": 1500,
    "buttonText": "Купить",
    "image": "assets/iced-mocha.jpg",
    "description": "Шоколадный кофе со льдом и взбитыми сливками",
    "fullDescription": "Насыщенный дуэт крепкого эспрессо и натурального бельгийского какао со льдом и холодным молоком, украшенный шапкой взбитых сливок и шоколадной стружкой.",
    "ingredients": "Эспрессо, молоко, бельгийское какао, лёд, взбитые сливки, шоколадная крошка",
    "sizes": ["S", "M", "L"],
  },
  {
    "title": "Чизкейк",
    "category": "Десерты",
    "price": 1400,
    "buttonText": "Купить",
    "image": "assets/cheesecake.jpg",
    "description": "Нежный сливочный чизкейк со свежей малиной и джемом",
    "fullDescription": "Классический десерт Нью-Йорк из творожного сыра на рассыпчатой песочной основе. Подаётся с ягодным конфитюром и свежей отборной малиной.",
    "ingredients": "Творожный сыр, сливки 33%, песочное печенье, сливочное масло, яйцо, сахар, малина",
    "sizes": <String>[],
  },
  {
    "title": "Миндальный круассан",
    "category": "Десерты",
    "price": 1000,
    "buttonText": "Купить",
    "image": "assets/croissant.jpg",
    "description": "Хрустящий слоёный круассан с миндальным кремом",
    "fullDescription": "Свежая французская выпечка из слоёного теста на сливочном масле с нежной начинкой из миндального крема франжипан, посыпанная хрустящими миндальными лепестками и сахарной пудрой.",
    "ingredients": "Пшеничная мука, сливочное масло, миндальная мука, миндальные лепестки, сахар, яйцо",
    "sizes": <String>[],
  },
  {
    "title": "Зеленый чай",
    "category": "Чай",
    "price": 1000,
    "buttonText": "Купить",
    "image": "assets/green_tea.webp",
    "description": "Лёгкий листовой чай с цветочными нотами",
    "fullDescription": "Отборный крупнолистовой зелёный чай с нежным ароматом жасмина и весенних цветов. Мягко тонизирует и оставляет чистое, освежающее послевкусие.",
    "ingredients": "Крупнолистовой зелёный чай, лепестки жасмина, вода",
    "sizes": <String>[],
  },
  {
    "title": "Марокканский чай",
    "category": "Чай",
    "price": 1400,
    "buttonText": "Купить",
    "image": "assets/maroccan_tea.webp",
    "description": "Пряный чай с мятой, лаймом и корицей",
    "fullDescription": "Согревающий восточный напиток на основе зелёного чая со свежими листьями мяты, дольками сочного лайма, палочкой корицы, бадьяном и капелькой цветочного мёда.",
    "ingredients": "Зелёный чай, свежая мята, лайм, корица, бадьян, мёд",
    "sizes": <String>[],
  },
  {
    "title": "Ташкентский чай",
    "category": "Чай",
    "price": 1200,
    "buttonText": "Купить",
    "image": "assets/tashkent_tea.webp",
    "description": "Сладкий цитрусовый микс с мятой",
    "fullDescription": "Ароматный купаж чёрного и зелёного чая, заваренный со свежей мятой, апельсином, лимоном и натуральным тростниковым сахаром. Насыщенный, сладковатый и согревающий.",
    "ingredients": "Чёрный и зелёный чай, апельсин, лимон, свежая мята, тростниковый сахар",
    "sizes": <String>[],
  },
];
const categories = ["Все", "Кофе", "Чай", "Десерты"];

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  String? category = "Все";
  @override
  Widget build(BuildContext context) {
    final categoryProducts = products
        .where((item) => category == "Все" || item["category"] == category)
        .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 12,
              ),
              labelText: "Найти напиток или десерт",
              prefixIcon: Icon(
                Icons.search,
                size: 20,
                color: Color.fromARGB(255, 198, 124, 78),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color.fromARGB(255, 62, 39, 35),
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(
                  color: Color.fromARGB(255, 62, 39, 35),
                  width: 2.0,
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: DropdownButton<String>(
              value: category,
              isDense: true,
              iconSize: 20,
              underline: const SizedBox(),
              hint: Text("Категория", style: TextStyle(fontSize: 14)),
              style: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(255, 62, 39, 35),
                fontWeight: FontWeight.w500,
              ),
              items: categories.map((g) {
                return DropdownMenuItem<String>(value: g, child: Text(g));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  category = value;
                });
              },
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: const Color.fromARGB(255, 249, 246, 242),
            child: Stack(
              children: [
                ListView.separated(
                  padding: EdgeInsets.only(bottom: 80),
                  itemBuilder: (context, index) {
                    final item = categoryProducts[index];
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
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailsPage(
                              title: item["title"],
                              image: item["image"],
                              fullDescription: item["fullDescription"],
                              price: item["price"],
                              ingredients: item["ingredients"],
                              sizes: item["sizes"],
                            ),
                          ),
                        );
                      },
                      subtitle: Text(
                        "${item["price"]} ₸",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 198, 124, 78),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: IconButton(
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          icon: Icon(Icons.add),
                          iconSize: 20,
                          color: Colors.white,
                        ),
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
                  itemCount: categoryProducts.length,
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
          ),
        ),
      ],
    );
  }
}
