import 'package:flutter/material.dart';
import '../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Daftar Akun"),
        backgroundColor: Colors.pinkAccent, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(24), 
        child: Column(
          children: [
            // Input Username
            TextField(
              controller: _username, // Menghubungkan controller ke input
              style: const TextStyle(color: Colors.white), 
              decoration: const InputDecoration(
                labelText: "Username",
                labelStyle: TextStyle(color: Colors.pinkAccent), 
              ),
            ),
            const SizedBox(height: 16), 

            // Input Password
            TextField(
              controller: _password,
              obscureText: true, // Menyembunyikan teks (••••)
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(color: Colors.pinkAccent),
              ),
            ),
            const SizedBox(height: 24),

            // Tombol Daftar
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)), 
              ),
              onPressed: () {
                // Validasi input tidak kosong
                if (_username.text.isNotEmpty && _password.text.isNotEmpty) {
                  // Kembali ke halaman Login
                  // mengirim data username & password ke UserModel
                  Navigator.pop(
                    context,
                    UserModel(
                      username: _username.text,
                      password: _password.text,
                    ),
                  );
                }
              },
              child: const Text(
                "Daftar",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
