# Progres — Website Mubarak Miles Tour

## Status saat ini
Tahap: 7 (Hardening Keamanan, SEO JSON-LD, Sitemap/Robots, & Panduan Deployment Cloudflare Workers) — **SELESAI (Tahap 1 s.d. Tahap 7 Tuntas)** + **Laporan Akhir PPBI (`.docx`) & Skrip Video Pitching PPBI (`.docx`) Selesai** | Terakhir diperbarui: 2026-12-08
Seluruh tahapan pembangunan Website Mubarak Miles Tour (Tahap 1 s.d. Tahap 7) telah selesai dikerjakan dan diverifikasi menggunakan TypeScript (`strict`), ESLint, Vitest, serta `next build`. Rencana implementasi (`Kerjaan/implementationplan.md`) dan dokumen final Microsoft Word (`Kerjaan/LAPORAN AKHIR_MUBARAK MILES TOUR_TJUAN GROUP (26).docx`) lengkap dari BAB I s.d. BAB XI, Daftar Pustaka, serta Lampiran 1–7 telah selesai dibuat dan diverifikasi.

## Selesai
- [x] 2026-12-08 — **Penambahan Gelombang Ke-3 & Ke-4 (April 2027 Pekan ke-2 & ke-4)**:
  - Menambahkan 2 jadwal keberangkatan baru pada paket utama (`pkg_walisongo_3h2m`) sehingga total terdapat 4 gelombang dengan kuota 1 armada per gelombang: `Gelombang Ketiga: 12–14 April 2027` (`slot_2027_04_12`) dan `Gelombang Keempat: 26–28 April 2027` (`slot_2027_04_26`).
  - Memperbarui `src/server/db/fixtures.ts`, `prisma/manual/00-setup-database-baru.sql`, `src/server/db/schema-security.test.ts`, `README.md`, dan membuat skrip migrasi `prisma/manual/03-tambah-gelombang-april-2027.sql`.
- [x] 2026-12-08 — **Penyusunan Skrip Video Pitching PPBI UAS 2025/2026 (`Kerjaan/SKRIP PITCHING PPBI_MUBARAK MILES TOUR_TJUAN GROUP (26).docx`)**:
  - Membaca dan mengekstrak seluruh 13 slide *PPT Pitching MMT* dari Canva (`canva.link/nxbl0fela7tvfp6`), termasuk tangkapan layar testimoni WhatsApp, analitik TikTok/Instagram, foto dokumentasi uji jual Ziarah Wali Limo, dan tabel kebutuhan pendanaan.
  - Memetakan seluruh 13 slide ke 10 bagian wajib *Pedoman Pitching PPBI UAS 2025/2026* dalam satu dokumen Word siap baca (683 kata lisan, target durasi **4 menit 53 detik** @ ~140 kata/menit — tepat di zona ideal 3–5 menit).
  - Menyertakan tabel rundown & pembagian 7 pembicara C-Level, kartu naskah teleprompter per slide (dengan arahan visual/gestur/properti demo fisik), matriks checklist kepatuhan 10/10, serta catatan sinkronisasi slide sebelum rekaman.
- [x] 2026-12-08 — **Batas Minimal 14 Jamaah & Pemetaan Armada Dinamis (HiAce Premio / Elf Long / Bus)**:
  - Menurunkan batas minimal peserta dari 20 menjadi **14 jamaah** (`MIN_PARTICIPANTS_DEFAULT = 14`, rentang 14–45 jamaah) di `config.ts`, `fixtures.ts`, `BookingForm.tsx`, `Packages.tsx`, `Footer.tsx`, dan skrip SQL (`00-setup-database-baru.sql` & `02-update-minimal-14-dan-armada.sql`).
  - Menambahkan fungsi `resolveFleetRecommendation()` di `src/server/booking/rules.ts` dengan skema efisien 1 armada di semua rentang agar selalu di bawah/sesuai anggaran RAB Fix: `14` → 1 Toyota HiAce Premio, `15–19` → 1 Isuzu Elf Long, `20–29` → 1 Medium Bus, `30–45` → 1 Bus Pariwisata.
  - Menampilkan rekomendasi jenis & jumlah armada secara live di `BookingForm.tsx`, `SuccessDetails.tsx`, pesan WhatsApp (`whatsapp.ts`), dan lampiran cetak MOU (`cetak/page.tsx`).
