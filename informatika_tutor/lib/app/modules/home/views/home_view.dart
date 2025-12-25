import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart'; // [cite: 41, 42]

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // [cite: 45, 46]
      appBar: _buildAppBar(), // [cite: 47, 82]
      body: SingleChildScrollView(
        // [cite: 80, 83, 218]
        child: Padding(
          padding: const EdgeInsets.all(16), // [cite: 219, 220]
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // [cite: 221, 222]
            children: [
              const Text(
                "Modul Praktikum Universitas Matana",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ), // [cite: 224, 225]
              ),
              const SizedBox(height: 10),

              // 1. Widgets
              _listTile(
                Icons.android_sharp,
                Colors.tealAccent,
                const Text('Widgets'),
                const Text("Contoh widget di flutter"),
                () => Get.toNamed('/widgets'), // [cite: 256, 257, 258, 260]
              ),

              // 2. API Integration
              _listTile(
                Icons.adb,
                Colors.blueAccent,
                const Text('API Integration'),
                const Text("contoh latihan webservice"),
                () => Get.toNamed(
                  '/api-integration',
                ), // [cite: 342, 344, 346, 348, 350, 354]
              ),

              // 3. Locale Storage
              _listTile(
                Icons.ads_click,
                Colors.redAccent,
                const Text('Locale Storage'),
                const Text("contoh latihan penyimanan di lokal"),
                () => Get.toNamed(
                  '/local-storage',
                ), // [cite: 361, 363, 366, 367, 369, 373]
              ),

              // 4. Device Features
              _listTile(
                Icons.agriculture_sharp,
                Colors.greenAccent,
                const Text('Device Features'),
                const Text("Contoh latihan mengakses hardware"),
                () => Get.toNamed(
                  '/device-features',
                ), // [cite: 380, 382, 384, 386, 388, 392]
              ),

              // 5. Project Base
              _listTile(
                Icons.bolt,
                Colors.yellowAccent,
                const Text('Project Base'),
                const Text("Contoh latihan studi kasus"),
                () => Get.toNamed(
                  '/study-case',
                ), // [cite: 399, 401, 403, 405, 407, 411]
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi untuk membangun AppBar dengan Gradien
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Mobile Programming",
        style: TextStyle(color: Colors.white), // [cite: 95, 97, 99]
      ),
      centerTitle: true, // [cite: 103]
      backgroundColor: Colors.transparent, // [cite: 106]
      elevation: 0, // [cite: 106]
      iconTheme: const IconThemeData(color: Colors.white), // [cite: 108]
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple, Colors.blue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight, // [cite: 116, 117, 118, 119, 120, 121]
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {
            Get.snackbar(
              'Hai',
              'Anda tap icon Favorite',
            ); // [cite: 132, 137, 153]
          },
          icon: const Icon(
            Icons.favorite,
            color: Colors.white, // [cite: 141, 143, 145]
          ),
        ),
      ],
    );
  }

  // Fungsi custom untuk membuat ListTile yang dapat digunakan berulang (reusable)
  Widget _listTile(
    IconData icon,
    Color color,
    Widget title,
    Widget subtitle,
    void Function()? onTap, // [cite: 168, 169, 170, 171, 173]
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(
            20,
          ), // [cite: 179, 181, 183, 185, 187, 189]
        ),
        child: Icon(icon, color: Colors.white), // [cite: 193]
      ),
      title: title, // [cite: 199]
      subtitle: subtitle, // [cite: 197]
      trailing: const Icon(Icons.arrow_forward_ios), // [cite: 201]
      onTap: onTap, // [cite: 205]
    );
  }
}
