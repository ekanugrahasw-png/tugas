import 'package:flutter/material.dart';

void main() {
  runApp(MyShopMini());
}

class MyShopMini extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "MyShop Mini",
      home: HomePage(),
    );
  }
}

// =========================
// HALAMAN HOME
// =========================
class HomePage extends StatelessWidget {
  final List<String> categories = ["Makanan", "Minuman", "Elektronik"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MyShop Mini")),

      body: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(categories[index]),
            trailing: Icon(Icons.arrow_forward_ios),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductListPage(
                    category: categories[index],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// =========================
// HALAMAN LIST PRODUK
// =========================
class ProductListPage extends StatelessWidget {
  final String category;

  ProductListPage({required this.category});

  final List<Map<String, dynamic>> products = [
    {"name": "Produk A", "price": 10000, "icon": Icons.fastfood},
    {"name": "Produk B", "price": 15000, "icon": Icons.local_drink},
    {"name": "Produk C", "price": 20000, "icon": Icons.devices},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kategori: $category")),

      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),

        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailPage(product: p),
                ),
              );
            },

            child: Card(
              elevation: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(p["icon"], size: 50),
                  SizedBox(height: 10),
                  Text(p["name"]),
                  Text("Rp ${p["price"]}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// =========================
// HALAMAN DETAIL PRODUK
// =========================
class ProductDetailPage extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductDetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(product["icon"], size: 120),
            SizedBox(height: 20),
            Text(product["name"], style: TextStyle(fontSize: 24)),
            SizedBox(height: 10),
            Text("Rp ${product["price"]}", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
