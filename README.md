# Potret Kesejahteraan Kabupaten/Kota di Wilayah Jawa Timur

## Overview

Proyek ini merupakan implementasi Data Engineering Pipeline untuk mengolah dan menganalisis data kesejahteraan kabupaten/kota di Provinsi Jawa Timur menggunakan arsitektur Medallion.

Proyek ini berfokus pada pengolahan data dari berbagai indikator kesejahteraan menjadi data yang terstruktur dan siap digunakan untuk analisis. Hasil pengolahan data kemudian disajikan melalui dashboard interaktif menggunakan Metabase untuk memberikan gambaran mengenai kondisi kesejahteraan serta perbandingan antarwilayah di Jawa Timur.

Analisis mencakup 38 kabupaten/kota di Jawa Timur selama periode 2021–2025 dengan empat indikator utama, yaitu Indeks Pembangunan Manusia (IPM), persentase penduduk miskin, Tingkat Pengangguran Terbuka (TPT), dan Rata-rata Lama Sekolah (RLS).

## Dashboard Preview

![Dashboard Kesejahteraan Jawa Timur](jatim-welfare-pipeline/images/dashboard.png)

## Project Objectives

- Membangun alur pengolahan data menggunakan arsitektur Medallion.
- Mengintegrasikan proses pemindahan, penyimpanan, dan transformasi data menggunakan berbagai teknologi data engineering.
- Menerapkan data cleaning dan data quality testing untuk meningkatkan konsistensi data.
- Menghasilkan data analitik yang dapat digunakan untuk membandingkan kondisi kesejahteraan antarwilayah.
- Menyajikan hasil pengolahan data dalam dashboard interaktif sebagai pendukung analisis dan identifikasi wilayah prioritas.

## Dataset

Dataset yang digunakan bersumber dari Badan Pusat Statistik (BPS) dan mencakup data 38 kabupaten/kota di Provinsi Jawa Timur selama periode 2021–2025.

**Indikator yang dianalisis:**

| Indikator | Deskripsi |
|---|---|
| IPM | Indeks Pembangunan Manusia |
| Persentase Kemiskinan | Persentase penduduk miskin |
| TPT | Tingkat Pengangguran Terbuka |
| RLS | Rata-rata Lama Sekolah |

**Cakupan dataset:**
- Wilayah: 38 kabupaten/kota di Jawa Timur.
- Periode: 2021–2025.
- Jumlah observasi: 190 baris (38 wilayah × 5 tahun).
- Format data awal: CSV.

## Data Pipeline Architecture

Proyek ini menerapkan **Medallion Architecture** yang terdiri dari tiga lapisan pengolahan data, yaitu Bronze, Silver, dan Gold.

### Pipeline Flow

```text
BPS Data (CSV)
      |
      v
  PostgreSQL
      |
      v
Python (Extract & Load)
      |
      v
+----------------------+
|    BRONZE LAYER      |
|    ClickHouse        |
|    Raw Data Storage  |
+----------------------+
      |
      v
+----------------------+
|    SILVER LAYER      |
|    dbt + ClickHouse  |
|    Data Cleaning     |
|    Data Validation   |
+----------------------+
      |
      v
+----------------------+
|     GOLD LAYER       |
|    dbt + ClickHouse  |
|    Analytical Models |
+----------------------+
      |
      v
   Metabase
      |
      v
 Interactive Dashboard
```

### 1. Bronze Layer

Bronze Layer berfungsi sebagai tempat penyimpanan data mentah yang telah dipindahkan dari PostgreSQL ke ClickHouse menggunakan Python.

Pada tahap ini, data dipertahankan dalam bentuk awal sebelum memasuki proses transformasi.

### 2. Silver Layer

Silver Layer merupakan tahap pembersihan dan transformasi data menggunakan dbt.

Proses yang dilakukan meliputi:
- Menghilangkan spasi berlebih pada data teks.
- Mengonversi tipe data dari teks menjadi numerik.
- Menyesuaikan format nilai indikator, termasuk menghilangkan simbol persentase.
- Menghapus duplikasi berdasarkan kombinasi kode wilayah dan tahun.
- Melakukan pengujian kualitas data menggunakan dbt.

