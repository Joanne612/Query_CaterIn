-- ============================================================
--  DDL - INDEXES
-- ============================================================
 
CREATE INDEX idx_pesanan_pelanggan    ON pesanan (id_pelanggan);
CREATE INDEX idx_pesanan_menu         ON pesanan (id_menu);
CREATE INDEX idx_menu_umkm            ON menu (id_umkm);
CREATE INDEX idx_preferensi_pelanggan ON preferensi (id_pelanggan);
 
 
-- ============================================================
--  DML - INSERT DATA SAMPLE
-- ============================================================
 
-- Admin
INSERT INTO admin VALUES ('ADM001', 'Superadmin', 'admin@caterin.id', 'hashed_admin123');
INSERT INTO admin VALUES ('ADM002', 'Admin Dua',  'admin2@caterin.id','hashed_admin456');
 
-- UMKM
INSERT INTO umkm VALUES ('U001', 'Dapur Sehat Bu Rina', 'PML001', 'Rina Hartati', 'Jl. Sudirman No. 12, Bandung', 4.80, '081234567890', '1234567890123456');
INSERT INTO umkm VALUES ('U002', 'Katering Pak Budi',   'PML002', 'Budi Santoso', 'Jl. Merdeka No. 5, Bandung',   4.50, '085678901234', '9876543210987654');
INSERT INTO umkm VALUES ('U003', 'Masakan Ibu Sari',    'PML003', 'Sari Dewi',    'Jl. Diponegoro No. 8, Cimahi', 4.30, '087890123456', '1122334455667788');
 
-- Pelanggan
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, email_pelanggan, kata_sandi, alamat_pelanggan, no_telepon)
VALUES ('PL001', 'Andi Saputra',  'andi@email.com',  'hashed_pw1', 'Jl. Kenanga No. 3, Bandung',  '081111111111');
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, email_pelanggan, kata_sandi, alamat_pelanggan, no_telepon)
VALUES ('PL002', 'Budi Prakoso',  'budi@email.com',  'hashed_pw2', 'Jl. Melati No. 7, Bandung',   '082222222222');
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, email_pelanggan, kata_sandi, alamat_pelanggan, no_telepon)
VALUES ('PL003', 'Citra Lestari', 'citra@email.com', 'hashed_pw3', 'Jl. Mawar No. 15, Cimahi',    '083333333333');
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, email_pelanggan, kata_sandi, alamat_pelanggan, no_telepon)
VALUES ('PL004', 'Dina Rahma',    'dina@email.com',  'hashed_pw4', 'Jl. Anggrek No. 22, Bandung', '084444444444');
 
-- Preferensi
INSERT INTO preferensi VALUES ('PR001', 'PL001', 'halal',        'kacang',   2000);
INSERT INTO preferensi VALUES ('PR002', 'PL002', 'vegetarian',   'susu',     1800);
INSERT INTO preferensi VALUES ('PR003', 'PL003', 'halal',        NULL,       1500);
INSERT INTO preferensi VALUES ('PR004', 'PL004', 'rendah garam', 'seafood',  1700);
 
-- Menu
INSERT INTO menu VALUES ('M001', 'U001', 'Nasi Ayam Bakar',   'makanan utama', 25000, 'Nasi putih dengan ayam bakar bumbu kecap tanpa kacang',      50);
INSERT INTO menu VALUES ('M002', 'U001', 'Gado-gado',          'makanan utama', 18000, 'Sayuran segar dengan bumbu kacang dan lontong',              30);
INSERT INTO menu VALUES ('M003', 'U002', 'Nasi Uduk Komplit',  'makanan utama', 22000, 'Nasi uduk dengan ayam goreng dan tempe tanpa susu',          40);
INSERT INTO menu VALUES ('M004', 'U002', 'Sayur Bayam Bening', 'sayuran',       10000, 'Sayur bayam bening rendah garam dan kalori',                 60);
INSERT INTO menu VALUES ('M005', 'U003', 'Capcay Kuah',        'sayuran',       15000, 'Capcay sayuran segar tanpa seafood dengan bumbu ringan',     35);
INSERT INTO menu VALUES ('M006', 'U003', 'Tempe Orek',         'lauk',           8000, 'Tempe orek manis pedas halal',                               70);
INSERT INTO menu VALUES ('M007', 'U001', 'Es Teh Manis',       'minuman',        5000, 'Es teh manis segar tanpa susu',                             100);
INSERT INTO menu VALUES ('M008', 'U002', 'Jus Alpukat',        'minuman',       12000, 'Jus alpukat segar menggunakan susu sapi',                    25);
 
