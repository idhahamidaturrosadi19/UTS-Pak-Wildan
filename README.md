# UTS: PostgreSQL + PGAdmin (Docker) — Idha Hamidaturrosadi (NIM 1237050026)

## Ports (berdasarkan NIM 026)
- PostgreSQL: 22026 (host) → 5432 (container)
- PGAdmin4 : 44026 (host) →   80 (container)

## Jalankan
```bash
cp .env.example .env
docker compose up -d
```
PGAdmin: buka http://localhost:44026 (email & password lihat `.env`)
Tambah server:
- Host: `postgres_IDHA_HAMIDATURROSADI`  (ini nama service Docker)
- Port: 5432
- DB: postgres
- User: postgres
- Pass: ifunggul
```

## Schema
- `SALAM.mahasiswas` dengan PK, UNIQUE (nim,email), CHECK (format nim 10 digit, ipk 0..4, angkatan 2018..2030)

## Roles
- `backend_dev` → CRUD semua table
- `bi_dev` → SELECT-only semua table/view
- `data_engineer` → CREATE/MODIFY/DROP objects + CRUD