- [x] 2026-11-19 — **Sinkronisasi Penuh Laporan Akhir `.docx` dengan RAB FIX 28 Komponen (`Kerjaan/LAPORAN AKHIR_MUBARAK MILES TOUR_TJUAN GROUP (26)_RAB FIX.docx`)**:
  - Memperbarui seluruh angka HPP, Laba Bersih, Neraca Proforma, Kelayakan Investasi, Arus Kas Modal Kerja, grafik 300 DPI (`chart_sales_multiyear.png` & `chart_bep_analysis.png`), serta daftar nama vendor riil (*Sengkelat Kitchen, RM Kurnia, Dapur Laluna, Asuransi Zurich, Ayam Panggang Pakis, RM Kalijaga, Catering Bendinten, Candra Katering, Hotel De La Charis, Hotel Las Nur*).
  - Angka RAB FIX terverifikasi 100% tanpa sisa angka lama: Total HPP **Rp41.550.000/trip** (Rp1.038.750/orang), Laba Bersih **Rp14.410.000/trip** (NPM **25,75%**) atau **Rp28.820.000 Tahun 1**, Neraca Akhir Tahun 1 seimbang **Rp32.320.000** (Liabilitas Rp0), **BEP 30 jamaah/bus** (*Margin of Safety* 10 kursi / 25%), **ROI Operasional 34,68%** / **ROI Ekuitas Awal 823,43%**, dan **Payback Period 1,46 bulan**.
- [x] 2026-11-19 — **Generasi Dokumen Laporan Akhir PPBI Lengkap (`Kerjaan/LAPORAN AKHIR_MUBARAK MILES TOUR_TJUAN GROUP (26).docx`)**:
  - Merakit seluruh isi BAB I s.d. BAB XI, Halaman Sampul (berlogo Universitas Airlangga & Mubarak Miles Tour), Kata Pengantar, Daftar Isi otomatis (`TOC`), Daftar Tabel, Daftar Gambar, Daftar Pustaka (15 referensi APA 7th), dan Lampiran 1 s.d. Lampiran 7 ke dalam dokumen `.docx` (6,16 MB, 393 paragraf, 32 tabel, 18 media visual tersemat).
  - Memproduksi 4 grafik & diagram beresolusi 300 DPI (`chart_sales_multiyear.png`, `chart_bep_analysis.png`, `chart_org_structure.png`, `chart_route_flow.png`) serta menyematkan diagram asli (*Lotus Blossom*, *TAM-SAM-SOM*, *Business Model Canvas*), brosur resmi, OpenGraph website, dan dokumentasi foto riil hotel/kuliner/destinasi.
  - Memverifikasi keutuhan struktur heading (98 heading berjenjang), media tersemat (18 gambar tanpa error), serta konsistensi 100% seluruh angka keuangan dan kelayakan investasi.
- [x] 2026-11-19 — **Penyusunan `implementationplan.md` Laporan Akhir PPBI (BAB I s.d. BAB XI + Daftar Pustaka & Lampiran untuk Output `.docx`)**:
  - Mengaudit ke-5 dokumen PDF di folder `Kerjaan/` (`FINAL REPORT`, `PPT`, `PROPOSAL`, `SOP`, dan `TM 6_SALES FORCASTING`).
  - Memetakan dan merestrukturisasi materi yang sudah ada (**BAB I – BAB V**), termasuk konversi BMC & VPC ke **2.3 Lean Canvas (9 Blok)**, pemecahan subbab **2.1.1 – 2.1.3** (Kompetitor, Survei/Empathy Map Ibu Sri Wulandari, 5 Dimensi Temuan), tabel **3.1.2 Proyeksi Penjualan 3 Bulan Pertama & Multi-Year 5 Tahun**, serta struktur SDI C-Level & Matrix Structure di **BAB V**.
  - Menyusun rancangan materi dan perhitungan lengkap untuk seluruh bab yang belum ada (**BAB VI – BAB XI + Daftar Pustaka & Lampiran**): **BAB VI** (Marketing Mix Syariah 4P & Customer-Based Marketing 4C), **BAB VII — PIC: Zahro** (Rincian Modal Awal Rp3.500.000 dengan peralatan multi-event Rp1.710.000, 26 komponen HPP Rp43.995.000/trip, Neraca Proforma seimbang bebas utang ribawi, dan Laba Rugi Proforma dengan Laba Bersih Rp11.965.000/trip atau Rp23.930.000 di Tahun 1), **BAB VIII** (BEP 32 jamaah/bus dengan Margin of Safety 8 kursi/20%, ROI Operasional 27,20% / ROI Ekuitas Awal 683,71%, Payback Period 1,75 bulan / lunas di Trip 1), **BAB IX** (Capital Requirement & Negative Working Capital Cycle 50-50, Funding Choice Syariah dengan akad *Syirkah Inan* dan *Ijarah Maushufah fi adz-Dzimmah*), **BAB X** (Uji Pelaksanaan & Evaluasi Promosi berbasis website `mubarakmilestour.my.id`, IG `@mubarakmiles_tour`, WA Business, Brosur, & Proposal B2B), **BAB XI** (Penutup), serta **Daftar Pustaka (APA 7th)** dan **7 Kategori Lampiran**.
