import 'package:dafi_23/controllers/keranjang_controller.dart';
import 'package:dafi_23/menus/home_page.dart';
import 'package:dafi_23/models/list_makanan_model.dart';
import 'package:dafi_23/pages/keranjang_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  final sampleFood = MakananModel(
    namaMakanan: 'Nasi Goreng Spesial',
    hargaMakanan: 25000,
    gambarMakanan: 'assets/images/nasi_goreng.jpg',
    deskripsi: 'Nasi goreng lezat',
  );

  final secondFood = MakananModel(
    namaMakanan: 'Es Teh Manis Jumbo',
    hargaMakanan: 8000,
    gambarMakanan: 'assets/images/es_teh_manis.jpg',
    deskripsi: 'Teh manis segar',
    kategori: 'Minuman',
  );

  setUp(() {
    Get.reset();
  });

  group('KeranjangController', () {
    test('adds items, merges duplicates, and applies 10% discount for 50k-99.999', () {
      final controller = KeranjangController.to;

      controller.tambahItem(sampleFood);
      controller.tambahItem(sampleFood, jumlah: 2);
      controller.tambahItem(secondFood);

      expect(controller.items.length, 2);
      expect(controller.totalItem, 4);
      expect(controller.subtotal, 83000);
      expect(controller.diskonPersen, 10);
      expect(controller.nominalDiskon, 8300);
      expect(controller.subtotalSetelahDiskon, 74700);
      expect(controller.ppn, 3735);
      expect(controller.totalBayar, 78435);
    });

    test('applies 0% below 50k and 20% at 100k or more', () {
      final controller = KeranjangController.to;

      // Rp 25.000 -> 0% discount
      controller.tambahItem(sampleFood);
      expect(controller.diskonPersen, 0);
      expect(controller.nominalDiskon, 0);
      expect(controller.ppn, 1250);
      expect(controller.totalBayar, 26250);

      // Rp 100.000 -> 20% discount
      controller.tambahItem(sampleFood, jumlah: 3);
      expect(controller.subtotal, 100000);
      expect(controller.diskonPersen, 20);
      expect(controller.nominalDiskon, 20000);
      expect(controller.subtotalSetelahDiskon, 80000);
      expect(controller.ppn, 4000);
      expect(controller.totalBayar, 84000);
    });

    test('increments, decrements, and removes items when quantity reaches 0', () {
      final controller = KeranjangController.to;
      controller.tambahItem(sampleFood);

      controller.tambahJumlah(0);
      expect(controller.items.first.jumlah, 2);

      controller.kurangiJumlah(0);
      expect(controller.items.first.jumlah, 1);

      controller.kurangiJumlah(0);
      expect(controller.items, isEmpty);
    });

    test('deletes individual item and clears cart', () {
      final controller = KeranjangController.to;
      controller.tambahItem(sampleFood);
      controller.tambahItem(secondFood);

      controller.hapusItem(0);
      expect(controller.items.length, 1);
      expect(controller.items.first.makanan.namaMakanan, 'Es Teh Manis Jumbo');

      controller.kosongkanKeranjang();
      expect(controller.items, isEmpty);
      expect(controller.totalItem, 0);
    });
  });

  group('KeranjangPage', () {
    testWidgets('renders empty state when cart has no items', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(home: KeranjangPage()),
      );

      expect(find.text('Keranjang masih kosong'), findsOneWidget);
      expect(find.text('Lihat Daftar Makanan'), findsOneWidget);
    });

    testWidgets('renders items, updates quantity, and opens checkout dialog', (tester) async {
      final controller = KeranjangController.to;
      controller.tambahItem(sampleFood, jumlah: 2);

      await tester.pumpWidget(
        GetMaterialApp(home: KeranjangPage()),
      );

      expect(find.text('Nasi Goreng Spesial'), findsOneWidget);
      expect(find.text('Rp 50.000'), findsNWidgets(2));
      expect(find.text('Subtotal'), findsOneWidget);
      expect(find.text('Diskon (10%)'), findsOneWidget);
      expect(find.text('-Rp 5.000'), findsOneWidget);
      expect(find.text('PPN (5%)'), findsOneWidget);
      expect(find.text('Total Bayar'), findsOneWidget);

      await tester.tap(find.byTooltip('Tambah jumlah'));
      await tester.pump();
      expect(controller.items.first.jumlah, 3);
      expect(find.text('Rp 75.000'), findsNWidgets(2));

      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();

      expect(find.text('Konfirmasi Checkout'), findsOneWidget);
      expect(find.text('Konfirmasi Bayar'), findsOneWidget);
    });
  });

  group('HomePage', () {
    testWidgets('filters menu by category and adds item to cart', (tester) async {
      await tester.pumpWidget(
        GetMaterialApp(home: HomePage()),
      );

      expect(find.text('Nasi Goreng Spesial'), findsOneWidget);

      await tester.tap(find.widgetWithText(ChoiceChip, 'Minuman'));
      await tester.pump();

      expect(find.text('Es Teh Manis Jumbo'), findsOneWidget);
      expect(find.text('Nasi Goreng Spesial'), findsNothing);

      await tester.tap(find.text('Tambah').first);
      await tester.pumpAndSettle(const Duration(seconds: 3));

      expect(KeranjangController.to.totalItem, 1);
      expect(find.text('1 item di keranjang'), findsOneWidget);
    });
  });
}
