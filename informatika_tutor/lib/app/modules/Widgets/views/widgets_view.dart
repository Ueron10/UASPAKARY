import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/widgets_controller.dart';
import '../../MaterialDesign/views/material_design_view.dart';
import '../../BasicWidget/views/basic_widget_view.dart';
import '../../LayoutStructure/views/layout_structure_view.dart';
import '../../InputForms/views/input_forms_view.dart';
import '../../ScrollingList/views/scrolling_list_view.dart';

class WidgetsView extends GetView<WidgetsController> {
  const WidgetsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Praktikum Widgets",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),

              // a. Material Design
              _listTile(
                Icons.accessibility,
                const Color.fromARGB(138, 100, 255, 219),
                const Text('Material Design'),
                const Text("Contoh widget Material Design"),
                () {
                  Get.to(const MaterialDesignView());
                },
              ),

              // b. Basic Widget
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 255, 180, 100),
                const Text('Basic Widget'),
                const Text("Contoh widget Material Design"),
                () {
                  Get.to(const BasicWidgetView());
                },
              ),

              // c. Layout & Structure
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 118, 255, 100),
                const Text('Layout & Structure'),
                const Text("Contoh widget Layout & Structure"),
                () {
                  Get.to(const LayoutStructureView());
                },
              ),

              // d. Input & Forms
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(251, 255, 100, 100),
                const Text('Input & Forms'),
                const Text("Contoh widget Input dan form"),
                () {
                  Get.to(const InputFormsView());
                },
              ),

              // e. Scrolling & List
              _listTile(
                Icons.android_sharp,
                const Color.fromARGB(255, 255, 100, 232),
                const Text('Scrolling & List'),
                const Text("Contoh widget Scrolling & List"),
                () {
                  Get.to(const ScrollingListView());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // AppBar buildAppBar sesuai standar modifikasi halaman 3
  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Mobile Programming",
        style: TextStyle(color: Colors.white),
      ),
      centerTitle: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: const IconThemeData(color: Colors.white),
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
  }

  // Fungsi custom _listTile sesuai standar modifikasi halaman 4
  Widget _listTile(
    IconData icon,
    Color color,
    Widget title,
    Widget subtitle,
    void Function()? onTap,
  ) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(icon, color: Colors.white),
      ),
      subtitle: subtitle,
      title: title,
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
