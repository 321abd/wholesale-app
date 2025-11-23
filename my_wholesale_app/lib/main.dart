// ...existing code...
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

extension IterableGroupBy<T> on Iterable<T> {
  Map<K, List<T>> groupBy<K>(K Function(T) keyFunction) {
    var map = <K, List<T>>{};
    for (var element in this) {
      var key = keyFunction(element);
      map.putIfAbsent(key, () => []).add(element);
    }
    return map;
  }
}

class Size {
  final String name;
  final bool available;

  Size({required this.name, this.available = true});
}

class Product {
  final int id;
  final String name;
  final double price;
  final String? imagePath;
  final List<Size> sizes;
  final int? modelNumber;

  Product({
    required this.imagePath,
    required this.id,
    required this.name,
    required this.price,
    required this.sizes,
    required this.modelNumber,
  });
}

final List<Size> defaultSizes = [
  Size(name: '2-3y'),
  Size(name: '4-5y'),
  Size(name: '6-7y'),
  Size(name: '8-9y'),
  Size(name: '10-11y'),
  Size(name: '12-13y'),
];

final List<Product> mockProducts = [
  // various costumes (imagePath uses modelNumber and .jpg extension)
  Product(
    id: 1,
    name: 'Sniper Costume for Kids',
    price: 129.00,
    imagePath: 'assets/images/497.jpg',
    sizes: defaultSizes,
    modelNumber: 497,
  ),
  Product(
    id: 2,
    name: 'Jungle Hero Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/521.jpg',
    sizes: defaultSizes,
    modelNumber: 521,
  ),
  Product(
    id: 3,
    name: 'Karate Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/6.jpg',
    sizes: defaultSizes,
    modelNumber: 6,
  ),
  Product(
    id: 4,
    name: 'Pirates Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/111.jpg',
    sizes: defaultSizes,
    modelNumber: 111,
  ),
  Product(
    id: 5,
    name: 'Clown Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/513.jpg',
    sizes: defaultSizes,
    modelNumber: 513,
  ),
  Product(
    id: 6,
    name: 'Clown Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/399.jpg',
    sizes: defaultSizes,
    modelNumber: 399,
  ),
  Product(
    id: 7,
    name: 'Cow Boy Costume for Kids',
    price: 109.00,
    imagePath: 'assets/images/434.jpg',
    sizes: defaultSizes,
    modelNumber: 434,
  ),
  Product(
    id: 8,
    name: 'Cow Girl Costume for Kids',
    price: 109.00,
    imagePath: 'assets/images/435.jpg',
    sizes: defaultSizes,
    modelNumber: 435,
  ),
  Product(
    id: 9,
    name: 'Mermaid Costume for Kids pink',
    price: 89.00,
    imagePath: 'assets/images/427P.jpg',
    sizes: defaultSizes,
    modelNumber: 427,
  ),
  Product(
    id: 10,
    name: 'Mermaid Costume for Kids blue',
    price: 89.00,
    imagePath: 'assets/images/427B.jpg',
    sizes: defaultSizes,
    modelNumber: 427,
  ),
  Product(
    id: 11,
    name: 'Pirates Costume for Girls',
    price: 99.00,
    imagePath: 'assets/images/280.jpg',
    sizes: defaultSizes,
    modelNumber: 280,
  ),
  Product(
    id: 12,
    name: 'Pirate Costume for Kids',
    price: 109.00,
    imagePath: 'assets/images/567.jpg',
    sizes: defaultSizes,
    modelNumber: 567,
  ),
  // Fruit Costumes
  Product(
    id: 13,
    name: 'Strawberry Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/308.jpg',
    sizes: defaultSizes,
    modelNumber: 308,
  ),
  Product(
    id: 14,
    name: 'Banana Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/320.png',
    sizes: defaultSizes,
    modelNumber: 320,
  ),
  Product(
    id: 15,
    name: 'Apple Costume for Kids red',
    price: 69.00,
    imagePath: 'assets/images/324R.png',
    sizes: defaultSizes,
    modelNumber: 324,
  ),
  Product(
    id: 16,
    name: 'Apple Costume for Kids green',
    price: 69.00,
    imagePath: 'assets/images/324G.jpg',
    sizes: defaultSizes,
    modelNumber: 324,
  ),
  Product(
    id: 17,
    name: 'Lemon Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/321.jpg',
    sizes: defaultSizes,
    modelNumber: 321,
  ),
  Product(
    id: 18,
    name: 'Orange Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/323.jpg',
    sizes: defaultSizes,
    modelNumber: 323,
  ),
  Product(
    id: 19,
    name: 'Watermelon Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/217.jpg',
    sizes: defaultSizes,
    modelNumber: 217,
  ),
  // Historical Costumes
  Product(
    id: 20,
    name: 'Chinese Hanfu Costume for Girls',
    price: 109.00,
    imagePath: 'assets/images/545.jpg',
    sizes: defaultSizes,
    modelNumber: 545,
  ),
  Product(
    id: 21,
    name: 'Cleopatra Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/494.jpg',
    sizes: defaultSizes,
    modelNumber: 494,
  ),
  Product(
    id: 22,
    name: 'Japanese Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/565.jpg',
    sizes: defaultSizes,
    modelNumber: 565,
  ),
  Product(
    id: 23,
    name: 'Chinese Dragon Warrior Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/544.jpg',
    sizes: defaultSizes,
    modelNumber: 544,
  ),
  Product(
    id: 24,
    name: 'Historical (Filipina) Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/504.jpg',
    sizes: defaultSizes,
    modelNumber: 504,
  ),
  Product(
    id: 25,
    name: 'Andalusia Costume for Girls',
    price: 98.00,
    imagePath: 'assets/images/167.jpg',
    sizes: defaultSizes,
    modelNumber: 167,
  ),
  Product(
    id: 26,
    name: 'Chinese Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/568.jpg',
    sizes: defaultSizes,
    modelNumber: 568,
  ),
  Product(
    id: 27,
    name: 'Chinese Costume for Girls',
    price: 69.00,
    imagePath: 'assets/images/569.jpg',
    sizes: defaultSizes,
    modelNumber: 569,
  ),
  Product(
    id: 28,
    name: 'Costumax Historical (Japanese) Costume for Girls',
    price: 109.00,
    imagePath: 'assets/images/285.jpg',
    sizes: defaultSizes,
    modelNumber: 285,
  ),
  Product(
    id: 29,
    name: 'Historical (Filipino) Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/503.jpg',
    sizes: defaultSizes,
    modelNumber: 503,
  ),
  Product(
    id: 30,
    name: 'Historical (Korean) Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/506.jpg',
    sizes: defaultSizes,
    modelNumber: 506,
  ),
  Product(
    id: 31,
    name: 'Historical (Korean) Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/505.jpg',
    sizes: defaultSizes,
    modelNumber: 505,
  ),
  Product(
    id: 32,
    name: 'Historical (Sultan) Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/540.jpg',
    sizes: defaultSizes,
    modelNumber: 540,
  ),
  Product(
    id: 33,
    name: 'King Costume for Kids',
    price: 109.00,
    imagePath: 'assets/images/473.jpg',
    sizes: defaultSizes,
    modelNumber: 473,
  ),
  Product(
    id: 34,
    name: 'Levant (Qmbaz) Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/179.jpg',
    sizes: defaultSizes,
    modelNumber: 179,
  ),
  Product(
    id: 35,
    name: 'Levant Zaeem Costume for Boys',
    price: 89.00,
    imagePath: 'assets/images/144.jpg',
    sizes: defaultSizes,
    modelNumber: 144,
  ),
  Product(
    id: 36,
    name: 'Levent Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/573.jpg',
    sizes: defaultSizes,
    modelNumber: 573,
  ),
  Product(
    id: 37,
    name: 'Mexican Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/770.jpg',
    sizes: defaultSizes,
    modelNumber: 770,
  ),
  Product(
    id: 38,
    name: 'Pharaoh Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/546.jpg',
    sizes: defaultSizes,
    modelNumber: 546,
  ),
  Product(
    id: 39,
    name: 'Prince Costume for Boys',
    price: 98.00,
    imagePath: 'assets/images/181.jpg',
    sizes: defaultSizes,
    modelNumber: 181,
  ),
  Product(
    id: 40,
    name: 'Red Riding Hood',
    price: 109.00,
    imagePath: 'assets/images/289.jpg',
    sizes: defaultSizes,
    modelNumber: 289,
  ),
  Product(
    id: 41,
    name: 'Roman Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/121.jpg',
    sizes: defaultSizes,
    modelNumber: 121,
  ),
  Product(
    id: 42,
    name: 'Roman Costume for Girls',
    price: 79.00,
    imagePath: 'assets/images/395.jpg',
    sizes: defaultSizes,
    modelNumber: 395,
  ),
  Product(
    id: 43,
    name: 'Spanish Costume for Kids',
    price: 99.00,
    imagePath: 'assets/images/483.jpg',
    sizes: defaultSizes,
    modelNumber: 483,
  ),
  Product(
    id: 44,
    name: 'Sultan Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/384.jpg',
    sizes: defaultSizes,
    modelNumber: 384,
  ),
  Product(
    id: 45,
    name: 'Turkish Costume for Boys',
    price: 69.00,
    imagePath: 'assets/images/396.jpg',
    sizes: defaultSizes,
    modelNumber: 396,
  ),
  Product(
    id: 46,
    name: 'Turkish Costume for Girls',
    price: 69.00,
    imagePath: 'assets/images/410.jpg',
    sizes: defaultSizes,
    modelNumber: 410,
  ),
  Product(
    id: 47,
    name: 'Pilot Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/490.jpg',
    sizes: defaultSizes,
    modelNumber: 490,
  ),
  Product(
    id: 48,
    name: 'Astronaut Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/493.jpg',
    sizes: defaultSizes,
    modelNumber: 493,
  ),
  Product(
    id: 49,
    name: 'Officer Costume for Kids (Green)',
    price: 79.00,
    imagePath: 'assets/images/491G.png',
    sizes: defaultSizes,
    modelNumber: 491,
  ),
  Product(
    id: 50,
    name: 'Officer Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/491B.jpg',
    sizes: defaultSizes,
    modelNumber: 491,
  ),
  Product(
    id: 51,
    name: 'Surgeon Costume for Girls',
    price: 69.00,
    imagePath: 'assets/images/555.jpg',
    sizes: defaultSizes,
    modelNumber: 555,
  ),
  Product(
    id: 52,
    name: 'Air Hostess Costume for Girls',
    price: 99.00,
    imagePath: 'assets/images/458.jpg',
    sizes: defaultSizes,
    modelNumber: 458,
  ),
  Product(
    id: 53,
    name: 'UAE Astronaut Costume for Boys',
    price: 69.00,
    imagePath: 'assets/images/514.jpg',
    sizes: defaultSizes,
    modelNumber: 514,
  ),
  Product(
    id: 54,
    name: 'Captain Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/489.png',
    sizes: defaultSizes,
    modelNumber: 489,
  ),
  Product(
    id: 55,
    name: 'Captain Skirt Costume for Girls',
    price: 79.00,
    imagePath: 'assets/images/456.jpg',
    sizes: defaultSizes,
    modelNumber: 456,
  ),
  Product(
    id: 56,
    name: 'Ceremony Costume for Kids',
    price: 129.00,
    imagePath: 'assets/images/475.jpg',
    sizes: defaultSizes,
    modelNumber: 475,
  ),
  Product(
    id: 57,
    name: 'Chef Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/564.jpg',
    sizes: defaultSizes,
    modelNumber: 564,
  ),
  Product(
    id: 58,
    name: 'Costumax Farmer Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/287.jpg',
    sizes: defaultSizes,
    modelNumber: 287,
  ),
  Product(
    id: 59,
    name: 'Nurse Costume for Girls',
    price: 59.00,
    imagePath: 'assets/images/466.jpg',
    sizes: defaultSizes,
    modelNumber: 466,
  ),
  Product(
    id: 60,
    name: 'Doctor Costume for Kids',
    price: 59.00,
    imagePath: 'assets/images/467.jpg',
    sizes: defaultSizes,
    modelNumber: 467,
  ),
  Product(
    id: 61,
    name: 'Engineer Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/143.jpg',
    sizes: defaultSizes,
    modelNumber: 143,
  ),
  Product(
    id: 62,
    name: 'Petroleum Engineer Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/570.jpg',
    sizes: defaultSizes,
    modelNumber: 570,
  ),
  Product(
    id: 63,
    name: 'Fireman Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/559.jpg',
    sizes: defaultSizes,
    modelNumber: 559,
  ),
  Product(
    id: 64,
    name: 'Graduation Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/549.jpg',
    sizes: defaultSizes,
    modelNumber: 549,
  ),
  Product(
    id: 65,
    name: 'Judge Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/509.jpg',
    sizes: defaultSizes,
    modelNumber: 509,
  ),
  Product(
    id: 66,
    name: 'Kitchen Apron Costume for Girls',
    price: 59.00,
    imagePath: 'assets/images/428.jpg',
    sizes: defaultSizes,
    modelNumber: 428,
  ),
  Product(
    id: 67,
    name: 'Lab Coat Costume for Kids',
    price: 39.00,
    imagePath: 'assets/images/474.jpg',
    sizes: defaultSizes,
    modelNumber: 474,
  ),
  Product(
    id: 68,
    name: 'Abu Dhabi Policewomen Costume for Girls',
    price: 89.00,
    imagePath: 'assets/images/536.jpg',
    sizes: defaultSizes,
    modelNumber: 536,
  ),
  Product(
    id: 69,
    name: 'Abu Dhabi Policeman Costume for Kids',
    price: 89.00,
    imagePath: 'assets/images/520.jpg',
    sizes: defaultSizes,
    modelNumber: 520,
  ),
  Product(
    id: 70,
    name: 'Military Costume for Kids',
    price: 103.00,
    imagePath: 'assets/images/443.jpg',
    sizes: defaultSizes,
    modelNumber: 443,
  ),
  Product(
    id: 71,
    name: 'Military Costume for Kids (alt)',
    price: 103.00,
    imagePath: 'assets/images/519.jpg',
    sizes: defaultSizes,
    modelNumber: 519,
  ),
  Product(
    id: 72,
    name: 'Military Skirt Costume for Girls',
    price: 69.00,
    imagePath: 'assets/images/461.jpg',
    sizes: defaultSizes,
    modelNumber: 461,
  ),
  Product(
    id: 73,
    name: 'Police Women Costume for Kids',
    price: 99.00,
    imagePath: 'assets/images/330.jpg',
    sizes: defaultSizes,
    modelNumber: 330,
  ),
  Product(
    id: 74,
    name: 'Officer Costume for girls',
    price: 79.00,
    imagePath: 'assets/images/339.png',
    sizes: defaultSizes,
    modelNumber: 339,
  ),
  Product(
    id: 75,
    name: 'Pilot Boy Costume for Boys',
    price: 79.00,
    imagePath: 'assets/images/572.jpg',
    sizes: defaultSizes,
    modelNumber: 572,
  ),
  Product(
    id: 76,
    name: 'Pilot Skirt for Girls',
    price: 79.00,
    imagePath: 'assets/images/452.jpg',
    sizes: defaultSizes,
    modelNumber: 452,
  ),
  Product(
    id: 77,
    name: 'Police Costume for Boys',
    price: 99.00,
    imagePath: 'assets/images/178.jpg',
    sizes: defaultSizes,
    modelNumber: 178,
  ),
  // Animal Costumes
  Product(
    id: 78,
    name: 'Tiger Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/135.jpg',
    sizes: defaultSizes,
    modelNumber: 135,
  ),
  Product(
    id: 79,
    name: 'Bear Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/33.jpg',
    sizes: defaultSizes,
    modelNumber: 33,
  ),
  Product(
    id: 80,
    name: 'Bee Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/65.jpg',
    sizes: defaultSizes,
    modelNumber: 65,
  ),
  Product(
    id: 81,
    name: 'Bee Frock Costume for Girls',
    price: 79.00,
    imagePath: 'assets/images/300.jpg',
    sizes: defaultSizes,
    modelNumber: 300,
  ),
  Product(
    id: 82,
    name: 'Beetle Frock Costume for Girls',
    price: 79.00,
    imagePath: 'assets/images/301.jpg',
    sizes: defaultSizes,
    modelNumber: 301,
  ),
  Product(
    id: 83,
    name: 'Cat Costume for Kids pink',
    price: 69.00,
    imagePath: 'assets/images/31P.jpg',
    sizes: defaultSizes,
    modelNumber: 31,
  ),
  Product(
    id: 84,
    name: 'Cat Costume for Kids white',
    price: 69.00,
    imagePath: 'assets/images/31W.jpg',
    sizes: defaultSizes,
    modelNumber: 31,
  ),
  Product(
    id: 85,
    name: 'Cat Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/769.jpg',
    sizes: defaultSizes,
    modelNumber: 769,
  ),
  Product(
    id: 86,
    name: 'Loin Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/25.jpg',
    sizes: defaultSizes,
    modelNumber: 25,
  ),
  Product(
    id: 87,
    name: 'Chicken Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/137.jpg',
    sizes: defaultSizes,
    modelNumber: 137,
  ),
  Product(
    id: 88,
    name: 'Fox Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/447.jpg',
    sizes: defaultSizes,
    modelNumber: 447,
  ),
  Product(
    id: 89,
    name: 'Dinosaur Costume for Kids',
    price: 79.00,
    imagePath: 'assets/images/541.jpg',
    sizes: defaultSizes,
    modelNumber: 541,
  ),
  Product(
    id: 90,
    name: 'Elephant Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/23.jpg',
    sizes: defaultSizes,
    modelNumber: 23,
  ),
  Product(
    id: 91,
    name: 'Monkey Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/138.jpg',
    sizes: defaultSizes,
    modelNumber: 138,
  ),
  Product(
    id: 92,
    name: 'Panda Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/34.jpg',
    sizes: defaultSizes,
    modelNumber: 34,
  ),
  Product(
    id: 93,
    name: 'Penguin Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/75.jpg',
    sizes: defaultSizes,
    modelNumber: 75,
  ),
  Product(
    id: 94,
    name: 'Rabbit Costume for Kids white',
    price: 69.00,
    imagePath: 'assets/images/24W.jpg',
    sizes: defaultSizes,
    modelNumber: 24,
  ),
  Product(
    id: 95,
    name: 'Rabbit Costume for Kids silver',
    price: 69.00,
    imagePath: 'assets/images/24S.jpg',
    sizes: defaultSizes,
    modelNumber: 24,
  ),
  Product(
    id: 96,
    name: 'Rabbit Costume for Kids pink',
    price: 69.00,
    imagePath: 'assets/images/24P.jpg',
    sizes: defaultSizes,
    modelNumber: 24,
  ),
  Product(
    id: 97,
    name: 'Sheep Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/32.jpg',
    sizes: defaultSizes,
    modelNumber: 32,
  ),
  Product(
    id: 98,
    name: 'Wolf Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/87.jpg',
    sizes: defaultSizes,
    modelNumber: 87,
  ),
  Product(
    id: 99,
    name: 'Giraffe Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/197.jpg',
    sizes: defaultSizes,
    modelNumber: 197,
  ),
  Product(
    id: 100,
    name: 'Horse Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/266.jpg',
    sizes: defaultSizes,
    modelNumber: 266,
  ),
  Product(
    id: 101,
    name: 'Zebra Costume for Kids',
    price: 69.00,
    imagePath: 'assets/images/194.jpg',
    sizes: defaultSizes,
    modelNumber: 194,
  ),
  Product(
    id: 102,
    name: 'Butterfly Costume for Girls',
    price: 79.00,
    imagePath: 'assets/images/168.jpg',
    sizes: defaultSizes,
    modelNumber: 168,
  ),
  Product(
    id: 103,
    name: 'Parrot Costume for Kids',
    price: 103.00,
    imagePath: 'assets/images/485.jpg',
    sizes: defaultSizes,
    modelNumber: 485,
  ),
];

