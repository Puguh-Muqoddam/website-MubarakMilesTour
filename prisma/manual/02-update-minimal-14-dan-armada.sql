-- =============================================================================
-- Mubarak Miles Tour — Migrasi Inkremental Supabase (SQL Editor)
-- Pembaruan: Batas minimal peserta 14 jamaah (14–45) & penyesuaian FAQ
-- pemetaan armada dinamis (HiAce Premio / Elf Long / Bus Pariwisata).
-- =============================================================================

BEGIN;

UPDATE "Package"
SET
  "minParticipants" = 14,
  "updatedAt" = now()
WHERE "id" = 'pkg_walisongo_3h2m' OR "slug" = 'ziarah-wali-songo-3h2m';

UPDATE "Package"
SET
  "minParticipants" = 14,
  "highlights" = ARRAY[
    'Jadwal Keberangkatan Bebas Pilih',
    'Titik Jemput Langsung di Lokasi Komunitas',
    'Rute & Destinasi Fleksibel Sesuai MOU',
    'Armada Menyesuaikan Jumlah Jamaah (14–45 Orang)'
  ],
  "updatedAt" = now()
WHERE "id" = 'pkg_custom_rombongan' OR "slug" = 'custom-rombongan-komunitas';

UPDATE "Faq"
SET
  "answer" = 'Rentang pemesanan minimal 14 dan maksimal 45 jamaah per rombongan dengan penyesuaian armada: 14 jamaah (1 Toyota HiAce Premio), 15–19 jamaah (1 Isuzu Elf Long), 20–28 jamaah (2 Toyota HiAce Premio), 29–39 jamaah (2 Isuzu Elf Long), dan 40–45 jamaah (1 Bus Pariwisata Eksekutif).',
  "updatedAt" = now()
WHERE "id" = 'faq_kapasitas';

COMMIT;

-- Verifikasi hasil pembaruan:
SELECT "id", "minParticipants", "maxParticipants" FROM "Package" ORDER BY "sortOrder";