- [x] 2026-11-11 — **Penyesuaian Bisnis, Kuota 1 Bus (20–45 Jamaah), Opsi Kursi Roda Rp62.500, & Pembersihan Copywriting**:
  - Menyeragamkan penamaan segmen jamaah menjadi `Majelis Taklim` tanpa penyebutan `Muslimat/Fatayat NU` (`Hero.tsx`, `About.tsx`, `config.ts`, `BookingForm.tsx`).
  - Menghapus bagian yang ditandai untuk dihilangkan (kotak kutipan manajemen di `About.tsx`, frasa `profil singkat Wali Songo` di `WhyUs.tsx`, serta `(Muslimat/Fatayat NU)` di `Hero.tsx`), serta memperbaiki ejaan `kelaikan` menjadi `kelayakan` (`About.tsx`, `ProcessFlow.tsx`).
  - Mengubah kuota armada per slot menjadi **1 bus** (`maxRombonganQuota: 1`) serta menyamakan batas peserta paket Reguler dan Custom menjadi **20–45 jamaah** (`MAX_BUS_CAPACITY = 45` agar 20–45 jamaah selalu terhitung 1 bus di `BookingForm.tsx`, `rules.ts`, `Packages.tsx`, `cetak/page.tsx`, `fixtures.ts`, dan `schema.prisma`).
  - Mengubah opsi kursi roda lipat menjadi **default 0** dengan biaya tambahan **Rp62.500/unit** (`WHEELCHAIR_FEE_PER_UNIT = 62_500`) di `BookingForm.tsx`, `rules.ts`, `bookings.ts`, `whatsapp.ts`, `SuccessDetails.tsx`, `admin/(panel)/page.tsx`, dan `cetak/page.tsx`.
  - Memperbarui `prisma/manual/00-setup-database-baru.sql` dan menambahkan skrip migrasi inkremental `prisma/manual/01-update-kuota-dan-kursi-roda.sql` (pembaruan kuota slot, batas peserta paket, `GroupBooking_price_check`, dan FAQ terkait).
- [x] 2026-11-05 — **Optimasi gambar & kecepatan muat halaman**:
  - Brosur hero `public/images/brosur/{1,2}.webp` (1200px, ~76–90 KB; sebelumnya PNG 791 KB & 1,9 MB). PNG asli tetap disimpan.
  - Carousel `Hero.tsx` hanya merender latar slide sebelumnya/aktif/berikutnya (sebelumnya 7 gambar dimuat sekaligus dengan `eager`).
  - Logo di Navbar, Footer, admin, & cetak memakai `/icon-96.png` / `/icon-192.png` (14–46 KB) alih-alih `logo.png` 358 KB.
  - Gambar OpenGraph/Twitter & JSON-LD baru `public/images/og-image.jpg` 1200×630 (154 KB) dengan dimensi metadata yang benar.
  - `typecheck`, `lint`, 71 unit test, dan `next build` lolos.
