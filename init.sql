-- Membuat skema
CREATE SCHEMA SALAM;

-- Membuat tabel prodi
CREATE TABLE SALAM.prodi (
    kode_prodi VARCHAR(4) PRIMARY KEY,
    nama_prodi VARCHAR(50) NOT NULL
);

-- Mengisi data prodi
INSERT INTO SALAM.prodi (kode_prodi, nama_prodi) VALUES
('IF', 'Teknik Informatika'),
('SI', 'Sistem Informasi');

-- Membuat tabel mahasiswas dengan Foreign Key ke tabel prodi
CREATE TABLE SALAM.mahasiswas (
    id SERIAL PRIMARY KEY,
    nim VARCHAR(10) UNIQUE,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE CHECK (email LIKE '%@kampus.com'),
    nilai INT CHECK (nilai >= 0 AND nilai <= 100),
    prodi_kode VARCHAR(4),
    CONSTRAINT fk_prodi
        FOREIGN KEY(prodi_kode) 
        REFERENCES SALAM.prodi(kode_prodi)
);

-- Mengisi data awal untuk tabel mahasiswas
INSERT INTO SALAM.mahasiswas (nim, nama, email, nilai, prodi_kode) VALUES 
('1237050041', 'Andi M. Mugni Pabilla', 'andi@kampus.com', 95, 'IF'),
('10102123', 'Budi Santoso', 'budi@kampus.com', 85, 'IF'),
('10102124', 'Ani Lestari', 'ani@kampus.com', 90, 'SI');