void main() {
  runApp(const WholesaleApp());
}

class WholesaleApp extends StatelessWidget {
  const WholesaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Costumax Wholesale Order App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF37474F),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF4CAF50),
          foregroundColor: Colors.white,
        ),
        cardTheme: CardTheme(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 6,
        ),
        useMaterial3: true,
      ),
      home: const ProductListPage(),
    );
  }
}


class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class CartItem {
  final Product product;
  final String size;
  final int quantity;

  CartItem({required this.product, required this.size, required this.quantity});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartItem &&
          runtimeType == other.runtimeType &&
          product.id == other.product.id &&
          size == other.size;

  @override
  int get hashCode => Object.hash(product.id, size);
}

class _ProductListPageState extends State<ProductListPage> {
  final Set<CartItem> _cart = {};
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Product> get _filteredProducts {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return mockProducts;
    return mockProducts.where((p) {
      final name = p.name.toLowerCase();
      final model = (p.modelNumber?.toString() ?? '').toLowerCase();
      return name.contains(q) || model.contains(q);
    }).toList();
  }

  void _updateQuantity(Product product, String size, int newQuantity) {
    setState(() {
      _cart.removeWhere((item) => item.product.id == product.id && item.size == size);

      if (newQuantity > 0) {
        _cart.add(CartItem(product: product, size: size, quantity: newQuantity));
      }
    });
  }

