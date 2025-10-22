CREATE SCHEMA IF NOT EXISTS SALAM AUTHORIZATION postgres;
CREATE TABLE IF NOT EXISTS SALAM.mahasiswas (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nim VARCHAR(10) NOT NULL,
  nama VARCHAR(120) NOT NULL,
  email VARCHAR(180) NOT NULL,
  angkatan SMALLINT NOT NULL,
  ipk NUMERIC(4,2) NOT NULL DEFAULT 0.00,
  status VARCHAR(10) NOT NULL DEFAULT 'AKTIF',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT uq_mhs_nim UNIQUE (nim),
  CONSTRAINT ck_nim_digits CHECK (nim ~ '^[0-9]{10}$'),
  CONSTRAINT ck_email_format CHECK (email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'),
  CONSTRAINT ck_angkatan_valid CHECK (angkatan BETWEEN 2019 AND 2035),
  CONSTRAINT ck_ipk_valid CHECK (ipk >= 0.00 AND ipk <= 4.00),
  CONSTRAINT ck_status_valid CHECK (status IN ('AKTIF','CUTI','LULUS','DROPOUT'))
);
CREATE UNIQUE INDEX IF NOT EXISTS uq_mahasiswas_email_nocase ON SALAM.mahasiswas (lower(email));
CREATE OR REPLACE FUNCTION SALAM.set_updated_at() RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at := NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;
DROP TRIGGER IF EXISTS trg_set_updated_at ON SALAM.mahasiswas;
CREATE TRIGGER trg_set_updated_at BEFORE UPDATE ON SALAM.mahasiswas FOR EACH ROW EXECUTE FUNCTION SALAM.set_updated_at();
INSERT INTO SALAM.mahasiswas (nim, nama, email, angkatan, ipk, status) VALUES
('1237050026','Idha','idha.hamidah@contoh.id',2024,3.93,'AKTIF'),
('1237050110','Rusydan','m.rusydan@contoh.id',2023,3.76,'CUTI');
