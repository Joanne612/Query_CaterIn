-- ============================================================
--  CATERIN DATABASE - DDL & DML
--  Oracle LiveSQL Compatible
--  Sesuai ERD Chen & Struktur Tabel (11 tabel)
-- ============================================================
 
-- ============================================================
--  DDL - CREATE TABLES
-- ============================================================
 
-- Tabel 1: Pelanggan
CREATE TABLE pelanggan (
    id_pelanggan     VARCHAR2(10)  PRIMARY KEY,
    nama_pelanggan   VARCHAR2(20)  NOT NULL,
    email_pelanggan  VARCHAR2(255) NOT NULL,
    kata_sandi       VARCHAR2(255) NOT NULL,
    alamat_pelanggan VARCHAR2(255),
    no_telepon       VARCHAR2(15),
    tgl_daftar       TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);
 
-- Tabel 2: UMKM
CREATE TABLE umkm (
    id_umkm        VARCHAR2(10)  PRIMARY KEY,
    nama_umkm      VARCHAR2(50)  NOT NULL,
    id_pemilik     VARCHAR2(10),
    nama_pemilik   VARCHAR2(20),
    alamat_umkm    VARCHAR2(255),
    rating         DECIMAL(3,2)  DEFAULT 0.00,
    kontak         VARCHAR2(15),
    nomor_rekening VARCHAR2(16)
);
 
-- Tabel 3: Admin
CREATE TABLE admin (
    id_admin         VARCHAR2(10)  PRIMARY KEY,
    nama_admin       VARCHAR2(20)  NOT NULL,
    email_admin      VARCHAR2(255) NOT NULL,
    kata_sandi_admin VARCHAR2(255) NOT NULL
);
 
-- Tabel 4: Preferensi
CREATE TABLE preferensi (
    id_preferensi   VARCHAR2(10) PRIMARY KEY,
    id_pelanggan    VARCHAR2(10) NOT NULL,
    jenis_pantangan VARCHAR2(20),
    alergi          VARCHAR2(20),
    kalori          INTEGER,
    CONSTRAINT fk_preferensi_pelanggan FOREIGN KEY (id_pelanggan)
        REFERENCES pelanggan(id_pelanggan)
);
 
-- Tabel 10: Menu (dibuat sebelum tabel yang FK ke menu)
CREATE TABLE menu (
    id_menu    VARCHAR2(10)  PRIMARY KEY,
    id_umkm    VARCHAR2(10)  NOT NULL,
    nama_menu  VARCHAR2(50)  NOT NULL,
    kategori   VARCHAR2(20),
    harga      INTEGER       NOT NULL,
    deskripsi  VARCHAR2(255),
    stok       INTEGER       DEFAULT 0,
    CONSTRAINT fk_menu_umkm FOREIGN KEY (id_umkm)
        REFERENCES umkm(id_umkm)
);
 
-- Tabel 11: Nutrisi
CREATE TABLE nutrisi (
    id_nutrisi  VARCHAR2(10) PRIMARY KEY,
    id_menu     VARCHAR2(10) NOT NULL,
    kalori      INTEGER,
    karbohidrat INTEGER,
    protein     INTEGER,
    lemak       INTEGER,
    CONSTRAINT fk_nutrisi_menu FOREIGN KEY (id_menu)
        REFERENCES menu(id_menu)
);
 
-- Tabel 6: Rekomendasi (FK ke menu)
CREATE TABLE rekomendasi (
    id_rekomendasi VARCHAR2(10) PRIMARY KEY,
    id_pelanggan   VARCHAR2(10) NOT NULL,
    id_menu        VARCHAR2(10) NOT NULL,
    tgl_generate   TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rekom_pelanggan FOREIGN KEY (id_pelanggan)
        REFERENCES pelanggan(id_pelanggan),
    CONSTRAINT fk_rekom_menu FOREIGN KEY (id_menu)
        REFERENCES menu(id_menu)
);
 
-- Tabel 7: Pesanan (FK ke pelanggan, menu)
CREATE TABLE pesanan (
    id_pesanan     VARCHAR2(10) PRIMARY KEY,
    id_pelanggan   VARCHAR2(10) NOT NULL,
    id_menu        VARCHAR2(10) NOT NULL,
    id_pembayaran  VARCHAR2(10),
    tgl_pemesanan  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP,
    total_harga    INTEGER      DEFAULT 0,
    status_pesanan VARCHAR2(20) DEFAULT 'menunggu',
    CONSTRAINT fk_pesanan_pelanggan FOREIGN KEY (id_pelanggan)
        REFERENCES pelanggan(id_pelanggan),
    CONSTRAINT fk_pesanan_menu FOREIGN KEY (id_menu)
        REFERENCES menu(id_menu)
);
 
-- Tabel 5: Pembayaran (FK ke pesanan)
CREATE TABLE pembayaran (
    id_pembayaran VARCHAR2(10)  PRIMARY KEY,
    id_pesanan    VARCHAR2(10)  NOT NULL,
    metode        VARCHAR2(20),
    status_bayar  VARCHAR2(20)  DEFAULT 'menunggu',
    tgl_bayar     TIMESTAMP,
    jumlah_bayar  INTEGER,
    CONSTRAINT fk_pembayaran_pesanan FOREIGN KEY (id_pesanan)
        REFERENCES pesanan(id_pesanan)
);
 
-- Tabel 8: Shift Operasional (FK ke umkm)
CREATE TABLE shift_operasional (
    id_shift   VARCHAR2(10) PRIMARY KEY,
    id_umkm    VARCHAR2(10) NOT NULL,
    nama_shift VARCHAR2(10),
    jam_buka   CHAR(8),
    jam_tutup  CHAR(8),
    CONSTRAINT fk_shift_umkm FOREIGN KEY (id_umkm)
        REFERENCES umkm(id_umkm)
);
 
-- Tabel 9: Jadwal Pengiriman (FK ke pesanan, pelanggan)
CREATE TABLE jadwal_pengiriman (
    id_jadwal    VARCHAR2(10) PRIMARY KEY,
    id_pesanan   VARCHAR2(10) NOT NULL,
    id_pelanggan VARCHAR2(10) NOT NULL,
    jam_kirim    CHAR(8),
    sesi_makan   VARCHAR2(10),
    hari         VARCHAR2(10),
    CONSTRAINT fk_jp_pesanan FOREIGN KEY (id_pesanan)
        REFERENCES pesanan(id_pesanan),
    CONSTRAINT fk_jp_pelanggan FOREIGN KEY (id_pelanggan)
        REFERENCES pelanggan(id_pelanggan)
);