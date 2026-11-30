class MakananModel {
  String namaMakanan;
  double hargaMakanan;
  String gambarMakanan;
  String deskripsi;
  String kategori;

  // Constructor for creating food or drink menu items.
  MakananModel({
    required this.namaMakanan,
    required this.hargaMakanan,
    required this.gambarMakanan,
    required this.deskripsi,
    this.kategori = 'Makanan',
  });
}