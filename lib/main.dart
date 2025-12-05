import 'package:flutter/material.dart';

void main() {
  runApp(const SportFashionApp());
}

class SportFashionApp extends StatelessWidget {
  const SportFashionApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sport Fashion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CatalogScreen(),
    );
  }
}

// MODEL ITEM
class CatalogItem {
  final String id;
  final String name;
  final String img;
  final int price;

  CatalogItem({
    required this.id,
    required this.name,
    required this.img,
    required this.price,
  });
}

// DAFTAR ITEM CATALOG
final List<CatalogItem> items = [
  CatalogItem(
    id: "1",
    name: "Jersey Basket",
    img: "https://filebroker-cdn.lazada.co.id/kf/Sc89eace459c941638ca4d57972b89c354.jpg",
    price: 299000,
  ),
  CatalogItem(
    id: "2",
    name: "Sepatu Futsal",
    img: "https://img.lazcdn.com/g/p/199a442c4020f99fc4c6a518d125fa16.jpg_720x720q80.jpg",
    price: 499000,
  ),
  CatalogItem(
    id: "3",
    name: "Bola Basket",
    img: "https://siplah.blibli.com/data/images/SDMA-0065-00038/c5dd4ade-c58a-402a-8d54-a17d3ec2f67a.jpg",
    price: 200000,
  ),
  CatalogItem(
    id: "4",
    name: "Jersey Bola",
    img: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSsWTiSUen7AKlOsTZoLwabN8hl0oXqBD3nMA&s",
    price: 350000,
  ),
];

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({Key? key}) : super(key: key);

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  /// kumpulan item yang dipilih (maks 1 quantity)
  final Set<String> selected = {};

  void toggle(String id) {
    setState(() {
      if (selected.contains(id)) {
        selected.remove(id);
      } else {
        selected.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalItem = selected.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sport Fashion"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutScreen(selectedItems: selected.toList()),
              ),
            );
          },
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                "$totalItem",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            final isSelected = selected.contains(item.id);

            return GestureDetector(
              onTap: () => toggle(item.id),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? Colors.white : Colors.white24,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          item.img,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(6),
                      child: Column(
                        children: [
                          Text(item.name, style: const TextStyle(fontSize: 14)),
                          const SizedBox(height: 4),
                          Text("Rp ${item.price}", style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white12,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total item: $totalItem", style: const TextStyle(fontSize: 16)),
            ElevatedButton(
              onPressed: totalItem == 0
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CheckoutScreen(selectedItems: selected.toList()),
                        ),
                      );
                    },
              child: const Text("Bayar"),
            )
          ],
        ),
      ),
    );
  }
}

class CheckoutScreen extends StatelessWidget {
  final List<String> selectedItems;

  const CheckoutScreen({Key? key, required this.selectedItems}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedData = items.where((e) => selectedItems.contains(e.id)).toList();

    final int totalHarga =
        selectedData.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: selectedData.length,
                itemBuilder: (context, index) {
                  final item = selectedData[index];
                  return Card(
                    color: Colors.white12,
                    child: ListTile(
                      leading: SizedBox(
                        width: 50,
                        child: Image.network(item.img, fit: BoxFit.cover),
                      ),
                      title: Text(item.name),
                      subtitle: Text("Rp ${item.price}"),
                      trailing: const Text("x1"),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Total: Rp $totalHarga",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Pembayaran Berhasil"),
                    content: const Text("Terima kasih telah berbelanja!"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        child: const Text("OK"),
                      )
                    ],
                  ),
                );
              },
              child: const Text("Konfirmasi Pembayaran"),
            ),
          ],
        ),
      ),
    );
  }
}