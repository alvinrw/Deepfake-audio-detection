---
name: Cyber-Forensic Aesthetic
colors:
  surface: '#0b1326'
  surface-dim: '#0b1326'
  surface-bright: '#31394d'
  surface-container-lowest: '#060e20'
  surface-container-low: '#131b2e'
  surface-container: '#171f33'
  surface-container-high: '#222a3d'
  surface-container-highest: '#2d3449'
  on-surface: '#dae2fd'
  on-surface-variant: '#bac9cc'
  inverse-surface: '#dae2fd'
  inverse-on-surface: '#283044'
  outline: '#849396'
  outline-variant: '#3b494c'
  surface-tint: '#00daf3'
  primary: '#c3f5ff'
  on-primary: '#00363d'
  primary-container: '#00e5ff'
  on-primary-container: '#00626e'
  inverse-primary: '#006875'
  secondary: '#4edea3'
  on-secondary: '#003824'
  secondary-container: '#00a572'
  on-secondary-container: '#00311f'
  tertiary: '#ffe7e8'
  on-tertiary: '#67001b'
  tertiary-container: '#ffc1c4'
  on-tertiary-container: '#b40036'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#9cf0ff'
  primary-fixed-dim: '#00daf3'
  on-primary-fixed: '#001f24'
  on-primary-fixed-variant: '#004f58'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#ffdadb'
  tertiary-fixed-dim: '#ffb2b7'
  on-tertiary-fixed: '#40000d'
  on-tertiary-fixed-variant: '#92002a'
  background: '#0b1326'
  on-background: '#dae2fd'
  surface-variant: '#2d3449'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-md:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '500'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-caps:
    fontFamily: Geist
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.1em
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  base: 8px
  container-padding: 24px
  gutter: 16px
  section-gap: 40px
---

## Brand & Style

Sistem desain ini mengusung kepribadian yang canggih, aman, dan futuristik. Fokus utamanya adalah membangun kepercayaan pengguna melalui estetika **Cyber-Security Minimalis** yang menggabungkan elemen laboratorium forensik dengan antarmuka teknologi tingkat tinggi.

Gaya desain ini menggunakan perpaduan antara **Minimalisme Modern** dan **Glassmorphism**. Antarmuka harus terasa seperti alat profesional yang presisi, bukan sekadar aplikasi hiburan. Penggunaan ruang negatif yang luas dikombinasikan dengan efek translusi memberikan kesan kedalaman dan kejernihan data, memposisikan produk sebagai otoritas dalam deteksi media sintetis.

## Colors

Palet warna didominasi oleh nuansa gelap untuk menciptakan lingkungan kerja yang fokus dan aman.

- **Primary (Electric Blue):** Digunakan untuk elemen interaktif utama, indikator pemindaian, dan aksen teknologi. Memberikan kesan energi dan kecanggihan.
- **Secondary (Emerald Green):** Dikhususkan untuk indikator "Real" atau "Verified". Warna ini melambangkan keamanan dan validitas.
- **Tertiary (Warning Red/Orange):** Digunakan secara eksklusif untuk peringatan "Deepfake" atau anomali data. Kontras tinggi terhadap latar belakang navy memastikan perhatian instan.
- **Neutral (Deep Navy & Slate):** Membentuk fondasi UI. Navy gelap (#0F172A) sebagai latar belakang utama, dengan Slate untuk permukaan kontainer guna menciptakan hirarki visual yang tenang.

## Typography

Tipografi menggunakan **Inter** untuk memastikan keterbacaan maksimum pada data teknis yang kompleks. Untuk elemen label dan metadata, digunakan **Geist** (atau alternatif monospaced yang bersih) guna memperkuat kesan teknis dan presisi.

- **Skala:** Gunakan `display-lg` hanya untuk angka persentase hasil deteksi.
- **Gaya:** Gunakan varian *medium* dan *semi-bold* untuk membedakan antara label data dan nilai data.
- **Keterbacaan:** Pertahankan kontras tinggi (Putih atau Slate Light) di atas latar belakang gelap.

## Layout & Spacing

Sistem ini menggunakan **Fluid Grid** 12-kolom untuk desktop dan 4-kolom untuk mobile dengan ritme berbasis 8px.

- **Struktur:** Layout harus bersifat modular. Setiap modul informasi (hasil scan, metadata file, riwayat) ditempatkan dalam kartu terpisah untuk memudahkan pemindaian visual.
- **Margins:** Gunakan margin yang luas (24px+) pada perangkat mobile untuk menghindari kesan sesak dan memperkuat kesan premium.
- **Responsivitas:** Pada tablet dan desktop, gunakan panel samping (sidebar) yang persisten untuk navigasi, memberikan ruang utama bagi visualisasi media yang sedang dianalisis.

## Elevation & Depth

Kedalaman dalam desain ini tidak dicapai melalui bayangan tradisional yang berat, melainkan melalui **Glassmorphism** dan **Tonal Layering**:

1.  **Lapis Dasar:** Deep Navy murni untuk latar belakang aplikasi.
2.  **Lapis Kontainer:** Slate Navy dengan opasitas 60% dan *backdrop blur* (20px) untuk memisahkan konten dari latar belakang.
3.  **Glow & Borders:** Gunakan *inner border* tipis (1px) dengan warna putih transparan (opasitas 10-15%) untuk menciptakan efek tepi kaca yang tajam.
4.  **Aksen Cahaya:** Gunakan *subtle outer glow* pada elemen aktif (seperti tombol utama atau indikator deteksi) menggunakan warna Primary atau Secondary untuk mensimulasikan efek layar neon futuristik.

## Shapes

Bentuk dalam sistem desain ini bersifat **Soft (0.25rem - 0.75rem)**. 

Meskipun bertema futuristik, sudut yang terlalu tajam dihindari agar tetap terasa modern dan mudah diakses. Namun, sudut tidak boleh terlalu bulat (seperti pill) agar tidak terlihat kekanak-kanakan. Konsistensi radius sudut sangat penting untuk mempertahankan kesan sistematis yang profesional. Garis pemisah harus sangat tipis dan halus.

## Components

- **Buttons:** Tombol utama menggunakan latar belakang Electric Blue dengan teks hitam/navy gelap untuk kontras maksimal. Tombol sekunder harus berupa *ghost button* dengan border tipis dan efek *hover* berupa pendaran (glow) halus.
- **Cards:** Menggunakan efek kaca transparan dengan border 1px. Bagian atas kartu dapat memiliki aksen garis warna (Hijau/Merah) untuk menunjukkan status hasil analisis secara instan.
- **Input Fields:** Latar belakang lebih gelap dari kontainer, dengan border yang menyala (glow) saat dalam kondisi *focus*.
- **Scanning Indicator:** Komponen animasi garis horizontal yang bergerak naik-turun di atas media (foto/video) menggunakan warna Primary untuk mensimulasikan proses pemindaian laser.
- **Status Chips:** Label kecil dengan latar belakang semi-transparan dan teks berwarna solid (Emerald untuk 'Asli', Ruby untuk 'Deepfake') untuk kategorisasi cepat.
- **Progress Bars:** Bar tipis dengan gradien linier dari Navy ke Electric Blue untuk menunjukkan progres analisis yang sedang berjalan.