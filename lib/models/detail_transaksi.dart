class DetailTransaksi {
  final int? id;
  final int transaksiId;
  final int obatId;
  final int jumlah;
  final double hargaSatuan;
  final double subtotal;

  DetailTransaksi({
    this.id,
    required this.transaksiId,
    required this.obatId,
    required this.jumlah,
    required this.hargaSatuan,
    required this.subtotal,
  });

  factory DetailTransaksi.fromMap(Map<String, dynamic> map) {
    return DetailTransaksi(
      id: map['id'] as int?,
      transaksiId: map['transaksi_id'] as int,
      obatId: map['obat_id'] as int,
      jumlah: map['jumlah'] as int,
      hargaSatuan: (map['harga_satuan'] as num).toDouble(),
      subtotal: (map['subtotal'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'transaksi_id': transaksiId,
      'obat_id': obatId,
      'jumlah': jumlah,
      'harga_satuan': hargaSatuan,
      'subtotal': subtotal,
    };
  }
}