- [x] 2026-11-05 — **Perbaikan hasil audit keamanan menyeluruh (laporan di luar repo: `~/security-audit-skill/website-MubarakMilesTour/run-1/`)**:
  - `src/server/db/bookings.ts`: aturan H-14 s.d. +540 hari & tanggal tutup kini juga divalidasi pada `slot.departDate` (sebelumnya hanya pada tanggal kiriman klien) di dalam transaksi `FOR UPDATE`.
  - `src/server/db/admin.ts` + `src/app/actions/admin.ts`: pesanan `BATAL` hanya boleh dicatat `REFUND` (DP/pelunasan ditolak dengan `INVALID_STATUS`).
  - `src/server/db/log.ts`: pesan `PrismaClientValidationError` disembunyikan dari log agar argumen query (data PIC) tidak bocor.
  - Test regresi baru di `bookings.test.ts` & `authorize.test.ts`; `typecheck`, `lint`, dan 71 unit test Vitest lolos.
- [x] 2026-11-03 — **Optimasi Favicon Google Search & Prioritas Gambar Brosur MMT**:
  - Meng-generate multi-resolusi favicon & icon resmi: `public/favicon.ico` (multi-frame 48x48 dan 32x32), `public/icon-48.png`, `public/icon-96.png`, `public/icon-192.png`, `public/icon-512.png`, `public/apple-touch-icon.png`, dan `src/app/favicon.ico`.
  - Memperbarui `src/app/layout.tsx` dengan konfigurasi icons lengkap (Google Search Favicon standard: kelipatan 48px square + `/favicon.ico` di root).
  - Mengatur prioritas utama gambar OpenGraph (`og:image`) dan Twitter Card (`twitter:image`) langsung ke brosur resmi Mubarak Miles Tour (`/images/brosur/1.png`, 1200x900).
  - Memisahkan secara tegas atribut Schema.org `TravelAgency` di `src/lib/seo.ts` antara `logo` (`/images/logo.png`) dan `image` (`/images/brosur/1.png`) agar rich snippet thumbnail Google selalu menampilkan brosur.
- [x] 2026-11-03 — **Optimasi SEO, Sitemap XML, Robots.txt, & Google Rich Results Schema.org**:
  - Memutakhirkan XML Sitemap (`src/app/sitemap.ts`) dengan `lastModified`, `changeFrequency: "daily"`, dan `priority: 1.0` pada URL kanonis `https://mubarakmilestour.my.id/`.
  - Mengonfigurasi `src/app/robots.ts` dengan izin khusus untuk `Googlebot` dan `Googlebot-Image` (untuk pengindeksan 37 foto destinasi/kuliner/hotel) serta proteksi blokir terhadap `/admin` dan `/pesanan/`.
  - Menambahkan Structured Data Schema.org `FAQPage` (`src/lib/seo.ts` & `src/lib/seo.test.ts`) untuk memicu Google Search Rich Results (dropdown akordeon tanya-jawab langsung di halaman hasil pencarian).
  - Memperkaya metadata `src/app/layout.tsx`: daftar keywords pencarian wisata religi, robot directives (`max-image-preview: large`, `max-snippet: -1`), OpenGraph / Twitter tags, publisher/author, dan dukungan verifikasi Google Search Console (`GOOGLE_SITE_VERIFICATION`).
  - Memverifikasi unit test (69/69 lulus) dan build OpenNext.
- [x] 2026-11-03 — **Koreksi Pemetaan Aset Berdasarkan Nama Asli (`asset image/`)**:
  - Memverifikasi checksum seluruh 37 file di `asset image/` terhadap `public/images/`.
  - Memperbaiki pertukaran foto antara `makamsunanmuria.jpeg` (kini tepat memetakan ke `dest-muria.jpeg`) dan `makamsunankudus3.jpeg` (kini tepat memetakan ke foto kedua Sunan Kudus `dest-kudus-2.jpeg`).
  - Memastikan ke-37 aset terpetakan 100% akurat sesuai nama baru dari pengguna.
  - Deploy dan sinkronisasi aset ke Cloudflare Workers (`https://mubarakmilestour.my.id`).
- [x] 2026-11-03 — **Standardisasi Copywriting Profesional B2B**:
  - Menghapus seluruh celetukan informal/kasual di seluruh komponen (`(Bukan Tidur di Bus)`, `Bukan sekadar nasi kotak seadanya`, `All-In Tanpa Pungli`, `uang printilan di jalan`, `tanpa repot`).
  - Mengubah narasi menjadi bahasa korporat & wisata religi profesional berstandar B2B (`Akomodasi Hotel Bintang 3 Selama 2 Malam`, `Istirahat Berkualitas Jamaah Lansia`, `Prinsip Transparansi: Zero-Cash Hassle (Satu Harga All-In)`, `All-In Transparan`).
  - Memverifikasi `typecheck`, `lint`, dan 68 unit test Vitest (`100% pass`).
  - Deploy langsung ke Cloudflare Workers (`https://mubarakmilestour.my.id`).
