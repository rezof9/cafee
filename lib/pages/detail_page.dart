import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> menu;

  const DetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    final String name = menu["name"] ?? "Tidak ada nama";
    final int price = menu["price"] ?? 0;
    final String image = menu["image"] ?? "";
    final String description = menu["deskripsi"] ?? "Tidak ada deskripsi"; // 🔥 FIX

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color(0xFF6F4E37),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // 🔥 Hapus agar gambar naik
              // const SizedBox(height: 10),

              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: image.isNotEmpty
                    ? Image.network(
                        image,
                        width: double.infinity,
                        height: 230,
                        fit: BoxFit.cover,
                      )
                    : Container(
                        width: double.infinity,
                        height: 230,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image, size: 60),
                      ),
              ),

              const SizedBox(height: 20),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Rp $price",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.brown,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 25),

              Text(
                "Deskripsi",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                description,
                style: const TextStyle(fontSize: 16, height: 1.4),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6F4E37),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    cart.addToCart({
                      "name": name,
                      "price": price,
                      "image": image,
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$name ditambahkan ke keranjang")),
                    );
                  },
                  child: const Text(
                    "Tambah ke Keranjang",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
