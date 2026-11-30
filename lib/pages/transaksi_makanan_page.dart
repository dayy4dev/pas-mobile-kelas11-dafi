import 'package:dafi_23/components/cart_icon_button.dart';
import 'package:dafi_23/components/food_image.dart';
import 'package:dafi_23/components/price_text.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/controllers/transaksi_makanan_controller.dart';
import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:dafi_23/theme/app_theme.dart';
import 'package:dafi_23/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailmakananPage extends StatelessWidget {
  DetailmakananPage({super.key});

  final controller = Get.put(DetailMakananController());
  final keranjangController = KeranjangController.to;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(controller.namaMakanan),
        actions: const [CartIconButton()],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Hero(
              tag: 'food_${controller.namaMakanan}',
              child: FoodImage(
                imagePath: controller.gambarMakanan,
                width: double.infinity,
                height: 250,
                borderRadius: 0,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.namaMakanan,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.inkPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  PriceText(
                    price: controller.hargaMakanan,
                    fontSize: 20,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Deskripsi',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.inkPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          controller.deskripsi,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: AppTheme.inkSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Obx(
                      () => Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Jumlah Pesanan',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.inkPrimary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Subtotal: ${formatRupiah(controller.subtotal)}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.inkSecondary,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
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
                                  onPressed: controller.kurangi,
                                  icon: const Icon(Icons.remove),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: Text(
                                    '${controller.jumlah.value}',
                                    style: const TextStyle(
                                      fontSize: 16,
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
                                  onPressed: controller.tambah,
                                  icon: const Icon(Icons.add),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        final makanan = MakananModel(
                          namaMakanan: controller.namaMakanan,
                          hargaMakanan: controller.hargaMakanan,
                          gambarMakanan: controller.gambarMakanan,
                          deskripsi: controller.deskripsi,
                        );
                        keranjangController.tambahItem(
                          makanan,
                          jumlah: controller.jumlah.value,
                        );
                        Get.snackbar(
                          'Ditambahkan ke Keranjang',
                          '${controller.jumlah.value}x ${controller.namaMakanan}',
                          snackPosition: SnackPosition.BOTTOM,
                          duration: const Duration(seconds: 2),
                        );
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: const Text('Tambah ke Keranjang'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.charcoal,
                        side: const BorderSide(color: AppTheme.charcoal),
                      ),
                      onPressed: controller.bayar,
                      child: const Text('Bayar Langsung'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => controller.sudahBayar.value
                        ? Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.successSoft,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: AppTheme.success.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Rincian Pembayaran',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.inkPrimary,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _ReceiptLine(
                                  label: 'Subtotal',
                                  value: formatRupiah(
                                    controller.hasilSubtotal.value,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                _ReceiptLine(
                                  label: 'PPN (5%)',
                                  value: formatRupiah(
                                    controller.hasilPpn.value,
                                  ),
                                ),
                                const Divider(height: 16),
                                _ReceiptLine(
                                  label: 'Total Bayar',
                                  value: formatRupiah(
                                    controller.hasilTotal.value,
                                  ),
                                  isBold: true,
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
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

class _ReceiptLine extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _ReceiptLine({
    required this.label,
    required this.value,
    this.isBold = false,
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
        Text(value, style: style),
      ],
    );
  }
}