- [x] 2026-11-03 — **Aktivasi Custom Domain `mubarakmilestour.my.id`**:
  - Domain `mubarakmilestour.my.id` dan `www.mubarakmilestour.my.id` telah resmi terhubung ke Cloudflare Workers dengan SSL/TLS aktif.
  - Runtime secret `SITE_URL` diperbarui ke `https://mubarakmilestour.my.id`.
  - Verifikasi SEO & canonical URL, `sitemap.xml`, `robots.txt`, dan portal `/admin/login` berfungsi normal dengan response HTTP 200 OK dari Cloudflare edge Singapore.
- [x] 2026-11-03 — **Integrasi Aset Asli & Color Palette**:
  - Menyusun dokumentasi palet warna resmi `colpal.md` (Emerald Deep, Emerald Mid, Sage Card, Cream, Sand, Gold, Gold Dark, Ink, Muted, Line, Promo Red) lengkap dengan HEX, RGB, rasio kontras WCAG AA/AAA, dan panduan tipografi.
  - Memetakan dan menyalin seluruh 37 file foto asli ke struktur direktori `public/images/destinasi/` (29 foto untuk 12 destinasi), `public/images/hotel/` (2 hotel bintang 3), dan `public/images/kuliner/` (6 foto sajian prasmanan dan resto transit).
  - Memperbarui database fixtures `src/server/db/fixtures.ts` dan script setup SQL `prisma/manual/00-setup-database-baru.sql` dengan path foto riil.
  - Mengintegrasikan aset ke komponen `Hero.tsx` (carousel brosur + foto destinasi ikonik dengan navigasi interaktif), `MapAndHotels.tsx` (thumbnail foto di kartu destinasi, panel foto/peta OSM interaktif, galeri multi-foto, serta showcase 2 hotel bintang 3 resmi De La Charis Tuban dan Lasnur Syariah Tegal), dan `WhyUs.tsx` (showcase dokumentasi konsumsi prasmanan 3x sehari & resto transit).
  - Memverifikasi `typecheck`, `lint`, dan 68 unit test Vitest (`100% pass`).
  - Mengompilasi dan men-deploy ke Cloudflare Workers (`https://mubarak-miles-tour.puguhmuqoddam151.workers.dev`).
