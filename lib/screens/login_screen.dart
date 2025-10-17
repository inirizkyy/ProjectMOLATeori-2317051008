import 'package:flutter/material.dart';
import '../models/user_model.dart'; 
import 'register_screen.dart'; 
import 'dashboard_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil input dari text field
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  // Menyimpan daftar user yang telah terdaftar
  static List<UserModel> registeredUsers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, 
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24), 
          child: Container(
            padding: const EdgeInsets.all(24), 
            decoration: BoxDecoration(
              color: Colors.white10, 
              borderRadius: BorderRadius.circular(20), 
              border: Border.all(color: Colors.pinkAccent), 
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.storefront, size: 70, color: Colors.pinkAccent),
                const SizedBox(height: 16),

                const Text(
                  "SayangBarang",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.pinkAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Text(
                  "Masih Sayang, Pindah Tangan 💕",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const SizedBox(height: 30),

                TextField(
                  controller: _username,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Username', 
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.black45, 
                    prefixIcon:
                        const Icon(Icons.person, color: Colors.pinkAccent),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: _password,
                  obscureText: true, // Sembunyikan teks (password)
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: const TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Colors.black45,
                    prefixIcon:
                        const Icon(Icons.lock, color: Colors.pinkAccent),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // Cari user berdasarkan username dan password yang diinput
                    final user = registeredUsers.firstWhere(
                      (u) =>
                          u.username == _username.text &&
                          u.password == _password.text,
                      // Jika tidak ditemukan, kembalikan user kosong
                      orElse: () => UserModel(username: '', password: ''),
                    );

                    // Jika user ditemukan
                    if (user.username.isNotEmpty) {
                      // Arahkan ke Dashboard dan ganti halaman login
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DashboardScreen(username: user.username),
                        ),
                      );
                    } else {
                      // Jika tidak cocok, tampilkan pesan error
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Username atau password salah"),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () async {
                    final newUser = await Navigator.push<UserModel>(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );

                    // Jika ada user baru yang diregistrasi
                    if (newUser != null) {
                      setState(() => registeredUsers.add(newUser));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Registrasi berhasil! Silakan login.",
                          ),
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Belum punya akun? Daftar",
                    style: TextStyle(color: Colors.pinkAccent),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
