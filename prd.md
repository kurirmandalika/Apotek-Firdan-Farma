# Product Requirements Document (PRD)

Project: Apotek Firdan Farma
Versi: 1.0
Tanggal: 2026-08-06
Penulis: Tim Produk

## 1. Ringkasan Eksekutif

Aplikasi "Apotek Firdan Farma" adalah aplikasi manajemen apotek berbasis Flutter yang membantu apotek skala kecil-menengah mengelola katalog obat, stok, supplier, transaksi penjualan, laporan, dan backup data. Aplikasi ditargetkan untuk perangkat Android dan Web, menyediakan antarmuka kasir sederhana, manajemen inventori, dan laporan untuk akuntansi dan pelaporan inventori.

## 2. Tujuan dan Sasaran

- Menyediakan sistem inventaris obat yang mudah digunakan.
- Mempermudah pencatatan transaksi penjualan dan penerimaan supplier.
- Menyediakan laporan stok, penjualan, dan laba/rugi sederhana.
- Menjamin keamanan akses (PIN) dan kemampuan backup/restore data.
- Mendukung operasi offline dasar (lokal DB) dengan opsi ekspor spreadsheet.

## 3. Ruang Lingkup

Fitur yang disertakan pada fase awal (MVP):

- Manajemen obat: tambah/edit/hapus obat, kategori.
- Manajemen stok: penambahan stok dari supplier, pengurangan saat transaksi.
- Transaksi penjualan: kasir, cetak ringkas/struk, simpan detail transaksi.
- Supplier: CRUD supplier dan pencatatan pembelian.
- Laporan: stok tersedia, laporan penjualan per periode, laporan transaksi.
- Autentikasi sederhana: PIN gate untuk akses aplikasi.
- Backup & Restore: ekspor/import data (lokal/file/spreadsheet).

Fitur di luar ruang lingkup MVP:

- Integrasi pembayaran gateway online.
- Multi-user sinkronisasi cloud real-time.
- Pembukuan akuntansi penuh (hanya ringkasan laporan saja).

## 4. Target Pengguna

- Pemilik apotek kecil sampai menengah.
- Kasir yang melakukan transaksi harian.
- Manajer inventori yang mengawasi stok dan pemesanan.
- Akuntan kecil yang memerlukan laporan penjualan dan stok.

## 5. Asumsi & Batasan

- Aplikasi berjalan pada perangkat Android (prioritas) dan Web.
- Data utama disimpan lokal (SQLite/room-equivalent via Flutter plugin).
- Pengguna menghadapi konektivitas internet terbatas; backup/ekspor diperlukan.
- Aplikasi harus tetap ringan dan mudah dipakai tanpa pelatihan intensif.

## 6. Istilah Glossary

- Obat: item yang dijual di apotek.
- Stok: jumlah fisik obat yang tersedia.
- Transaksi: penjualan yang mencatat detail item, qty, harga.
- Supplier: pemasok obat.

## 7. Fitur Utama (Rinci)

- Manajemen Obat
  - CRUD data obat: nama, kategori, harga jual, harga beli, kode, stok awal, satuan.
  - Pencarian dan filter berdasarkan kategori atau nama.
- Kategori Obat
  - CRUD kategori untuk mengelompokkan obat.
- Stok & Penerimaan
  - Pencatatan penerimaan barang dari supplier (qty, harga beli, tanggal).
  - Penyesuaian stok manual (stock opname).
- Transaksi Penjualan
  - Tambah item ke keranjang, hitung otomatis total dan pajak jika ada.
  - Simpan transaksi lengkap dengan `DetailTransaksi` (item-level).
  - Fungsi returan dan pembatalan transaksi (MVP: pembatalan sederhana).
- Supplier
  - CRUD supplier, informasi kontak dasar.
- Laporan & Export
  - Laporan stok (tersedia, minimum), laporan penjualan per hari/minggu/bulan.
  - Ekspor laporan ke CSV/Spreadsheet.
- Keamanan & Akses
  - PIN Gate (`pin_gate.dart`) untuk membuka aplikasi.
  - Pembatasan akses ke fitur sensitif (contoh: penghapusan data).
- Backup & Restore
  - Backup data lokal ke file; restore dari file.
  - Integrasi sederhana dengan `spreadsheet_service.dart` untuk ekspor.

## 8. User Stories (Contoh)

- Sebagai kasir, saya ingin menambahkan item ke transaksi sehingga saya bisa memproses penjualan.
- Sebagai manajer inventori, saya ingin mencatat penerimaan dari supplier sehingga stok diperbarui.
- Sebagai pemilik, saya ingin melihat laporan penjualan harian sehingga saya dapat memantau pendapatan.
- Sebagai pengguna, saya ingin melakukan backup data sehingga data aman bila perangkat rusak.

## 9. Alur Pengguna (High-level)

1. Buka aplikasi → Masuk lewat PIN.
2. Dashboard menampilkan ringkasan stok rendah dan omset hari ini.
3. Kasir memilih `Transaksi` → tambah obat ke keranjang → bayar → simpan transaksi.
4. Manajer menambahkan `Penerimaan` untuk supplier → stok terupdate.
5. Pemilik men-download laporan dan/atau melakukan backup data.

## 10. Model Data (Entitas Utama)

Berdasarkan kode di `lib/models`:

- `Obat` (id, nama, kode, kategoriId, hargaBeli, hargaJual, satuan, stok)
- `KategoriObat` (id, nama)
- `Supplier` (id, nama, kontak)
- `Stok` / `StokAdjustment` (id, obatId, qty, tipe, keterangan, tanggal)
- `Transaksi` (id, tanggal, total, metodePembayaran, list<DetailTransaksi>)
- `DetailTransaksi` (transaksiId, obatId, qty, hargaSatuan, subtotal)

Catatan: Pastikan skema basis data konsisten dengan `database_helper.dart`.

## 11. Arsitektur & Komponen

- Platform: Flutter (single codebase) — target Android & Web.
- Lapisan data: SQLite lokal melalui helper (`database_helper.dart`).
- Lapisan layanan: service classes di `lib/services/*_service.dart` (obat, stok, transaksi, backup, supplier, laporan).
- State management: saat ini menggunakan provider (`lib/providers/obat_provider.dart`) — pertahankan untuk konsistensi.
- UI: layar modular di `lib/screens/*` dan widget di `lib/widgets/*`.

## 12. Spesifikasi API Internal / Contract Layanan

- `ObatService`:
  - `List<Obat> getAll()`
  - `Obat getById(id)`
  - `insert/update/delete` methods
- `StokService`:
  - `adjustStock(obatId, qty, reason)`
  - `recordReceipt(supplierId, items)`
- `TransaksiService`:
  - `createTransaction(Transaksi t)`
  - `getTransactions(filter)`
- `BackupService`:
  - `exportToFile()`
  - `importFromFile(file)`
- `SpreadsheetService`:
  - `exportReport(reportType, params)`

(Implementasi actual lihat `lib/services/*.dart`)

## 13. Non-Functional Requirements

- Keamanan: PIN minimal 4 digit; enkripsi lokal sensitif jika memungkinkan.
- Ketersediaan: Fungsi dasar (transaksi, stok) harus dapat berjalan offline.
- Performa: Respon UI < 300ms untuk operasi CRUD sederhana.
- Skalabilitas: Mendukung katalog hingga ~10.000 item tanpa degradasi signifikan.
- Internasionalisasi: Bahasa utama Bahasa Indonesia; siap tambahan bahasa.
- Backup: Backup manual tersedia; ukuran file backup sebaiknya < 50MB untuk dataset kecil.

## 14. Acceptance Criteria (Kriteria Penerimaan)

- Bisa membuat, mengubah, menghapus obat dan kategori.
- Stok meningkat saat pencatatan penerimaan dan menurun saat transaksi.
- Transaksi tersimpan dengan detail item dan total yang sesuai.
- Laporan penjualan dan stok dapat dihasilkan untuk rentang tanggal.
- Pengguna dapat melakukan backup dan restore data berhasil.
- PIN Gate meminta PIN saat membuka aplikasi dan memblokir akses jika salah.

## 15. Roadmap & Milestones

- Milestone 1 (MVP) — 2 minggu
  - CRUD Obat, Kategori, Supplier
  - Transaksi penjualan dasar
  - Stok penerimaan dan penyesuaian
  - PIN Gate
- Milestone 2 — 2 minggu
  - Laporan dasar (penjualan, stok)
  - Export CSV / Spreadsheet
  - Backup & Restore
- Milestone 3 — 2 minggu
  - UX polish, search & filter, print struk sederhana
  - Bugfix & testing

## 16. Risiko & Mitigasi

- Risiko: Kehilangan data bila backup tidak berjalan.
  - Mitigasi: Validasi backup setelah ekspor, panduan restore, dan opsi ekspor manual.
- Risiko: Kesalahan input stok (human error).
  - Mitigasi: Batasi fitur hapus otomatis; tambahkan konfirmasi dan log audit perubahan stok.
- Risiko: Skalabilitas saat jumlah item besar.
  - Mitigasi: Pagination, index pada DB, dan optimisasi query.

## 17. KPI & Metrics

- Waktu rata-rata transaksi (goal: < 1 menit per transaksi).
- Jumlah transaksi per hari.
- Persentase stok yang mengalami selisih saat stock opname.
- Jumlah backup yang berhasil dibuat per minggu.

## 18. Testing & QA

- Unit tests untuk service utama (database operations, transaksi logic).
- Integration tests: skenario penuh (terima barang → transaksi → laporan).
- Manual QA: uji pada perangkat Android low-end dan browser Web.

## 19. Dokumentasi & Support

- README harus mencakup cara build untuk Android dan Web, serta panduan backup/restore.
- Panduan pengguna singkat di dalam aplikasinya (help screen).

## 20. Lampiran: Peta File Penting

- `lib/main.dart` — entry aplikasi.
- `lib/database/database_helper.dart` — skema DB.
- `lib/models/` — model entitas (Obat, Transaksi, Stok, Supplier, Kategori).
- `lib/services/` — logika bisnis dan operasi DB.
- `lib/providers/obat_provider.dart` — state management contoh.
- `lib/widgets/pin_gate.dart` — implementasi PIN gate.

---

Catatan: Dokumen PRD ini disusun berdasarkan struktur proyek yang ada pada repository. Jika Anda ingin penyesuaian (mis. menambahkan modul online sync, multi-user, atau integrasi POS printer), beri tahu saya agar saya perbarui PRD dan tambahkan spesifikasi teknis lebih rinci.