  int getQuantity(Product product, String size) {
    return _cart
        .firstWhere(
          (item) => item.product.id == product.id && item.size == size,
          orElse: () => CartItem(product: product, size: size, quantity: 0),
        )
        .quantity;
  }

  double get _totalPrice {
    return _cart.fold(0.0, (sum, item) {
      return sum + (item.product.price * item.quantity);
    });
  }

  String _buildOrderSummary() {
    if (_cart.isEmpty) {
      return "Hello! I would like to place an order, but my cart is currently empty. I'm ready to order whenever you confirm my customer details.";
    }

    // Group by modelNumber (most important) and then product
    final grouped = _cart.groupBy((item) => item.product.modelNumber ?? item.product.id);

    final itemLines = grouped.entries.map((entry) {
      final modelKey = entry.key;
      final items = entry.value;
      final product = items.first.product;

      final sizesBreakdown = items
          .map((item) => "   • Size ${item.size}: ${item.quantity} boxes")
          .join('\n');

      final totalBoxes = items.fold<int>(0, (s, it) => s + it.quantity);

      return "Model: ${modelKey}\nProduct: ${product.name}\n$sizesBreakdown\n   Total boxes: ${totalBoxes}";
    }).join('\n\n');

    final summary = "--- NEW WHOLESALE ORDER REQUEST ---\n"
        "Customer Name: [ENTER YOUR NAME HERE]\n"
        "Store Location: [ENTER YOUR LOCATION HERE]\n\n"
        "Order Details (sorted by Model Number):\n$itemLines\n\n"
        "TOTAL ESTIMATED COST: \$${_totalPrice.toStringAsFixed(2)}\n"
        "Please confirm stock availability and final invoice. Thank you!";

    return summary;
  }

