import 'package:flutter/material.dart';
import '../models/item_model.dart'; 

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  // Key untuk validasi form
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil nilai inputan user
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _category = TextEditingController();
  final _image = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, 
      appBar: AppBar(
        title: const Text("Tambah Barang"), 
        backgroundColor: Colors.pinkAccent, 
      ),
      body: Padding(
        padding: const EdgeInsets.all(24), 
        child: Form(
          key: _formKey, // Hubungkan form dengan key untuk validasi
          child: ListView(
            children: [
              TextFormField(
                controller: _name,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Nama Barang",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                ),
                // Validasi: tidak boleh kosong
                validator: (v) =>
                    v!.isEmpty ? "Nama barang tidak boleh kosong" : null,
              ),
              const SizedBox(height: 12),

              // Input harga barang
              TextFormField(
                controller: _price,
                keyboardType: TextInputType.number, 
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Harga",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                ),
                // Validasi: tidak boleh kosong
                validator: (v) => v!.isEmpty ? "Masukkan harga" : null,
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _category,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "Kategori",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _image,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: "URL Gambar (Opsional)",
                  labelStyle: TextStyle(color: Colors.pinkAccent),
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                ),
                onPressed: () {
                  // Jika semua input valid
                  if (_formKey.currentState!.validate()) {
                    // Buat objek Item berdasarkan input user
                    final item = Item(
                      name: _name.text,
                      price: double.parse(_price.text), // Ubah harga ke double
                      category: _category.text.isEmpty
                          ? "Lainnya" // Default kategori
                          : _category.text,
                      image: _image.text.isEmpty
                          ? "https://via.placeholder.com/150" // Default gambar
                          : _image.text,
                    );

                    // Kembalikan item ke halaman sebelumnya
                    Navigator.pop(context, item);
                  }
                },
                child: const Text(
                  "Simpan",
                  style: TextStyle(color: Colors.white),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
