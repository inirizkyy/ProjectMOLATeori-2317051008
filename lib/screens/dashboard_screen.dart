import 'package:flutter/material.dart';
import '../models/item_model.dart';
import 'add_item_screen.dart';
import 'profile_screen.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String username;

  const DashboardScreen({super.key, required this.username});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Daftar item  
  List<Item> items = [
    Item(
      name: "Kemeja Oversized",
      price: 55000,
      category: "Pakaian",
       image: "https://images.unsplash.com/photo-1596755094514-f87e34085b2c?w=600",
    ),
    Item(
      name: "Sepatu Lari",
      price: 150000,
      category: "Sepatu",
      image: "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=600", 
    ),
    Item(
      name: "Tas",
      price: 45000,
      category: "Aksesoris",
      image: "https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=600", 
    ),
  ];

  // Daftar item yang sudah ditambahkan ke keranjang
  List<Item> cart = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "SayangBarang",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
        backgroundColor: Colors.pinkAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => _showCart(context),
          ),

          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(username: widget.username),
                ),
              );
            },
          ),

          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(), // efek pantulan scroll
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // jumlah kolom
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.70, // rasio lebar/tinggi untuk mencegah overflow
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];

            // tampilan produk
            return Container(
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.pinkAccent, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pinkAccent.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      item.image,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      item.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  const SizedBox(height: 4),
                  Text(
                    "Rp ${item.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: Colors.pinkAccent,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 2),
                  Text(
                    item.category,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),

                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        minimumSize: const Size(double.infinity, 36),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        setState(() => cart.add(item));

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: Colors.pinkAccent,
                            content: Text(
                              '${item.name} ditambahkan ke keranjang 💕',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "Tambah ke Keranjang",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pinkAccent,
        onPressed: () async {
          // Buka halaman tambah item baru
          final newItem = await Navigator.push<Item>(
            context,
            MaterialPageRoute(builder: (_) => const AddItemScreen()),
          );

          // Jika ada item baru yang ditambahkan, tambahkan ke daftar
          if (newItem != null) {
            setState(() => items.add(newItem));
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showCart(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min, // agar modal menyesuaikan tinggi konten
            children: [
              const Text(
                "Keranjang Anda",
                style: TextStyle(
                  color: Colors.pinkAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 12),

              // Jika keranjang kosong
              if (cart.isEmpty)
                const Text(
                  "Keranjang masih kosong 🛍️",
                  style: TextStyle(color: Colors.white70),
                )
              else
                // Tampilkan list item di keranjang
                ...cart.map((item) => ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(item.image, width: 50),
                      ),
                      title: Text(
                        item.name,
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        "Rp ${item.price.toStringAsFixed(0)}",
                        style: const TextStyle(color: Colors.pinkAccent),
                      ),
                    )),

              const SizedBox(height: 16),

              // Tombol Checkout muncul hanya jika keranjang berisi item
              if (cart.isNotEmpty)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    minimumSize: const Size(double.infinity, 45),
                  ),
                  onPressed: () {
                    // Tampilkan notifikasi berhasil
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Pembelian berhasil! 💕")),
                    );

                    // Tutup modal dan kosongkan keranjang
                    Navigator.pop(context);
                    setState(() => cart.clear());
                  },
                  child: const Text("Checkout"),
                ),
            ],
          ),
        );
      },
    );
  }
}