-- Nutrisi
INSERT INTO nutrisi VALUES ('N001', 'M001', 450, 60, 30, 12);
INSERT INTO nutrisi VALUES ('N002', 'M002', 320, 40, 12,  8);
INSERT INTO nutrisi VALUES ('N003', 'M003', 420, 58, 28, 10);
INSERT INTO nutrisi VALUES ('N004', 'M004',  80, 10,  4,  1);
INSERT INTO nutrisi VALUES ('N005', 'M005', 150, 20,  6,  4);
INSERT INTO nutrisi VALUES ('N006', 'M006', 180, 15, 12,  8);
INSERT INTO nutrisi VALUES ('N007', 'M007',  90, 22,  0,  0);
INSERT INTO nutrisi VALUES ('N008', 'M008', 200, 18,  4, 12);
 
-- Pesanan (id_pembayaran diisi NULL dulu, diupdate setelah pembayaran dibuat)
INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
VALUES ('PS001', 'PL001', 'M001', CURRENT_TIMESTAMP, 50000, 'selesai');
INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
VALUES ('PS002', 'PL002', 'M003', CURRENT_TIMESTAMP, 22000, 'diproses');
INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
VALUES ('PS003', 'PL003', 'M005', CURRENT_TIMESTAMP, 30000, 'menunggu');
INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
VALUES ('PS004', 'PL004', 'M001', CURRENT_TIMESTAMP, 25000, 'dibatalkan');
INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
VALUES ('PS005', 'PL001', 'M004', CURRENT_TIMESTAMP, 10000, 'diproses');
 
-- Pembayaran (FK ke pesanan)
INSERT INTO pembayaran VALUES ('PB001', 'PS001', 'transfer bank', 'berhasil', CURRENT_TIMESTAMP, 50000);
INSERT INTO pembayaran VALUES ('PB002', 'PS002', 'e-wallet',      'berhasil', CURRENT_TIMESTAMP, 22000);
INSERT INTO pembayaran VALUES ('PB003', 'PS003', 'COD',           'menunggu', NULL,              30000);
INSERT INTO pembayaran VALUES ('PB004', 'PS004', 'transfer bank', 'gagal',    CURRENT_TIMESTAMP, 25000);
INSERT INTO pembayaran VALUES ('PB005', 'PS005', 'e-wallet',      'berhasil', CURRENT_TIMESTAMP, 10000);
 
-- Update pesanan dengan id_pembayaran setelah pembayaran dibuat
UPDATE pesanan SET id_pembayaran = 'PB001' WHERE id_pesanan = 'PS001';
UPDATE pesanan SET id_pembayaran = 'PB002' WHERE id_pesanan = 'PS002';
UPDATE pesanan SET id_pembayaran = 'PB003' WHERE id_pesanan = 'PS003';
UPDATE pesanan SET id_pembayaran = 'PB004' WHERE id_pesanan = 'PS004';
UPDATE pesanan SET id_pembayaran = 'PB005' WHERE id_pesanan = 'PS005';
COMMIT;
 
