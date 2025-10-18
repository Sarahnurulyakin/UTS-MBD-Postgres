
create schema SALAM;

-- Buat Tabel
CREATE TABLE SALAM.mahasiswas (
    nim VARCHAR(10) PRIMARY KEY, 
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE, 
    angkatan INTEGER,
    IPK NUMERIC(3, 2) CHECK (ipk >= 0.00 AND ipk <= 4.00) 
);
-- 1. Tes Sukses: Memasukkan data valid (IPK)
INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk) 
VALUES ('1237050014', 'Sarah Nurul Yakin', 'sarahnuruly@mail.com', 2023, 3.81);

SELECT * FROM SALAM.mahasiswas;

-- 2. Tes Gagal (Bukti CHECK Constraint bekerja): 
-- Baris ini akan GAGAL karena IPK 4.01 melebihi batas 4.00.
-- Uncomment dan jalankan secara terpisah untuk melihat error:
-- INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk) 
-- VALUES ('1237050028', 'Salma', 'salma@mail.com', 2023, 4.01);

-- 4.a. User: backend_dev (Role: CRUD semua table)
-- Membuat user dengan password
CREATE ROLE backend_dev LOGIN PASSWORD 'backendpass'; 
-- Memberikan hak USAGE pada skema SALAM (wajib agar bisa mengakses objek di dalamnya)
GRANT USAGE ON SCHEMA SALAM TO backend_dev;
-- Memberikan hak CRUD pada tabel yang sudah ada
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;
-- Memberikan hak CRUD secara default untuk tabel yang akan dibuat di masa depan
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM 
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;


-- 4.b. User: bi_dev (Role: hanya read/select semua table/view)
-- Membuat user dengan password
CREATE ROLE bi_dev LOGIN PASSWORD 'bipass';
-- Memberikan hak USAGE pada skema SALAM
GRANT USAGE ON SCHEMA SALAM TO bi_dev;
-- Memberikan hak SELECT (READ) pada tabel yang sudah ada
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;
-- Memberikan hak SELECT (READ) secara default untuk tabel/view di masa depan
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM 
GRANT SELECT ON TABLES TO bi_dev;


-- 4.c. User: data_engineer (Role: CREATE, MODIFY, DROP semua objects, CRUD semua table)
-- Membuat user dengan password
CREATE ROLE data_engineer LOGIN PASSWORD 'depass';
-- Memberikan hak ALL pada skema (termasuk CREATE)
GRANT ALL ON SCHEMA SALAM TO data_engineer;
-- Memberikan hak ALL (CRUD dan DDL) pada tabel dan sequence yang sudah ada
GRANT ALL ON ALL TABLES IN SCHEMA SALAM TO data_engineer;
GRANT ALL ON ALL SEQUENCES IN SCHEMA SALAM TO data_engineer;
-- Memberikan hak ALL secara default untuk objek yang akan dibuat di masa depan
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM 
GRANT ALL ON TABLES TO data_engineer;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM 
GRANT ALL ON SEQUENCES TO data_engineer;