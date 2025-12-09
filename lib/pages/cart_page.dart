import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: Column(
        children: [
          // LIST ITEM KERANJANG
          Expanded(
            child: cart.cartItems.isEmpty
                ? const Center(child: Text("Keranjang kosong"))
                : ListView.builder(
                    itemCount: cart.cartItems.length,
                    itemBuilder: (context, i) {
                      final item = cart.cartItems[i];

                      return ListTile(
                        // TAMBAHKAN IMAGE
                        leading: item["image"] != null
                            ? Image.network(
                                item["image"],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(Icons.broken_image);
                                },
                              )
                            : const Icon(Icons.image_not_supported),
                        title: Text(item["name"]),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Harga satuan: Rp ${item["price"]}"),
                            Text("Subtotal: Rp ${item["price"] * item["qty"]}"),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Tombol Kurang (-)
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () {
                                cart.reduceQty(i);
                              },
                            ),

                            // Qty
                            Text(
                              item["qty"].toString(),
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),

                            // Tombol Tambah (+)
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: () {
                                cart.addQty(i);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),

          // TOTAL HARGA
          if (cart.cartItems.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              color: Colors.grey.shade200,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total:",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Rp ${cart.getTotal()}",
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown),
                  ),
                ],
              ),
            ),

          // TOMBOL ORDER
          if (cart.cartItems.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6F4E37),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    cart.clearCart();

                    showDialog(
                      context: context,
                      builder: (ctx) {
                        return AlertDialog(
                          title: const Text("Berhasil!"),
                          content:
                              const Text("Pesanan anda telah kami terima ☕"),
                          actions: [
                            TextButton(
                              child: const Text("OK"),
                              onPressed: () {
                                Navigator.pop(ctx);
                                Navigator.pop(context);
                              },
                            )
                          ],
                        );
                      },
                    );
                  },
                  child: const Text(
                    "Order Sekarang",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