-- Rekomendasi (FK ke pelanggan dan menu)
INSERT INTO rekomendasi VALUES ('RK001', 'PL001', 'M001', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK002', 'PL001', 'M004', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK003', 'PL001', 'M005', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK004', 'PL002', 'M001', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK005', 'PL002', 'M004', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK006', 'PL003', 'M001', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK007', 'PL003', 'M003', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK008', 'PL004', 'M005', CURRENT_TIMESTAMP);
INSERT INTO rekomendasi VALUES ('RK009', 'PL004', 'M006', CURRENT_TIMESTAMP);
 
-- Shift Operasional
INSERT INTO shift_operasional VALUES ('SH001', 'U001', 'pagi',  '07:00:00', '11:00:00');
INSERT INTO shift_operasional VALUES ('SH002', 'U001', 'siang', '11:00:00', '15:00:00');
INSERT INTO shift_operasional VALUES ('SH003', 'U002', 'pagi',  '06:30:00', '10:30:00');
INSERT INTO shift_operasional VALUES ('SH004', 'U002', 'malam', '17:00:00', '21:00:00');
INSERT INTO shift_operasional VALUES ('SH005', 'U003', 'siang', '11:00:00', '14:00:00');
 
-- Jadwal Pengiriman
INSERT INTO jadwal_pengiriman VALUES ('JP001', 'PS001', 'PL001', '12:00:00', 'siang', 'Senin');
INSERT INTO jadwal_pengiriman VALUES ('JP002', 'PS002', 'PL002', '07:30:00', 'pagi',  'Selasa');
INSERT INTO jadwal_pengiriman VALUES ('JP003', 'PS003', 'PL003', '12:30:00', 'siang', 'Rabu');
INSERT INTO jadwal_pengiriman VALUES ('JP004', 'PS005', 'PL001', '07:00:00', 'pagi',  'Jumat');
COMMIT;
 
 
-- ============================================================
--  VIEWS
-- ============================================================
 
-- View 1: Detail pesanan beserta data pelanggan dan UMKM
CREATE OR REPLACE VIEW view_detail_pesanan AS
SELECT
    p.id_pesanan,
    p.tgl_pemesanan,
    p.total_harga,
    p.status_pesanan,
    pl.id_pelanggan,
    pl.nama_pelanggan,
    pl.no_telepon,
    u.id_umkm,
    u.nama_umkm,
    pb.status_bayar,
    pb.metode,
    pb.tgl_bayar
FROM pesanan p
JOIN pelanggan pl  ON p.id_pelanggan   = pl.id_pelanggan
JOIN menu m        ON p.id_menu        = m.id_menu
JOIN umkm u        ON m.id_umkm        = u.id_umkm
LEFT JOIN pembayaran pb ON p.id_pembayaran = pb.id_pembayaran;
 
-- View 2: Menu beserta informasi nutrisi dan UMKM penyedia
CREATE OR REPLACE VIEW view_menu_nutrisi AS
SELECT
    m.id_menu,
    m.nama_menu,
    m.kategori,
    m.harga,
    m.stok,
    u.id_umkm,
    u.nama_umkm,
    n.kalori,
    n.karbohidrat,
    n.protein,
    n.lemak
FROM menu m
JOIN umkm u         ON m.id_umkm  = u.id_umkm
LEFT JOIN nutrisi n ON m.id_menu  = n.id_menu;
 
-- View 3: Rekapitulasi rating dan jumlah menu tiap UMKM
CREATE OR REPLACE VIEW view_rekap_umkm AS
SELECT
    u.id_umkm,
    u.nama_umkm,
    u.rating,
    COUNT(m.id_menu) AS jumlah_menu,
    u.kontak,
    u.alamat_umkm
FROM umkm u
LEFT JOIN menu m ON u.id_umkm = m.id_umkm
GROUP BY u.id_umkm, u.nama_umkm, u.rating, u.kontak, u.alamat_umkm;
 
-- View 4: Preferensi pelanggan untuk kebutuhan rekomendasi menu
CREATE OR REPLACE VIEW view_preferensi_pelanggan AS
SELECT
    pl.id_pelanggan,
    pl.nama_pelanggan,
    pr.jenis_pantangan,
    pr.alergi,
    pr.kalori AS target_kalori
FROM pelanggan pl
JOIN preferensi pr ON pl.id_pelanggan = pr.id_pelanggan;
 
-- View 5: Riwayat pembayaran lengkap dengan status pesanan
CREATE OR REPLACE VIEW view_riwayat_pembayaran AS
SELECT
    pb.id_pembayaran,
    pb.metode,
    pb.status_bayar,
    pb.jumlah_bayar,
    pb.tgl_bayar,
    p.id_pesanan,
    p.status_pesanan,
    pl.nama_pelanggan
FROM pembayaran pb
JOIN pesanan p    ON pb.id_pesanan    = p.id_pesanan
JOIN pelanggan pl ON p.id_pelanggan  = pl.id_pelanggan;
 
 
-- ============================================================
--  FUNCTIONS
-- ============================================================
 
-- Function 1: Total kalori sebuah pesanan
CREATE OR REPLACE FUNCTION fn_total_kalori_pesanan(p_id_pesanan IN VARCHAR2)
RETURN INTEGER IS
    total_kalori INTEGER;
BEGIN
    SELECT NVL(SUM(n.kalori), 0)
    INTO total_kalori
    FROM pesanan p
    JOIN nutrisi n ON p.id_menu = n.id_menu
    WHERE p.id_pesanan = p_id_pesanan;
    RETURN total_kalori;
END;
/
 
-- Function 2: Cek apakah menu aman dari alergen pelanggan
--   Mengembalikan 1 = AMAN, 0 = mengandung alergen/pantangan
CREATE OR REPLACE FUNCTION fn_cek_menu_aman(
    p_id_pelanggan IN VARCHAR2,
    p_id_menu      IN VARCHAR2
) RETURN NUMBER IS
    jumlah_konflik INTEGER;
BEGIN
    SELECT COUNT(*)
    INTO jumlah_konflik
    FROM preferensi pr
    JOIN menu m ON m.id_menu = p_id_menu
    WHERE pr.id_pelanggan = p_id_pelanggan
      AND (
            LOWER(m.deskripsi) LIKE '%' || LOWER(pr.alergi) || '%'
            OR LOWER(m.deskripsi) LIKE '%' || LOWER(pr.jenis_pantangan) || '%'
          );
    IF jumlah_konflik > 0 THEN
        RETURN 0;
    ELSE
        RETURN 1;
    END IF;
END;
/
 
-- Function 3: Generate ID otomatis dengan format prefix+nomor urut 3 digit
CREATE OR REPLACE FUNCTION fn_generate_id(
    p_prefix      IN VARCHAR2,
    p_table_name  IN VARCHAR2,
    p_column_name IN VARCHAR2
) RETURN VARCHAR2 IS
    next_number INTEGER := 1;
    new_id      VARCHAR2(10);
    max_val     VARCHAR2(10);
BEGIN
    EXECUTE IMMEDIATE
        'SELECT MAX(' || p_column_name || ') FROM ' || p_table_name
    INTO max_val;
 
    IF max_val IS NOT NULL THEN
        next_number := TO_NUMBER(SUBSTR(max_val, LENGTH(p_prefix) + 1)) + 1;
    END IF;
 
    new_id := p_prefix || LPAD(TO_CHAR(next_number), 3, '0');
    RETURN new_id;
END;
/
 
 
-- ============================================================
--  STORED PROCEDURES
-- ============================================================
 
-- Procedure 1: Membuat pesanan baru beserta update stok menu
CREATE OR REPLACE PROCEDURE sp_buat_pesanan(
    p_id_pesanan   IN VARCHAR2,
    p_id_pelanggan IN VARCHAR2,
    p_id_menu      IN VARCHAR2,
    p_jumlah       IN INTEGER
) AS
    v_harga  INTEGER;
    v_stok   INTEGER;
    v_umkm   VARCHAR2(10);
BEGIN
    SELECT harga, stok, id_umkm
    INTO v_harga, v_stok, v_umkm
    FROM menu
    WHERE id_menu = p_id_menu;
 
    IF v_stok < p_jumlah THEN
        RAISE_APPLICATION_ERROR(-20001, 'Stok menu tidak cukup untuk memenuhi pesanan');
    ELSE
        INSERT INTO pesanan (id_pesanan, id_pelanggan, id_menu, tgl_pemesanan, total_harga, status_pesanan)
        VALUES (p_id_pesanan, p_id_pelanggan, p_id_menu, CURRENT_TIMESTAMP,
                v_harga * p_jumlah, 'menunggu');
 
        UPDATE menu
        SET stok = stok - p_jumlah
        WHERE id_menu = p_id_menu;
 
        COMMIT;
    END IF;
END;
/
 
-- Procedure 2: Update status pembayaran dan otomatis update status pesanan
CREATE OR REPLACE PROCEDURE sp_konfirmasi_pembayaran(
    p_id_pembayaran IN VARCHAR2,
    p_status_baru   IN VARCHAR2
) AS
BEGIN
    UPDATE pembayaran
    SET status_bayar = p_status_baru,
        tgl_bayar    = CURRENT_TIMESTAMP
    WHERE id_pembayaran = p_id_pembayaran;
 
    IF p_status_baru = 'berhasil' THEN
        UPDATE pesanan
        SET status_pesanan = 'diproses'
        WHERE id_pembayaran = p_id_pembayaran;
    ELSIF p_status_baru = 'gagal' THEN
        UPDATE pesanan
        SET status_pesanan = 'dibatalkan'
        WHERE id_pembayaran = p_id_pembayaran;
    END IF;
 
    COMMIT;
END;
/
 
-- Procedure 3: Generate rekomendasi menu berdasarkan preferensi pelanggan
CREATE OR REPLACE PROCEDURE sp_generate_rekomendasi(
    p_id_pelanggan   IN VARCHAR2,
    p_id_rekomendasi IN VARCHAR2
) AS
    v_counter INTEGER := 0;
    v_rekom_id VARCHAR2(10);
BEGIN
    FOR rec IN (
        SELECT m.id_menu
        FROM menu m
        WHERE fn_cek_menu_aman(p_id_pelanggan, m.id_menu) = 1
          AND ROWNUM <= 5
    ) LOOP
        v_counter := v_counter + 1;
        v_rekom_id := p_id_rekomendasi || TO_CHAR(v_counter);
        INSERT INTO rekomendasi (id_rekomendasi, id_pelanggan, id_menu, tgl_generate)
        VALUES (v_rekom_id, p_id_pelanggan, rec.id_menu, CURRENT_TIMESTAMP);
    END LOOP;
 
    COMMIT;
END;
/
 
 
-- ============================================================
--  TRIGGERS
-- ============================================================
 
-- Trigger 1: Mencegah stok menu menjadi negatif
CREATE OR REPLACE TRIGGER trg_cek_stok_menu
BEFORE UPDATE ON menu
FOR EACH ROW
BEGIN
    IF :NEW.stok < 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Stok menu tidak boleh kurang dari 0');
    END IF;
END;
/
 
-- Trigger 2: Otomatis isi tgl_daftar saat insert pelanggan baru
CREATE OR REPLACE TRIGGER trg_set_tgl_daftar
BEFORE INSERT ON pelanggan
FOR EACH ROW
BEGIN
    IF :NEW.tgl_daftar IS NULL THEN
        :NEW.tgl_daftar := CURRENT_TIMESTAMP;
    END IF;
END;
/
 
 
-- ============================================================
--  CONTOH PEMANGGILAN
-- ============================================================
 
-- Cek total kalori pesanan PS001
SELECT fn_total_kalori_pesanan('PS001') AS total_kalori FROM DUAL;
 
-- Cek apakah M002 aman untuk PL001 (alergi kacang) -> harap 0 karena gado-gado ada kacang
SELECT fn_cek_menu_aman('PL001', 'M002') AS menu_aman FROM DUAL;
 
-- Buat pesanan baru
EXEC sp_buat_pesanan('PS006', 'PL003', 'M006', 2);
 
-- Konfirmasi pembayaran PS003 menjadi berhasil
EXEC sp_konfirmasi_pembayaran('PB003', 'berhasil');
 
-- Generate rekomendasi untuk PL004
EXEC sp_generate_rekomendasi('PL004', 'RK10');
 
-- Query semua view
SELECT * FROM view_detail_pesanan;
SELECT * FROM view_menu_nutrisi;
SELECT * FROM view_rekap_umkm;
SELECT * FROM view_preferensi_pelanggan;
SELECT * FROM view_riwayat_pembayaran;