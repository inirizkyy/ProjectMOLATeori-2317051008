import 'package:flutter/material.dart';
import 'login_screen.dart'; 

class ProfileScreen extends StatelessWidget {
  final String username; 

  const ProfileScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Profil Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.pinkAccent, 
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Fitur pengaturan akan datang 💕"),
                ),
              );
            },
          ),
        ],
      ),

      // Konten utama halaman
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(), 
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.pinkAccent,
              child: Icon(Icons.person, size: 70, color: Colors.white),
            ),
            const SizedBox(height: 16),

            Text(
              username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),

            const Text(
              "Anggota SayangBarang 💕",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat("Barang Dijual", "5"),
                _buildStat("Barang Terjual", "2"),
                _buildStat("Wishlist", "3"),
              ],
            ),
            const SizedBox(height: 30),

            // Menu Edit Profil
            _buildMenuCard(
              icon: Icons.edit,
              title: "Edit Profil",
              subtitle: "Ubah nama pengguna atau foto profil kamu",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Fitur Edit Profil akan segera hadir ✨"),
                  ),
                );
              },
            ),

            // Menu Barang Saya
            _buildMenuCard(
              icon: Icons.shopping_bag_outlined,
              title: "Barang Saya",
              subtitle: "Lihat daftar barang yang kamu jual",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Menampilkan barang kamu... 👜"),
                  ),
                );
              },
            ),

            // Menu Bantuan
            _buildMenuCard(
              icon: Icons.help_outline,
              title: "Bantuan",
              subtitle: "Panduan penggunaan aplikasi SayangBarang",
              onTap: () {
                // Menampilkan pop-up bantuan
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: Colors.black87,
                    title: const Text(
                      "Bantuan",
                      style: TextStyle(color: Colors.pinkAccent),
                    ),
                    content: const Text(
                      "Hubungi tim kami di sayangbarang@email.com\n"
                      "atau kunjungi menu Tentang Aplikasi.",
                      style: TextStyle(color: Colors.white70),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Tutup",
                          style: TextStyle(color: Colors.pinkAccent),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Menu Tentang Aplikasi
            _buildMenuCard(
              icon: Icons.info_outline,
              title: "Tentang Aplikasi",
              subtitle: "Versi 1.0.0 | Dibuat dengan Flutter 💖",
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: "SayangBarang",
                  applicationVersion: "1.0.0",
                  applicationIcon: const Icon(
                    Icons.storefront,
                    color: Colors.pinkAccent,
                  ),
                  children: [
                    const Text(
                      "Aplikasi mini marketplace barang bekas (thrift/preloved). "
                      "Masih sayang, pindah tangan 💕.",
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                minimumSize: const Size(double.infinity, 50), 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text(
                "Logout",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembuat widget statistik mini (jumlah barang, wishlist, dll)
  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        // Angka statistik
        Text(
          value,
          style: const TextStyle(
            color: Colors.pinkAccent,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),

        // Label statistik
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white10,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: Colors.pinkAccent, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.pinkAccent,
          size: 18,
        ),
        onTap: onTap,
      ),
    );
  }
}