  Future<void> _launchWhatsApp() async {
    final String orderSummary = _buildOrderSummary();

    // WhatsApp expects phone number in international format without + or leading zeros
    const String phoneNumberRaw = '971503617911'; // +971 50 361 7911
    final String encodedMessage = Uri.encodeComponent(orderSummary);
    final Uri whatsappUri = Uri.parse('https://api.whatsapp.com/send?phone=$phoneNumberRaw&text=$encodedMessage');

    try {
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      } else {
        // Fallback to show the message so user can copy manually
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Unable to Open WhatsApp'),
            content: SingleChildScrollView(
              child: ListBody(
                children: <Widget>[
                  const Text('Could not open WhatsApp on this device.'),
                  const SizedBox(height: 10),
                  const Text('You can copy the order message below and send it manually:'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green.shade200)
                    ),
                    child: SelectableText(orderSummary),
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                child: const Text('Close'),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      debugPrint('Error launching WhatsApp: $e');
      // show same dialog fallback
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: Text('Error launching WhatsApp: $e'),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Close'))
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 28),
            const SizedBox(width: 8),
            Text(
              'Costumax',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        elevation: 4,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                'Total: \$${_totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name or model number',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                isDense: true,
              ),
              textInputAction: TextInputAction.search,
            ),
          ),

          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(child: Text('No products match "$_searchQuery"'))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts[index];
                      return ProductCard(
                        product: product,
                        onQuantityChanged: _updateQuantity,
                        getQuantity: getQuantity,
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: _cart.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: _launchWhatsApp,
              label: const Text('Send Order'),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class ProductCard extends StatefulWidget {
  final Product product;
  final Function(Product, String, int) onQuantityChanged;
  final Function(Product, String) getQuantity;

  const ProductCard({
    super.key,
    required this.product,
    required this.onQuantityChanged,
    required this.getQuantity,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    double totalQuantity = widget.product.sizes.fold(
      0.0,
      (sum, size) => sum + widget.getQuantity(widget.product, size.name),
    );

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.blueGrey.shade100,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blueGrey.shade300)
                    ),
                    child: Center(
                      child: Image.asset(
                        widget.product.imagePath ?? 'assets/placeholder.png',
                        width: 50,
                        height: 50,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          widget.product.name,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Price: \$${widget.product.price.toStringAsFixed(2)} / Box',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey.shade700
                          ),
                        ),
                      ],
                    ),
                  ),

