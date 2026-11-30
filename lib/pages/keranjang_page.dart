import 'package:dafi_23/components/custom_appbar.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/models/keranjang_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Displays all items added to the shopping cart along with quantity controls and checkout.
class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final KeranjangController controller = KeranjangController.to;

  String _formatRupiah(double value) {
    return 'Rp ${value.toStringAsFixed(0)}';
  }

  void _showCheckoutDialog(BuildContext context) {
    Get.dialog(
      AlertDialog(
        title: const Text('Konfirmasi Checkout'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Item: ${controller.totalItem}'),
            const SizedBox(height: 4),
            Text('Subtotal: ${_formatRupiah(controller.subtotal)}'),
            Text(
              'Diskon (${controller.diskonPersen}%): -${_formatRupiah(controller.nominalDiskon)}',
            ),
            Text('PPN (5%): ${_formatRupiah(controller.ppn)}'),
            const Divider(height: 16),
            Text(
              'Total Bayar: ${_formatRupiah(controller.totalBayar)}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
              backgroundColor: const Color.fromARGB(255, 71, 71, 71),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final totalPaid = _formatRupiah(controller.totalBayar);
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
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 72,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Keranjang masih kosong',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tambahkan makanan dari daftar menu untuk mulai memesan.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 71, 71, 71),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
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
                    formatRupiah: _formatRupiah,
                    onIncrement: () => controller.tambahJumlah(index),
                    onDecrement: () => controller.kurangiJumlah(index),
                    onDelete: () => controller.hapusItem(index),
                  );
                },
              ),
            ),
            _CartSummaryPanel(
              subtotal: _formatRupiah(controller.subtotal),
              diskonLabel: 'Diskon (${controller.diskonPersen}%)',
              diskonValue: '-${_formatRupiah(controller.nominalDiskon)}',
              hasDiscount: controller.diskonPersen > 0,
              ppn: _formatRupiah(controller.ppn),
              totalBayar: _formatRupiah(controller.totalBayar),
              onCheckout: () => _showCheckoutDialog(context),
            ),
          ],
        );
      }),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final KeranjangItemModel item;
  final String Function(double) formatRupiah;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  const _CartItemCard({
    required this.item,
    required this.formatRupiah,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.network(
                item.makanan.gambarMakanan,
                width: 64,
                height: 64,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 64,
                  height: 64,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.fastfood, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.makanan.namaMakanan,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatRupiah(item.makanan.hargaMakanan),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Kurangi jumlah',
                        constraints: const BoxConstraints(
                          minWidth: 44,
                          minHeight: 44,
                        ),
                        onPressed: onDecrement,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '${item.jumlah}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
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
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                      const Spacer(),
                      Text(
                        formatRupiah(item.subtotal),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Hapus item',
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline, color: Colors.red.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartSummaryPanel extends StatelessWidget {
  final String subtotal;
  final String diskonLabel;
  final String diskonValue;
  final bool hasDiscount;
  final String ppn;
  final String totalBayar;
  final VoidCallback onCheckout;

  const _CartSummaryPanel({
    required this.subtotal,
    required this.diskonLabel,
    required this.diskonValue,
    required this.hasDiscount,
    required this.ppn,
    required this.totalBayar,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Diskon: Rp 50.000 - Rp 99.999 (10%), >= Rp 100.000 (20%)',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 8),
            _SummaryRow(label: 'Subtotal', value: subtotal),
            const SizedBox(height: 4),
            _SummaryRow(
              label: diskonLabel,
              value: diskonValue,
              valueColor: hasDiscount ? Colors.green.shade800 : null,
            ),
            const SizedBox(height: 4),
            _SummaryRow(label: 'PPN (5%)', value: ppn),
            const Divider(height: 16),
            _SummaryRow(label: 'Total Bayar', value: totalBayar, isBold: true),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 71, 71, 71),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                onPressed: onCheckout,
                child: const Text(
                  'Checkout',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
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
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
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
