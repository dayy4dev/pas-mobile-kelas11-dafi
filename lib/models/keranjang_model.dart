import 'package:dafi_23/models/list_makanan_model.dart';

/// Represents a single food item and its quantity inside the shopping cart.
class KeranjangItemModel {
  final MakananModel makanan;
  int jumlah;

  KeranjangItemModel({
    required this.makanan,
    this.jumlah = 1,
  });

  /// Total price for this cart item based on unit price and quantity.
  double get subtotal => makanan.hargaMakanan * jumlah;
}
