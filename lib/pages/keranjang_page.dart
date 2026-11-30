import 'package:dafi_23/components/custom_appbar.dart';
import 'package:dafi_23/components/food_image.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/models/keranjang_model.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:dafi_23/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Displays all items added to the shopping cart along with quantity controls and checkout.
class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final KeranjangController controller = KeranjangController.to;

  void _showCheckoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Konfirmasi Checkout',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DialogLine(label: 'Total Item', value: '${controller.totalItem}'),
            const SizedBox(height: 6),
            _DialogLine(
              label: 'Subtotal',
              value: formatRupiah(controller.subtotal),
            ),
            const SizedBox(height: 4),
            _DialogLine(
              label: 'Diskon (${controller.diskonPersen}%)',
              value: '-${formatRupiah(controller.nominalDiskon)}',
              valueColor: controller.diskonPersen > 0 ? AppTheme.success : null,
            ),
            const SizedBox(height: 4),
            _DialogLine(
              label: 'PPN (5%)',
              value: formatRupiah(controller.ppn),
            ),
            const Divider(height: 20),
            _DialogLine(
              label: 'Total Bayar',
              value: formatRupiah(controller.totalBayar),
              isBold: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accent,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final totalPaid = formatRupiah(controller.totalBayar);
              controller.kosongkanKeranjang();
              Get.back();
              Get.snackbar(
                'Pembayaran Berhasil',
                'Pesanan senilai $totalPaid sedang diproses.',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Konfirmasi Bayar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: CustomAppbar(
        title: 'Keranjang',
        actions: [
          Obx(
            () => controller.items.isNotEmpty
                ? IconButton(
                    tooltip: 'Kosongkan Keranjang',
                    icon: const Icon(Icons.delete_sweep_outlined),
                    onPressed: controller.kosongkanKeranjang,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceWarm,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 40,
                      color: AppTheme.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Keranjang masih kosong',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tambahkan makanan dari daftar menu untuk mulai memesan.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                      ),
                      onPressed: () => Get.back(),
                      child: const Text('Lihat Daftar Makanan'),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: controller.items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = controller.items[index];
                  return _CartItemCard(
                    item: item,
                    onIncrement: () => controller.tambahJumlah(index),
                    onDecrement: () => controller.kurangiJumlah(index),
                    onDelete: () => controller.hapusItem(index),
                  );
                },
              ),
            ),
            _CartSummaryPanel(
              rawSubtotal: controller.subtotal,
              subtotal: formatRupiah(controller.subtotal),
              diskonPersen: controller.diskonPersen,
              diskonValue: '-${formatRupiah(controller.nominalDiskon)}',
              ppn: formatRupiah(controller.ppn),
              totalBayar: formatRupiah(controller.totalBayar),
              onCheckout: () => _showCheckoutDialog(context),
            ),
          ],
        );
      }),
    );
  }
}

class _DialogLine extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  const _DialogLine({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
      color: AppTheme.inkPrimary,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style.copyWith(color: valueColor)),
      ],
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final KeranjangItemModel item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  const _CartItemCard({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodImage(
              imagePath: item.makanan.gambarMakanan,
              width: 76,
              height: 76,
              borderRadius: 12,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.makanan.namaMakanan,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.inkPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Hapus item',
                        constraints: const BoxConstraints(
                          minWidth: 44,
                          minHeight: 44,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: onDelete,
                        icon: Icon(
                          Icons.delete_outline,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    formatRupiah(item.makanan.hargaMakanan),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceWarm,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Kurangi jumlah',
                              constraints: const BoxConstraints(
                                minWidth: 44,
                                minHeight: 44,
                              ),
                              onPressed: onDecrement,
                              icon: const Icon(Icons.remove, size: 18),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Text(
                                '${item.jumlah}',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Tambah jumlah',
                              constraints: const BoxConstraints(
                                minWidth: 44,
                                minHeight: 44,
                              ),
                              onPressed: onIncrement,
                              icon: const Icon(Icons.add, size: 18),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        formatRupiah(item.subtotal),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.inkPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartSummaryPanel extends StatelessWidget {
  final double rawSubtotal;
  final String subtotal;
  final int diskonPersen;
  final String diskonValue;
  final String ppn;
  final String totalBayar;
  final VoidCallback onCheckout;

  const _CartSummaryPanel({
    required this.rawSubtotal,
    required this.subtotal,
    required this.diskonPersen,
    required this.diskonValue,
    required this.ppn,
    required this.totalBayar,
    required this.onCheckout,
  });

  String _tierMessage() {
    if (rawSubtotal < 50000) {
      final kurang = formatRupiah(50000 - rawSubtotal);
      return 'Tambah $kurang lagi untuk dapat diskon 10%';
    }
    if (rawSubtotal < 100000) {
      final kurang = formatRupiah(100000 - rawSubtotal);
      return 'Diskon 10% aktif! Tambah $kurang lagi untuk diskon 20%';
    }
    return 'Diskon maksimal 20% sudah aktif';
  }

  double _tierProgress() {
    if (rawSubtotal >= 100000) return 1.0;
    if (rawSubtotal < 50000) return (rawSubtotal / 50000).clamp(0.0, 1.0);
    return (rawSubtotal / 100000).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    final bool hasDiscount = diskonPersen > 0;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: hasDiscount ? AppTheme.successSoft : AppTheme.surfaceWarm,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tierMessage(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: hasDiscount ? AppTheme.success : AppTheme.inkPrimary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _tierProgress(),
                      minHeight: 6,
                      backgroundColor: Colors.white,
                      color: hasDiscount ? AppTheme.success : AppTheme.accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Diskon: Rp 50.000 - Rp 99.999 (10%), >= Rp 100.000 (20%)',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.inkSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _SummaryRow(label: 'Subtotal', value: subtotal),
            const SizedBox(height: 4),
            _SummaryRow(
              label: 'Diskon ($diskonPersen%)',
              value: diskonValue,
              valueColor: hasDiscount ? AppTheme.success : null,
            ),
            const SizedBox(height: 4),
            _SummaryRow(label: 'PPN (5%)', value: ppn),
            const Divider(height: 16),
            _SummaryRow(label: 'Total Bayar', value: totalBayar, isBold: true),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: Colors.white,
                ),
                onPressed: onCheckout,
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
      color: AppTheme.inkPrimary,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(
          value,
          style: style.copyWith(color: valueColor),
        ),
      ],
    );
  }
}
