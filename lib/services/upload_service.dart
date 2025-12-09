import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class AddMenuPage extends StatefulWidget {
  @override
  _AddMenuPageState createState() => _AddMenuPageState();
}

class _AddMenuPageState extends State<AddMenuPage> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();

  File? _image;

  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    setState(() => _image = File(picked.path));
  }

  Future uploadMenu() async {
    if (_image == null) return;

    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    final storageRef =
        FirebaseStorage.instance.ref().child("foods/$fileName.jpg");

    // Upload file
    await storageRef.putFile(_image!);

    // Dapat URL foto
    String imageUrl = await storageRef.getDownloadURL();

    // Simpan ke Firestore
    await FirebaseFirestore.instance.collection("menu").add({
      "name": nameController.text,
      "price": int.tryParse(priceController.text),
      "image": imageUrl,
    });

    Navigator.pop(context); // kembali ke halaman sebelumnya
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Menu")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO
            GestureDetector(
              onTap: pickImage,
              child: _image == null
                  ? Container(
                      height: 150,
                      width: 150,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.add_a_photo, size: 40),
                    )
                  : Image.file(_image!, height: 150),
            ),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama Menu"),
            ),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga Menu"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: uploadMenu,
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
