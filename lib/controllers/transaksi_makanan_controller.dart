import 'package:get/get.dart';

class DetailMakananController extends GetxController {
  late String namaMakanan;
  late double hargaMakanan;
  late String gambarMakanan;
  late String deskripsi;

  final RxInt jumlah = 1.obs;
  final RxBool sudahBayar = false.obs;
  final RxDouble hasilSubtotal = 0.0.obs;
  final RxDouble hasilPpn = 0.0.obs;
  final RxDouble hasilTotal = 0.0.obs;
  
  @override
  void onInit() {
    super.onInit();
    final argument = Get.arguments;
    namaMakanan = argument['namaMakanan'];
    hargaMakanan = argument['hargaMakanan'];
    gambarMakanan = argument['gambarMakanan'];
    deskripsi = argument['deskripsi'];
  }

  void tambah() {
      jumlah.value++;
  }

  void kurangi() {
    if (jumlah.value > 1) {
      jumlah.value--;
    }
  }

  double get subtotal => hargaMakanan * jumlah.value;

  double get ppn => subtotal * 0.05;

  double get total => subtotal + ppn;

  /// Calculates and stores the payment summary when the Pay button is pressed.
  void bayar() {
    hasilSubtotal.value = subtotal;
    hasilPpn.value = ppn;
    hasilTotal.value = total;
    sudahBayar.value = true;
  }
}