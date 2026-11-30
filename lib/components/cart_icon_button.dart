import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/routes.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// AppBar action button that displays the cart icon with an active item-count badge.
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final keranjangController = KeranjangController.to;
    return Obx(() {
      final count = keranjangController.totalItem;
      return IconButton(
        tooltip: 'Keranjang',
        onPressed: () => Get.toNamed(Routes.keranjang),
        icon: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.shopping_bag_outlined),
            if (count > 0)
              Positioned(
                right: -6,
                top: -6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: AppTheme.accent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    });
  }
}
