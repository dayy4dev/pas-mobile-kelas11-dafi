import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ListMakananController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'Semua'.obs;

  final RxList<MakananModel> listMakanan = [
    MakananModel(
      namaMakanan: "Nasi Goreng Spesial",
      hargaMakanan: 25000,
      gambarMakanan: "assets/images/nasi_goreng.jpg",
      deskripsi:
          "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
      kategori: "Makanan",
    ),
    MakananModel(
      namaMakanan: "Ayam Bakar Madu",
      hargaMakanan: 30000,
      gambarMakanan: "assets/images/ayam_bakar.jpg",
      deskripsi:
          "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
      kategori: "Makanan",
    ),
    MakananModel(
      namaMakanan: "Sate Ayam Madura",
      hargaMakanan: 28000,
      gambarMakanan: "assets/images/sate_ayam.jpg",
      deskripsi:
          "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
      kategori: "Makanan",
    ),
    MakananModel(
      namaMakanan: "Mie Ayam Bakso",
      hargaMakanan: 20000,
      gambarMakanan: "assets/images/mie_ayam_bakso.jpg",
      deskripsi:
          "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
      kategori: "Makanan",
    ),
    MakananModel(
      namaMakanan: "Es Teh Manis Jumbo",
      hargaMakanan: 8000,
      gambarMakanan: "assets/images/es_teh_manis.jpg",
      deskripsi:
          "Minuman teh melati segar dengan gula asli dan es batu kristal.",
      kategori: "Minuman",
    ),
  ].obs;

  /// Menu items filtered by [selectedCategory] and [searchQuery].
  List<MakananModel> get filteredMakanan {
    final query = searchQuery.value.trim().toLowerCase();
    final category = selectedCategory.value;

    return listMakanan.where((item) {
      final matchesCategory =
          category == 'Semua' || item.kategori == category;
      final matchesQuery = query.isEmpty ||
          item.namaMakanan.toLowerCase().contains(query) ||
          item.deskripsi.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void setSearchQuery(String value) {
    searchQuery.value = value;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  void resetFilters() {
    clearSearch();
    selectedCategory.value = 'Semua';
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
