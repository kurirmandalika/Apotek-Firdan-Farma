class Stok {
  final int? id;
  final int obatId;
  final String jenis;
  final int jumlah;
  final String? catatan;
  final String tanggal;

  Stok({
    this.id,
    required this.obatId,
    required this.jenis,
    required this.jumlah,
    this.catatan,
    required this.tanggal,
  });

  factory Stok.fromMap(Map<String, dynamic> map) {
    return Stok(
      id: map['id'] as int?,
      obatId: map['obat_id'] as int,
      jenis: map['jenis'] as String,
      jumlah: map['jumlah'] as int,
      catatan: map['catatan'] as String?,
      tanggal: map['tanggal'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'obat_id': obatId,
      'jenis': jenis,
      'jumlah': jumlah,
      'catatan': catatan,
      'tanggal': tanggal,
    };
  }
}
