import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarController extends GetxController {
  // State reaktif untuk menyimpan index AppBar yang dipilih
  var selectedIndex = 0.obs;

  // Daftar tipe AppBar sesuai halaman 7 PDF
  final List<String> appBarTypes = [
    "Basic AppBar",
    "Gradient AppBar",
    "Custom AppBar",
    "Transparent AppBar",
  ];

  // Fungsi untuk mengubah index
  void selectAppBar(int index) {
    selectedIndex.value = index;
  }

  // Fungsi buildAppBar yang mengembalikan PreferredSizeWidget (Halaman 7)
  PreferredSizeWidget buildAppBar() {
    switch (selectedIndex.value) {
      case 1: // Gradient AppBar
        return AppBar(
          title: const Text(
            "Gradient AppBar (GetX)",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        );
      case 2: // Custom AppBar
        return AppBar(
          title: const Text(
            "Custom AppBar",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.orange,
          leading: IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
          actions: [
            IconButton(icon: const Icon(Icons.search), onPressed: () {}),
            IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
          ],
        );
      case 3: // Transparent AppBar
        return AppBar(
          title: const Text(
            "Transparent AppBar",
            style: TextStyle(color: Colors.black),
          ),
          backgroundColor: Colors.white.withOpacity(0.5),
          elevation: 0,
        );
      default: // Basic AppBar (Index 0)
        return AppBar(
          title: const Text("Basic AppBar (GetX)"),
          backgroundColor: Colors.blue,
        );
    }
  }
}
