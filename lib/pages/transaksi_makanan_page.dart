import 'package:dafi_23/components/cart_icon_button.dart';
import 'package:dafi_23/components/info_section.dart';
import 'package:dafi_23/components/price_text.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/controllers/transaksi_makanan_controller.dart';
import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailmakananPage extends StatelessWidget {
  DetailmakananPage({super.key});

  final controller = Get.put(DetailMakananController());
  final keranjangController = KeranjangController.to;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(controller.namaMakanan),
        actions: const [CartIconButton()],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Container(
            alignment: Alignment.center,
            child: Image.network(
              controller.gambarMakanan,
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    controller.namaMakanan,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Center(child: PriceText(price: controller.hargaMakanan)),
                const SizedBox(height: 16),
                InfoSection(title: "Deskripsi", content: controller.deskripsi),

                const SizedBox(height: 16),
                Text("Jumlah di beli", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Obx(
                  () => Row(
                    children: [
                      IconButton(
                        onPressed: controller.kurangi,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text(
                        '${controller.jumlah.value}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: controller.tambah,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 71, 71, 71),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    onPressed: controller.bayar,
                    child: const Text(
                      'Bayar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color.fromARGB(255, 71, 71, 71),
                      side: const BorderSide(
                        color: Color.fromARGB(255, 71, 71, 71),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(3),
                      ),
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
                        'Keranjang',
                        '${controller.jumlah.value}x ${controller.namaMakanan} ditambahkan ke keranjang',
                        snackPosition: SnackPosition.BOTTOM,
                        duration: const Duration(seconds: 2),
                      );
                    },
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text(
                      'Tambah ke Keranjang',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Obx(
                  () => controller.sudahBayar.value
                      ? InfoSection(
                          title: 'Rincian Pembayaran',
                          content:
                              'Subtotal = Rp ${controller.hasilSubtotal.value}\n'
                              'PPN (5%) = Rp ${controller.hasilPpn.value}\n'
                              'Total Bayar = Rp ${controller.hasilTotal.value}\n',
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),

          Padding(padding: EdgeInsets.all(16), child: Column()),
        ],
        ),
      ),
    );
  }
}
