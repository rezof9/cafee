import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../providers/theme_provider.dart';
import '../providers/cart_provider.dart';
import '../services/auth_service.dart';

import 'detail_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';


class HomePage extends StatelessWidget {
  final String name;

  HomePage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6F4E37),
        title: Text("Welcome, $name ☕"),
        actions: [
          IconButton(
            icon: Icon(theme.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            color: Colors.white,
            onPressed: () => theme.toggleTheme(),
          ),

          // CART
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartPage()),
                  );
                },
              ),
              if (cart.totalItems > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.totalItems.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),

// PROFILE
IconButton(
  icon: const Icon(Icons.person, color: Colors.white),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfilePage()),
    );
  },
),

          // LOGOUT
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await AuthService().logout();
              Navigator.pushReplacementNamed(context, "/login");
            },
          ),
        ],
      ),

      // 🔥 STREAMBUILDER FIRESTORE
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('menu').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("Menu kosong"));
          }

          final menus = snapshot.data!.docs;

          return ListView.builder(
            itemCount: menus.length,
            itemBuilder: (context, i) {
              final data = menus[i].data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
  leading: data["image"] != null
      ? Image.network(
          data["image"],
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        )
      : Container(
          width: 60,
          height: 60,
          color: Colors.grey.shade300,
          child: const Icon(Icons.local_cafe, color: Colors.brown),
        ),

          title: Text(data["name"] ?? "No Name"),
          subtitle: Text("Rp ${data["price"] ?? 0}"),
          trailing: const Icon(Icons.chevron_right),

          onTap: () {
          // Cek supaya tidak terjadi error Null
          if (data["name"] == null || data["price"] == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Data menu tidak lengkap di Firestore")),
            );
            return;
          }

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(menu: data), // Kirim asli tanpa fallback
            ),
          );
        },

        ),

              );
            },
          );
        },
      ),
    );
  }
}
