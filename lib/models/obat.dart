import '../utils/app_constants.dart';

class Obat {
  final int? id;
  final String nama;
  final String kodeObat;
  final int kategoriId;
  final int? supplierId;
  final double hargaBeli;
  final double hargaJual;
  final int stokMinimal;
  final int stokTersedia;
  final String? deskripsi;
  final String? createdAt;
  final String? kategoriNama;

  Obat({
    this.id,
    required this.nama,
    required this.kodeObat,
    required this.kategoriId,
    this.supplierId,
    required this.hargaBeli,
    required this.hargaJual,
    this.stokMinimal = AppConstants.defaultStokMinimal,
    this.stokTersedia = 0,
    this.deskripsi,
    this.createdAt,
    this.kategoriNama,
  });

  factory Obat.fromMap(Map<String, dynamic> map) {
    return Obat(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kodeObat: map['kode_obat'] as String,
      kategoriId: map['kategori_id'] as int,
      supplierId: map['supplier_id'] as int?,
      hargaBeli: (map['harga_beli'] as num).toDouble(),
      hargaJual: (map['harga_jual'] as num).toDouble(),
      stokMinimal:
          map['stok_minimal'] as int? ?? AppConstants.defaultStokMinimal,
      stokTersedia: map['stok_tersedia'] as int? ?? 0,
      deskripsi: map['deskripsi'] as String?,
      createdAt: map['created_at'] as String?,
      kategoriNama: map['kategori_nama'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'kode_obat': kodeObat,
      'kategori_id': kategoriId,
      'supplier_id': supplierId,
      'harga_beli': hargaBeli,
      'harga_jual': hargaJual,
      'stok_minimal': stokMinimal,
      'stok_tersedia': stokTersedia,
      'deskripsi': deskripsi,
      'created_at': createdAt,
    };
  }
}
