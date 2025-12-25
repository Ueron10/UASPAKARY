import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/material_design_controller.dart';
// Import rute aplikasi untuk navigasi Get.toNamed
import '../../../routes/app_pages.dart';

class MaterialDesignView extends GetView<MaterialDesignController> {
  const MaterialDesignView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Material Design",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(25),
        crossAxisCount: 2, // Tata letak 2 kolom sesuai PDF
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        children: [
          // 1. App Bar
          _itemGridView(
            const Icon(Icons.star, color: Colors.white, size: 30),
            Colors.primaries[10 % Colors.primaries.length],
            Colors.primaries[10 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "AppBar",
            () => Get.toNamed(Routes.APP_BAR),
          ),

          // 2. MaterialApp
          _itemGridView(
            const Icon(Icons.ac_unit, color: Colors.white, size: 30),
            Colors.primaries[5 % Colors.primaries.length],
            Colors.primaries[5 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "MaterialApp",
            () => Get.toNamed(Routes.MATERIAL_APP),
          ),

          // 3. Scaffold
          _itemGridView(
            const Icon(Icons.access_alarm, color: Colors.white, size: 30),
            Colors.primaries[1 % Colors.primaries.length],
            Colors.primaries[1 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Scaffold",
            () => Get.toNamed(Routes.SCAFFOLD),
          ),

          // 4. BottomNavigationBar
          _itemGridView(
            const Icon(Icons.access_time_filled, color: Colors.white, size: 30),
            Colors.primaries[2 % Colors.primaries.length],
            Colors.primaries[2 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "BottomNavigationBar",
            () => Get.toNamed(Routes.BOTTOM_NAVIGATION_BAR),
          ),

          // 5. NavigationBar
          _itemGridView(
            const Icon(Icons.accessibility, color: Colors.white, size: 30),
            Colors.primaries[3 % Colors.primaries.length],
            Colors.primaries[3 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "NavigationBar",
            () => Get.toNamed(Routes.NAVIGATION_BAR),
          ),

          // 6. NavigationDraw
          _itemGridView(
            const Icon(Icons.accessible, color: Colors.white, size: 30),
            Colors.primaries[4 % Colors.primaries.length],
            Colors.primaries[4 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "NavigationDraw",
            () => Get.toNamed(Routes.NAVIGATION_DRAW),
          ),

          // 7. NavigationRail
          _itemGridView(
            const Icon(Icons.account_balance, color: Colors.white, size: 30),
            Colors.primaries[5 % Colors.primaries.length],
            Colors.primaries[5 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "NavigationRail",
            () => Get.toNamed(Routes.NAVIGATION_RAIL),
          ),

          // 8. Drawer
          _itemGridView(
            const Icon(
              Icons.account_balance_wallet,
              color: Colors.white,
              size: 30,
            ),
            Colors.primaries[5 % Colors.primaries.length],
            Colors.primaries[5 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Drawer",
            () => Get.toNamed(Routes.DRAWER_DRAWER),
          ),

          // 9. FloatingActionButton
          _itemGridView(
            const Icon(
              Icons.account_balance_wallet,
              color: Colors.white,
              size: 30,
            ),
            Colors.primaries[6 % Colors.primaries.length],
            Colors.primaries[6 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "FloatingActionButton",
            () => Get.toNamed(Routes.FLOATING_ACTION_BUTTON),
          ),

          // 10. SnackBar
          _itemGridView(
            const Icon(Icons.account_box, color: Colors.white, size: 30),
            Colors.primaries[7 % Colors.primaries.length],
            Colors.primaries[7 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "SnakBar",
            () => Get.toNamed(Routes.SNACK_BAR),
          ),

          // 11. ButtonSheet
          _itemGridView(
            const Icon(Icons.account_circle, color: Colors.white, size: 30),
            Colors.primaries[8 % Colors.primaries.length],
            Colors.primaries[8 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "ButtonSheet",
            () => Get.toNamed(Routes.BUTTON_SHEET),
          ),

          // 12. Card
          _itemGridView(
            const Icon(Icons.account_tree, color: Colors.white, size: 30),
            Colors.primaries[10 % Colors.primaries.length],
            Colors.primaries[10 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Card",
            () => Get.toNamed(Routes.CARD),
          ),

          // 13. Chip
          _itemGridView(
            const Icon(Icons.no_accounts, color: Colors.white, size: 30),
            Colors.primaries[11 % Colors.primaries.length],
            Colors.primaries[11 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Chip",
            () => Get.toNamed(Routes.CHIP),
          ),

          // 14. RawChip
          _itemGridView(
            const Icon(Icons.ad_units, color: Colors.white, size: 30),
            Colors.primaries[12 % Colors.primaries.length],
            Colors.primaries[12 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "RawChip",
            () => Get.toNamed(Routes.RAW_CHIP),
          ),

          // 15. CircularProgressIndicator
          _itemGridView(
            const Icon(Icons.adb, color: Colors.white, size: 30),
            Colors.primaries[13 % Colors.primaries.length],
            Colors.primaries[13 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "CircularProgressIndicator",
            () => Get.toNamed(Routes.CIRCULAR_PROGRESS_INDICATOR),
          ),

          // 16. LinearProgressIndicator
          _itemGridView(
            const Icon(Icons.add, color: Colors.white, size: 30),
            Colors.primaries[14 % Colors.primaries.length],
            Colors.primaries[14 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "LinearProgressIndicator",
            () => Get.toNamed(Routes.LINEAR_PROGRESS_INDICATOR),
          ),

          // 17. DatePicker
          _itemGridView(
            const Icon(Icons.add_alert, color: Colors.white, size: 30),
            Colors.primaries[15 % Colors.primaries.length],
            Colors.primaries[15 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "DatePicker",
            () => Get.toNamed(Routes.DATE_PICKER),
          ),

          // 18. TimePicker
          _itemGridView(
            const Icon(Icons.accessible_forward, color: Colors.white, size: 30),
            Colors.primaries[16 % Colors.primaries.length],
            Colors.primaries[16 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "TimePicker",
            () => Get.toNamed(Routes.TIME_PICKER),
          ),

          // 19. Dialog
          _itemGridView(
            const Icon(Icons.add_a_photo, color: Colors.white, size: 30),
            Colors.primaries[17 % Colors.primaries.length],
            Colors.primaries[17 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Dialog",
            () => Get.toNamed(Routes.DIALOG),
          ),

          // 20. Divider
          _itemGridView(
            const Icon(Icons.add_business, color: Colors.white, size: 30),
            Colors.primaries[18 % Colors.primaries.length],
            Colors.primaries[18 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "Divider",
            () => Get.toNamed(Routes.DIVIDER),
          ),

          // 21. IconButton
          _itemGridView(
            const Icon(Icons.add_a_photo, color: Colors.white, size: 30),
            Colors.primaries[19 % Colors.primaries.length],
            Colors.primaries[19 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "IconButton",
            () => Get.toNamed(Routes.ICON_BUTTON),
          ),

          // 22. MaterialButton
          _itemGridView(
            const Icon(Icons.abc, color: Colors.white, size: 30),
            Colors.primaries[20 % Colors.primaries.length],
            Colors.primaries[20 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "MaterialButton",
            () => Get.toNamed(Routes.MATERIAL_BUTTON),
          ),

          // 23. ListTile
          _itemGridView(
            const Icon(
              Icons.add_ic_call_outlined,
              color: Colors.white,
              size: 30,
            ),
            Colors.primaries[21 % Colors.primaries.length],
            Colors.primaries[21 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "ListTile",
            () => Get.toNamed(Routes.LIS_TILE),
          ),

          // 24. TabBar
          _itemGridView(
            const Icon(Icons.add_chart_outlined, color: Colors.white, size: 30),
            Colors.primaries[22 % Colors.primaries.length],
            Colors.primaries[22 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "TabBar",
            () => Get.toNamed(Routes.TAB_BAR),
          ),

          // 25. TabBarView
          _itemGridView(
            const Icon(
              Icons.add_home_work_outlined,
              color: Colors.white,
              size: 30,
            ),
            Colors.primaries[23 % Colors.primaries.length],
            Colors.primaries[23 % Colors.primaries.length].withValues(
              alpha: 0.7,
            ),
            "TabBarView",
            () => Get.toNamed(Routes.TAB_BAR_VIEW),
          ),
        ],
      ),
    );
  }

  // Fungsi helper untuk membangun item menu dalam GridView
  Widget _itemGridView(
    Icon icon,
    Color color1,
    Color color2,
    String title,
    void Function()? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [color1, color2],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12, // Dikecilkan agar muat untuk teks panjang
              ),
            ),
          ],
        ),
      ),
    );
  }
}
