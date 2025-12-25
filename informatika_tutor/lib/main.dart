import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      // Menggunakan GetMaterialApp karena menggunakan GetX
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner:
          false, // Penambahan sesuai instruksi poin 10 PDF
    ),
  );
}