- [x] 2026-10-20 — Analisis referensi (`brave-franklin`, Dreamtour, Royal Holiday, Brosur & Laporan PPBI Mubarak Miles Tour) dan penyusunan `implementation_plan.md`.
- [x] 2026-10-20 — **Tahap 1**: Inisialisasi `package.json`, `tsconfig.json`, `next.config.ts`, `wrangler.jsonc`, `vitest.config.ts`, `AGENTS.md`, `README.md`, design tokens `src/app/globals.css`, komponen UI (`Container`, `Eyebrow`, `SectionHeading`, `Button`, `AnimateIn`, `PhotoPlaceholder`), `src/lib/env.ts` + unit test.
- [x] 2026-10-20 — **Tahap 2**: Skema database `prisma/schema.prisma` (Prisma 7, compiler `small`), SQL setup + hardening RLS `prisma/manual/00-setup-database-baru.sql`, `prisma/seed.ts`, `src/server/db/{types,fixtures,client,log,public}.ts`, dan unit test keamanan skema `src/server/db/schema-security.test.ts`.
- [x] 2026-10-20 — **Tahap 3**: Logika bisnis server `src/server/booking/{config,dates,rules,input,code,whatsapp}.ts` (kalkulasi kontrak rombongan, DP 50%, tenggat H-30 & H-14 WIB, validasi Zod `.strict()`, normalisasi WA, kode CSPRNG `MMT-`, builder pesan WA) beserta unit test `rules.test.ts` dan `input.test.ts`.
- [x] 2026-10-20 — **Tahap 4**: Aset brosur `public/images/brosur/{1,2}.png`, komponen section publik `src/components/sections/{Navbar,Hero,About,WhyUs,Packages,MapAndHotels,ProcessFlow,Faq,Footer}.tsx`, dan perakitan halaman utama `src/app/(public)/page.tsx`.
- [x] 2026-10-20 — **Tahap 5**: Modul anti-bot & rate limit `src/server/security/{turnstile,rate-limit}.ts` + `src/server/db/rate-limit.ts`, transaksi penguncian slot `src/server/db/bookings.ts` (`SELECT ... FOR UPDATE`), Server Action `src/app/actions/booking.ts`, komponen `src/components/booking/{Turnstile,BookingForm}.tsx` & `BookingSection.tsx`, halaman `/pesanan/terkirim`, serta unit test konkurensi `src/server/db/bookings.test.ts`.
- [x] 2026-10-20 — **Tahap 6**: Modul autentikasi & otorisasi dua lapis `src/server/auth/{authorize,supabase,admin}.ts`, state machine `src/server/booking/status.ts`, query & mutasi admin `src/server/db/admin.ts`, Server Actions `src/app/actions/admin.ts`, halaman `/admin/login`, dashboard `/admin`, halaman cetak lampiran MOU & invoice `/admin/pesanan/[id]/cetak`, serta unit test `src/server/auth/authorize.test.ts`.
- [x] 2026-10-20 — **Tahap 7**: Structured data JSON-LD (`TravelAgency` & `TouristTrip`) di `src/lib/seo.ts` + unit test XSS escaping `src/lib/seo.test.ts`, `src/app/sitemap.ts`, `src/app/robots.ts`, halaman `src/app/not-found.tsx` & `src/app/error.tsx`, panduan produksi `DEPLOY.md`, push ke GitHub (`website-MubarakMilesTour`), koneksi Supabase (`guzniqzpdpqgwyropdlf`) + Cloudflare Hyperdrive (`2f06eb9be4c54c71919775983c353b68`), serta deploy live ke `https://mubarak-miles-tour.puguhmuqoddam151.workers.dev`.

## Sedang dikerjakan
- Tidak ada (seluruh 7 tahap implementasi & deployment produksi telah selesai).

## Berikutnya
- Eksekusi `prisma/manual/01-update-kuota-dan-kursi-roda.sql` di Supabase SQL Editor agar database produksi sinkron dengan aturan kuota 1 bus, rentang 20–45 jamaah untuk semua paket, dan opsi kursi roda Rp62.500/unit.

## Keputusan penting
- 2026-11-11 — Kuota setiap slot jadwal keberangkatan ditetapkan **1 bus** (`maxRombonganQuota: 1`), rentang jamaah untuk paket Reguler maupun Custom disamakan **20–45 jamaah**, dan kursi roda lipat bersifat opsional (default `0`, biaya tambahan Rp62.500/unit).
- 2026-10-20 — Nama resmi ditetapkan **Mubarak Miles Tour** dengan model konversi 100% **B2B Rombongan / Komunitas** (harga Rp1.399.000/jamaah adalah patokan per kepala dalam kontrak rombongan ±40 jamaah/bus).
- 2026-10-20 — Arsitektur mengikuti `brave-franklin`: Next.js 16 + Tailwind v4 + Cloudflare Workers (OpenNext) + Supabase PostgreSQL via Hyperdrive (Session Pooler port 5432) + Prisma 7 (`queryCompiler = "small"`), tanpa GCP.

## Menunggu dari klien / belum jelas (`TODO(klien)`)
- Daftar lengkap ke-12 titik destinasi ziarah & urutan rundown jam per hari (Hari 1–3).
- Nomor rekening bank syariah / QRIS resmi untuk halaman cetak penawaran/invoice.
- File logo vektor/PNG transparan resolusi tinggi.

## Masalah diketahui
- Dugaan (perlu validasi pemilik): permintaan anonim langsung memakai kuota bus slot (default 1) sampai admin mengubahnya ke BATAL. Perlu dicek mode Turnstile, aturan WAF/rate-limit Cloudflare, dan praktik peninjauan pesanan MENUNGGU_PENAWARAN. Keputusan bisnis: reservasi kuota saat MOU, TTL, atau batas per slot/kontak.
- CSP masih `script-src 'unsafe-inline'` (nonce butuh middleware/proxy, sedangkan AGENTS.md melarang `middleware.ts`).
