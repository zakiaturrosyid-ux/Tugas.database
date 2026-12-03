-- Sistem peminjaman alat laboratorium
CREATE DATABASE IF NOT EXISTS peminjaman_lab
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE peminjaman_lab;

CREATE TABLE IF NOT EXISTS alat_laboratorium (
  id_alat INT AUTO_INCREMENT PRIMARY KEY,
  nama_alat VARCHAR(100) NOT NULL,
  kategori VARCHAR(60) NOT NULL
);

CREATE TABLE IF NOT EXISTS peminjaman (
  id_peminjaman INT AUTO_INCREMENT PRIMARY KEY,
  nama_peminjam VARCHAR(100) NOT NULL,
  kelas VARCHAR(30) NOT NULL,
  id_alat INT NOT NULL,
  jumlah INT NOT NULL DEFAULT 1,
  tanggal_pinjam DATE NOT NULL,
  tanggal_rencana_kembali DATE NOT NULL,
  tanggal_dikembalikan DATE NULL,
  FOREIGN KEY (id_alat) REFERENCES alat_laboratorium(id_alat)
);

INSERT IGNORE INTO alat_laboratorium (id_alat, nama_alat, kategori) VALUES
  (1, 'Mikroskop', 'Biologi'),
  (2, 'Gelas Ukur', 'Kimia'),
  (3, 'Neraca Digital', 'Fisika');

INSERT IGNORE INTO peminjaman
  (id_peminjaman, nama_peminjam, kelas, id_alat, jumlah, tanggal_pinjam, tanggal_rencana_kembali, tanggal_dikembalikan)
VALUES
  (1001, 'Siti', 'XI IPA 1', 1, 1, '2026-11-24', '2026-12-01', NULL),
  (1002, 'Budi', 'XI IPA 2', 2, 5, '2026-11-25', '2026-12-02', NULL),
  (1003, 'Dina', 'X IPA 1', 3, 1, '2026-11-20', '2026-11-27', '2026-11-26'),
  (1004, 'Rina', 'XII IPA 1', 3, 1, '2026-11-29', '2026-12-06', NULL);

CREATE OR REPLACE VIEW view_peminjaman_aktif AS
SELECT
  p.id_peminjaman,
  p.nama_peminjam,
  p.kelas,
  a.nama_alat,
  p.jumlah,
  p.tanggal_pinjam,
  p.tanggal_rencana_kembali
FROM peminjaman AS p
JOIN alat_laboratorium AS a ON a.id_alat = p.id_alat
WHERE p.tanggal_dikembalikan IS NULL;

SELECT *
FROM view_peminjaman_aktif
ORDER BY tanggal_pinjam, id_peminjaman;