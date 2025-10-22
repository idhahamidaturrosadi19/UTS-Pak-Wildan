-- Jalankan manual dari psql atau Query Tool

-- CONSTRAINT tests (komentar satu per satu untuk lihat error)
-- INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk)
-- VALUES ('ABC','X','x@example.com',2024,3.0);

-- INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk)
-- VALUES ('1237050099','Dup','hilman@example.com',2024,3.1);

-- INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk)
-- VALUES ('1237050098','Bad IPK','bad@example.com',2017,4.5);

-- Role tests (pakai koneksi user sesuai password di 02_roles.sql)
-- backend_dev: CRUD
-- bi_dev: SELECT only (INSERT harus error)
-- data_engineer: CREATE/MODIFY/DROP + CRUD
