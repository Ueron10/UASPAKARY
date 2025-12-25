import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/material_app_controller.dart';

class MaterialAppView extends GetView<MaterialAppController> {
  const MaterialAppView({super.key});

  @override
  Widget build(BuildContext context) {
    // Berdasarkan halaman 5 PDF
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // Menghilangkan banner DEBUG (Poin 9 PDF)
      title: 'Sample MaterialApp',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('MaterialApp Demo'),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Sesuai dengan cuplikan kode di halaman 4
              const Icon(Icons.flutter_dash, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                'Welcome to MaterialApp!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text('This is the root widget of your app'),
            ],
          ),
        ),
      ),
    );
  }
}
