import 'package:dafi_23/models/keranjang_model.dart';
import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:get/get.dart';

/// Manages shopping cart items, quantities, and price calculations.
class KeranjangController extends GetxController {
  final RxList<KeranjangItemModel> items = <KeranjangItemModel>[].obs;

  /// Returns the registered [KeranjangController] or registers a permanent one.
  static KeranjangController get to {
    if (Get.isRegistered<KeranjangController>()) {
      return Get.find<KeranjangController>();
    }
    return Get.put(KeranjangController(), permanent: true);
  }

  /// Adds [makanan] to the cart or increments its quantity if already present.
  void tambahItem(MakananModel makanan, {int jumlah = 1}) {
    final index = items.indexWhere(
      (item) => item.makanan.namaMakanan == makanan.namaMakanan,
    );
    if (index != -1) {
      items[index].jumlah += jumlah;
      items.refresh();
    } else {
      items.add(KeranjangItemModel(makanan: makanan, jumlah: jumlah));
    }
  }

  /// Increments the quantity of the cart item at [index].
  void tambahJumlah(int index) {
    if (index < 0 || index >= items.length) return;
    items[index].jumlah++;
    items.refresh();
  }

  /// Decrements the quantity of the cart item at [index], removing it if 1.
  void kurangiJumlah(int index) {
    if (index < 0 || index >= items.length) return;
    if (items[index].jumlah > 1) {
      items[index].jumlah--;
      items.refresh();
    } else {
      items.removeAt(index);
    }
  }

  /// Removes the cart item at [index].
  void hapusItem(int index) {
    if (index < 0 || index >= items.length) return;
    items.removeAt(index);
  }

  /// Clears all items from the cart.
  void kosongkanKeranjang() {
    items.clear();
  }

  /// Total number of individual items in the cart.
  int get totalItem => items.fold(0, (sum, item) => sum + item.jumlah);

  /// Sum of all item subtotals before discount and tax.
  double get subtotal => items.fold(0.0, (sum, item) => sum + item.subtotal);

  /// Discount percentage based on [subtotal] tiers:
  /// - < Rp 50.000: 0%
  /// - Rp 50.000 - Rp 99.999: 10%
  /// - >= Rp 100.000: 20%
  int get diskonPersen {
    if (subtotal >= 100000) return 20;
    if (subtotal >= 50000) return 10;
    return 0;
  }

  /// Discount amount in Rupiah calculated from [subtotal] and [diskonPersen].
  double get nominalDiskon => subtotal * (diskonPersen / 100);

  /// Subtotal after applying [nominalDiskon].
  double get subtotalSetelahDiskon => subtotal - nominalDiskon;

  /// 5% PPN tax calculated from [subtotalSetelahDiskon].
  double get ppn => subtotalSetelahDiskon * 0.05;

  /// Final payable amount including [ppn] after discount.
  double get totalBayar => subtotalSetelahDiskon + ppn;
}
