import 'package:dafi_23/components/food_image.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/controllers/list_makanan_controller.dart';
import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:dafi_23/routes.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:dafi_23/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListMakananController());
  final keranjangController = KeranjangController.to;

  static const List<String> _categories = ['Semua', 'Makanan', 'Minuman'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              final filtered = controller.filteredMakanan;
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  const Text(
                    'Menu Pilihan Hari Ini',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.inkPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Pilih hidangan hangat atau minuman segar favorit Anda.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.accentSoft,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.accent.withValues(alpha: 0.25),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.local_offer_outlined,
                          color: AppTheme.accent,
                          size: 20,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Diskon: Rp 50.000 - Rp 99.999 (10%), Rp 100.000+ (20%)',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.inkPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: controller.searchController,
                    onChanged: controller.setSearchQuery,
                    decoration: InputDecoration(
                      hintText: 'Cari nasi goreng, sate, es teh...',
                      hintStyle: const TextStyle(color: AppTheme.inkSecondary),
                      prefixIcon: const Icon(
                        Icons.search,
                        color: AppTheme.inkSecondary,
                      ),
                      suffixIcon: controller.searchQuery.value.isNotEmpty
                          ? IconButton(
                              tooltip: 'Hapus pencarian',
                              icon: const Icon(Icons.close),
                              onPressed: controller.clearSearch,
                            )
                          : null,
                      filled: true,
                      fillColor: AppTheme.surface,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: AppTheme.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: AppTheme.accent,
                          width: 1.4,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _categories.map((category) {
                        final selected =
                            controller.selectedCategory.value == category;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: selected,
                            onSelected: (_) => controller.setCategory(category),
                            selectedColor: AppTheme.charcoal,
                            backgroundColor: AppTheme.surface,
                            side: BorderSide(
                              color: selected
                                  ? AppTheme.charcoal
                                  : AppTheme.border,
                            ),
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : AppTheme.inkPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            showCheckmark: false,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (filtered.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 36,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.search_off,
                            size: 44,
                            color: AppTheme.inkSecondary,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Menu tidak ditemukan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.inkPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Coba kata kunci lain atau tampilkan semua menu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppTheme.inkSecondary),
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton(
                            onPressed: controller.resetFilters,
                            child: const Text('Reset Filter'),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filtered.map((makanan) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _FoodMenuCard(
                          makanan: makanan,
                          keranjangController: keranjangController,
                        ),
                      );
                    }),
                ],
              );
            }),
          ),
          Obx(() {
            final count = keranjangController.totalItem;
            if (count == 0) return const SizedBox.shrink();
            return Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppTheme.surface,
                border: Border(top: BorderSide(color: AppTheme.border)),
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accent,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => Get.toNamed(Routes.keranjang),
                    child: Row(
                      children: [
                        const Icon(Icons.shopping_bag_outlined, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          '$count item di keranjang',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        Text(
                          formatRupiah(keranjangController.subtotal),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _FoodMenuCard extends StatelessWidget {
  final MakananModel makanan;
  final KeranjangController keranjangController;

  const _FoodMenuCard({
    required this.makanan,
    required this.keranjangController,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Get.toNamed(
            Routes.detailMakanan,
            arguments: {
              'namaMakanan': makanan.namaMakanan,
              'hargaMakanan': makanan.hargaMakanan,
              'gambarMakanan': makanan.gambarMakanan,
              'deskripsi': makanan.deskripsi,
            },
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'food_${makanan.namaMakanan}',
                child: FoodImage(
                  imagePath: makanan.gambarMakanan,
                  width: 96,
                  height: 96,
                  borderRadius: 12,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      makanan.kategori.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.accent,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      makanan.namaMakanan,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.inkPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      makanan.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: AppTheme.inkSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          formatRupiah(makanan.hargaMakanan),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.success,
                          ),
                        ),
                        const Spacer(),
                        Obx(() {
                          final index = keranjangController.items.indexWhere(
                            (item) =>
                                item.makanan.namaMakanan == makanan.namaMakanan,
                          );
                          if (index == -1) {
                            return SizedBox(
                              height: 44,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  minimumSize: const Size(44, 44),
                                ),
                                onPressed: () {
                                  keranjangController.tambahItem(makanan);
                                  Get.snackbar(
                                    'Ditambahkan',
                                    '${makanan.namaMakanan} masuk ke keranjang',
                                    snackPosition: SnackPosition.BOTTOM,
                                    duration: const Duration(seconds: 2),
                                  );
                                },
                                icon: const Icon(Icons.add, size: 18),
                                label: const Text('Tambah'),
                              ),
                            );
                          }

                          final qty = keranjangController.items[index].jumlah;
                          return Container(
                            decoration: BoxDecoration(
                              color: AppTheme.surfaceWarm,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Kurangi ${makanan.namaMakanan}',
                                  constraints: const BoxConstraints(
                                    minWidth: 44,
                                    minHeight: 44,
                                  ),
                                  onPressed: () =>
                                      keranjangController.kurangiJumlah(index),
                                  icon: const Icon(Icons.remove, size: 18),
                                ),
                                Text(
                                  '$qty',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Tambah ${makanan.namaMakanan}',
                                  constraints: const BoxConstraints(
                                    minWidth: 44,
                                    minHeight: 44,
                                  ),
                                  onPressed: () =>
                                      keranjangController.tambahJumlah(index),
                                  icon: const Icon(Icons.add, size: 18),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}