### 3. Gold Layer

Gold Layer menghasilkan tabel yang telah terstruktur dan siap digunakan untuk kebutuhan analisis dan visualisasi.

Terdapat dua model utama:

**`gold_indikator_tahunan`**

Menyajikan data indikator kesejahteraan setiap kabupaten/kota berdasarkan tahun, termasuk perhitungan perubahan IPM, kemiskinan, dan TPT dibandingkan tahun sebelumnya.

**`gold_prioritas`**

Menghasilkan pemeringkatan kabupaten/kota berdasarkan kombinasi peringkat persentase kemiskinan, TPT, dan IPM. Wilayah dengan skor lebih kecil menunjukkan prioritas yang lebih tinggi berdasarkan metode pemeringkatan yang digunakan.

## Dashboard & Data Visualization

Hasil akhir pengolahan data disajikan melalui dashboard Metabase berjudul **Potret Kesejahteraan Kabupaten/Kota di Wilayah Jawa Timur**.

Dashboard dilengkapi filter tahun dan terdiri dari enam visualisasi utama:

1. **Tren Median Kemiskinan 2021–2025**

   Menampilkan perkembangan median persentase penduduk miskin di seluruh kabupaten/kota untuk mengidentifikasi kecenderungan perubahan kemiskinan selama periode pengamatan.

2. **Lama Sekolah vs Kemiskinan per Daerah**

   Menggunakan scatter plot untuk menggambarkan hubungan antara Rata-rata Lama Sekolah (RLS) dan persentase penduduk miskin pada masing-masing wilayah.

3. **Daerah dengan Kemiskinan Tertinggi**

   Menampilkan sepuluh kabupaten/kota dengan persentase penduduk miskin tertinggi sebagai gambaran wilayah dengan tingkat kemiskinan relatif tinggi.

4. **Daerah dengan IPM Terendah**

   Menampilkan sepuluh kabupaten/kota dengan nilai IPM terendah untuk mengidentifikasi wilayah dengan capaian pembangunan manusia yang relatif rendah.

5. **Perbandingan Indikator Antar Daerah**

   Menyajikan perbandingan IPM, persentase kemiskinan, TPT, dan RLS pada seluruh kabupaten/kota menggunakan tabel dengan conditional formatting untuk mempermudah identifikasi perbedaan nilai indikator.

6. **Wilayah Prioritas**

   Menampilkan peringkat wilayah berdasarkan skor prioritas yang dihitung dari kombinasi indikator kemiskinan, TPT, dan IPM.

## Tools & Technologies

| Tools | Usage |
|---|---|
| Python | Data extraction and loading |
| PostgreSQL | Source database |
| ClickHouse | Analytical database and data storage |
| dbt | Data transformation and quality testing |
| Docker Compose | Containerization and service orchestration |
| Metabase | Data visualization and dashboard |
| Git & GitHub | Version control and project documentation |

## Project Outcomes

Proyek ini menghasilkan sebuah data pipeline terintegrasi yang mampu mengolah data kesejahteraan daerah melalui tahapan penyimpanan, pembersihan, transformasi, dan penyajian data.

Melalui dashboard yang dihasilkan, pengguna dapat memperoleh gambaran mengenai:
- Perkembangan tingkat kemiskinan di Jawa Timur selama 2021–2025.
- Perbandingan kondisi kesejahteraan antar kabupaten/kota.
- Hubungan antara rata-rata lama sekolah dan persentase kemiskinan.
- Wilayah dengan tingkat kemiskinan tertinggi dan IPM terendah.
- Peringkat wilayah prioritas berdasarkan indikator yang digunakan.

Proyek ini menunjukkan penerapan konsep Data Engineering dalam membangun pipeline pengolahan data yang terstruktur serta mengubah data mentah menjadi informasi yang lebih mudah dianalisis.

