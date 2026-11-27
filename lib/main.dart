import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'product_page.dart';

// MODEL PRODUK
class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.image,
  });
}

// DATA PRODUK
List<Product> productList = [
  Product(
    id: 1,
    name: 'Wireless Headphone',
    price: 150000,
    description: 'Headphone wireless dengan kualitas suara jernih.',
    image: 'https://m.media-amazon.com/images/I/61QlOKvUE-L._AC_UF894,1000_QL80_.jpg',
  ),
  Product(
    id: 2,
    name: 'Smart Watch',
    price: 250000,
    description: 'Jam tangan pintar dengan desain modern.',
    image: 'https://cdn.ruparupa.io/fit-in/400x400/filters:format(webp)/filters:quality(90)/ruparupa-com/image/upload/Products/10607073_1.jpg',
  ),
  Product(
    id: 3,
    name: 'Keyboard Mechanical',
    price: 350000,
    description: 'Keyboard mechanical dengan lampu RGB.',
    image: 'https://images.jamtangan.com/preset:sharp/resize:fit:462:492/dpr:1.5/width:462/height:492/resize:fit/plain/https://assets.jamtangan.com/images/product/magegee/6971969728417/DETAIL94.jpg',
  )
];

// CLASS PROVIDER
class CartModel extends ChangeNotifier {
  final Map<Product, int> _items = {};

  // Mengambil data keranjang
  Map<Product, int> get items => _items;

  // Menghitung jumlah barang
  int get totalItems {
    int total = 0;

    _items.forEach((product, quantity) {
      total += quantity;
    });

    return total;
  }

  // Menghitung total harga
  double get totalPrice {
    double total = 0;

    _items.forEach((product, quantity) {
      total += product.price * quantity;
    });

    return total;
  }

  // Menambahkan produk
  void add(Product product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }

    notifyListeners();
  }

  // Mengurangi jumlah produk
  void decrease(Product product) {
    if (!_items.containsKey(product)) return;

    if (_items[product]! > 1) {
      _items[product] = _items[product]! - 1;
    } else {
      _items.remove(product);
    }

    notifyListeners();
  }

  // Menghapus produk tertentu
  void remove(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  // Menghapus seluruh keranjang
  void clear() {
    _items.clear();
    notifyListeners();
  }

  // Mendapatkan jumlah produk tertentu
  int getQuantity(Product product) {
    return _items[product] ?? 0;
  }
}

// MAIN FUNCTION
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MyApp(),
    ),
  );
}

// ROOT APPLICATION
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
      ),
      home: const ProductPage(),
    );
  }
}