class ItemModel {
  final String nama;
  final String deskripsi;

  const ItemModel({required this.nama, required this.deskripsi});

  /// Dipakai saat mengirim data lewat `arguments`.
  Map<String, String> toMap() => {'nama': nama, 'deskripsi': deskripsi};
}