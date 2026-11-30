import 'package:dafi_23/components/cart_icon_button.dart';
import 'package:dafi_23/components/custom_appbar.dart';
import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dafi_23/routes.dart';
import 'package:dafi_23/controllers/list_makanan_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.put(ListMakananController());
  final keranjangController = KeranjangController.to;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: "List Makanan",
        actions: const [CartIconButton()],
      ),
      body: Container(
        margin: const EdgeInsets.all(16),
        // height: 200,
        child: Obx(
          () => ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: controller.listMakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.listMakanan[index];
              return SizedBox(
                width: 320,
                child: InkWell(
                onTap: () {
                  // pindah ke detail page
                  // menggunakan Get.to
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
                  child: Card(
                    elevation: 10,
                    child: Container(
                      margin: EdgeInsets.all(10),
                      child: ListTile(
                        leading: Image.network(makanan.gambarMakanan, width: 50, height: 50, fit: BoxFit.cover),
                        title: Text(
                          makanan.namaMakanan,
                          style: TextStyle(fontSize: 16),
                        ),
                        subtitle: Text(
                          "Rp. ${makanan.hargaMakanan}",
                          style: TextStyle(fontSize: 14),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Tambah ke Keranjang',
                              constraints: const BoxConstraints(
                                minWidth: 44,
                                minHeight: 44,
                              ),
                              icon: const Icon(Icons.add_shopping_cart),
                              onPressed: () {
                                keranjangController.tambahItem(makanan);
                                Get.snackbar(
                                  'Keranjang',
                                  '${makanan.namaMakanan} ditambahkan ke keranjang',
                                  snackPosition: SnackPosition.BOTTOM,
                                  duration: const Duration(seconds: 2),
                                );
                              },
                            ),
                            const Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}