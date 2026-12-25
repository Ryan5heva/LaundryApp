-- =====================================================================
-- Database: LaundryDB (SQLite)
-- Aplikasi LaundryApp membuat database dan tabel ini secara otomatis
-- saat pertama kali dijalankan. File ini disertakan sebagai dokumentasi
-- struktur tabel dan contoh data untuk keperluan pemeriksaan.
-- =====================================================================

DROP TABLE IF EXISTS laundry;

CREATE TABLE laundry (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    nama_pelanggan   TEXT    NOT NULL,
    nomor_telepon    TEXT    NOT NULL,
    jenis_laundry    TEXT    NOT NULL,
    berat            REAL    NOT NULL,
    harga_per_kg     INTEGER NOT NULL,
    total_harga      INTEGER NOT NULL,
    tanggal_masuk    TEXT    NOT NULL,   -- format dd/MM/yyyy
    tanggal_selesai  TEXT    NOT NULL,   -- format dd/MM/yyyy
    status           TEXT    NOT NULL,   -- Menunggu / Diproses / Selesai / Sudah Diambil
    catatan          TEXT
);

-- Contoh data
INSERT INTO laundry (nama_pelanggan, nomor_telepon, jenis_laundry, berat, harga_per_kg, total_harga, tanggal_masuk, tanggal_selesai, status, catatan) VALUES
('Budi Santoso',  '081234567801', 'Cuci Reguler', 3.5, 5000, 17500, '21/12/2026', '24/12/2026', 'Menunggu',     'Pisahkan pakaian putih'),
('Siti Aminah',   '081234567802', 'Cuci Express', 2.0, 8000, 16000, '21/12/2026', '22/12/2026', 'Diproses',     'Tanpa pewangi'),
('Andi Pratama',  '081234567803', 'Cuci Kering',  4.0, 6000, 24000, '20/12/2026', '22/12/2026', 'Selesai',      ''),
('Dewi Lestari',  '081234567804', 'Cuci Setrika', 1.5, 7000, 10500, '19/12/2026', '22/12/2026', 'Sudah Diambil', 'Lipat rapi'),
('Rizky Fauzan',  '081234567805', 'Cuci Reguler', 2.0, 5000, 10000, '21/12/2026', '24/12/2026', 'Menunggu',     '');
