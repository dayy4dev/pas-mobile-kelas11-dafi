import 'package:dafi_23/components/cart_icon_button.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/controllers/main_menu_controller.dart';
import 'package:dafi_23/routes.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final menuDrawerController = Get.put(MainMenuController());
  final keranjangController = KeranjangController.to;

  static const List<String> _titles = [
    'Menu Kuliner',
    'English Premier League',
    'Profil Saya',
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final activeIndex = menuDrawerController.selectedIndex.value;
      return Scaffold(
        appBar: AppBar(
          title: Text(_titles[activeIndex]),
          actions: const [CartIconButton()],
        ),
        drawer: Drawer(
          backgroundColor: AppTheme.background,
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                  color: AppTheme.charcoal,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: AppTheme.accent,
                        size: 32,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'PAS Kuliner',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Pesan makanan cepat dan praktis',
                        style: TextStyle(
                          color: Color(0xFFCFC8BF),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                _DrawerNavItem(
                  icon: Icons.restaurant_outlined,
                  label: 'Daftar Makanan',
                  selected: activeIndex == 0,
                  onTap: () {
                    menuDrawerController.changePage(0);
                    Get.back();
                  },
                ),
                _DrawerNavItem(
                  icon: Icons.sports_soccer_outlined,
                  label: 'EPL Teams',
                  selected: activeIndex == 1,
                  onTap: () {
                    menuDrawerController.changePage(1);
                    Get.back();
                  },
                ),
                _DrawerNavItem(
                  icon: Icons.person_outline,
                  label: 'Profil',
                  selected: activeIndex == 2,
                  onTap: () {
                    menuDrawerController.changePage(2);
                    Get.back();
                  },
                ),
                const Divider(indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: const Text('Keranjang'),
                  trailing: Obx(() {
                    final count = keranjangController.totalItem;
                    if (count == 0) return const SizedBox.shrink();
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }),
                  onTap: () {
                    Get.back();
                    Get.toNamed(Routes.keranjang);
                  },
                ),
              ],
            ),
          ),
        ),
        body: IndexedStack(
          index: activeIndex,
          children: menuDrawerController.pages,
        ),
      );
    });
  }
}

class _DrawerNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DrawerNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        selected: selected,
        selectedTileColor: AppTheme.accentSoft,
        selectedColor: AppTheme.accent,
        leading: Icon(icon),
        title: Text(
          label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
