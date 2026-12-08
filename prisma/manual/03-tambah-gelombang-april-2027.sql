-- =============================================================================
-- Mubarak Miles Tour — Migrasi Inkremental Supabase (SQL Editor)
-- Pembaruan: Penambahan Gelombang Ketiga & Keempat di bulan April 2027
-- (Pekan ke-2: 12–14 April 2027 & Pekan ke-4: 26–28 April 2027, kuota 1 armada).
-- =============================================================================

BEGIN;

INSERT INTO "DepartureSlot" (
  "id","packageId","departDate","returnDate","label",
  "maxRombonganQuota","bookedRombonganCount","seatCapacityPerBus","sortOrder","updatedAt"
) VALUES
('slot_2027_04_12','pkg_walisongo_3h2m','2027-04-12','2027-04-14','Gelombang Ketiga: 12–14 April 2027',1,0,40,3,now()),
('slot_2027_04_26','pkg_walisongo_3h2m','2027-04-26','2027-04-28','Gelombang Keempat: 26–28 April 2027',1,0,40,4,now())
ON CONFLICT ("id") DO UPDATE SET
  "departDate" = EXCLUDED."departDate",
  "returnDate" = EXCLUDED."returnDate",
  "label" = EXCLUDED."label",
  "maxRombonganQuota" = GREATEST(1, "DepartureSlot"."bookedRombonganCount"),
  "seatCapacityPerBus" = EXCLUDED."seatCapacityPerBus",
  "sortOrder" = EXCLUDED."sortOrder",
  "isActive" = true,
  "updatedAt" = now();

COMMIT;

-- Verifikasi 4 gelombang keberangkatan:
SELECT "id", "label", "departDate", "returnDate", "maxRombonganQuota", "bookedRombonganCount"
FROM "DepartureSlot"
ORDER BY "sortOrder";