                  Icon(_isExpanded ? Icons.expand_less : Icons.expand_more),
                ],
              ),

              if (totalQuantity > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    'Total Order: \$${(widget.product.price * totalQuantity).toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                ),

              if (_isExpanded) ...[
                const SizedBox(height: 16),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.product.sizes.map((size) {
                      final quantity = widget.getQuantity(widget.product, size.name);
                      return SizedBox(
                        width: 160,
                        child: Card(
                          color: Colors.grey.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Text(
                                  size.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 32,
                                      height: 32,
                                      child: FloatingActionButton(
                                        heroTag: 'remove-${widget.product.id}-${size.name}',
                                        backgroundColor: Colors.red.shade100,
                                        foregroundColor: Colors.red.shade600,
                                        mini: true,
                                        elevation: 1,
                                        onPressed: quantity > 0
                                            ? () => widget.onQuantityChanged(
                                                widget.product, size.name, quantity - 1)
                                            : null,
                                        child: const Icon(Icons.remove, size: 18),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                      child: Text(
                                        '$quantity',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 32,
                                      height: 32,
                                      child: FloatingActionButton(
                                        heroTag: 'add-${widget.product.id}-${size.name}',
                                        backgroundColor: Colors.green.shade100,
                                        foregroundColor: Colors.green.shade600,
                                        mini: true,
                                        elevation: 1,
                                        onPressed: () => widget.onQuantityChanged(
                                            widget.product, size.name, quantity + 1),
                                        child: const Icon(Icons.add, size: 18),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}