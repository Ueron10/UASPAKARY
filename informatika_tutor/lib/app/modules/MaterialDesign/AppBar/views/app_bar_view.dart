import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_bar_controller.dart';

class AppBarView extends GetView<AppBarController> {
  const AppBarView({super.key});

  @override
  Widget build(BuildContext context) {
    // Obx membungkus Scaffold agar AppBar bisa berubah secara reaktif
    return Obx(() {
      return Scaffold(
        extendBodyBehindAppBar:
            controller.selectedIndex.value == 3, // Khusus Transparent
        appBar: controller.buildAppBar(),
        body: Column(
          children: [
            const SizedBox(height: 10),
            const Text(
              "AppBar Examples",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Horizontal Selection Menu menggunakan ChoiceChip (Halaman 7-8)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(
                  controller.appBarTypes.length,
                  (index) => Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(controller.appBarTypes[index]),
                      selected: controller.selectedIndex.value == index,
                      onSelected: (selected) {
                        if (selected) {
                          controller.selectAppBar(index);
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),

            // Konten Body: ListView builder dengan 20 item (Halaman 8)
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('Item ${index + 1}'),
                  subtitle: Text('Subtitle for item ${index + 1}'),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
