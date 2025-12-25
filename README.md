# Tugas Analisis Statistik: Deskriptif, Korelasi, dan Regresi

## 1. Informasi Penyusun

- **Nama:** `[MARSEL GULTOM]`
- **NIM:** `[2515091069]`
- **Program Studi:** `[SISTEM INFORMASI]`
- **Mata Kuliah:** Statistika dan Probabilitas

---

## 2. Deskripsi Proyek
- `/data`: Berisi file dataset mentah dan bersih.

- `/scripts`: Berisi seluruh kode pemrograman R (01-05).

- `/results`: Berisi output visualisasi seperti Scatter Plot dan Garis Regresi.

- `/README.md`: Dokumentasi utama proyek.
---

## 3. Struktur Proyek

Proyek ini diorganisir ke dalam beberapa folder:
- `/data`: Berisi dataset mentah yang digunakan untuk analisis.
- `/scripts`: Berisi semua skrip R yang digunakan dalam analisis, diurutkan berdasarkan alur kerja.
- `/results`: Berisi output dari analisis, seperti plot, gambar, atau tabel ringkasan.

---

## 4. Cara Menjalankan Analisis

Untuk mereproduksi hasil analisis ini, ikuti langkah-langkah berikut:
1. Pastikan Anda memiliki R dan RStudio terinstal.
2. Buka proyek R ini di RStudio.
3. Instal paket yang diperlukan dengan menjalankan perintah berikut di konsol R:
   ```R
   # install.packages(c("tidyverse", "corrplot", "knitr"))
   ```
4. Jalankan skrip di dalam folder `/scripts` secara berurutan, mulai dari `01_data_preparation.R` hingga `05_analisis_regresi.R`.

---

## 5. Hasil dan Interpretasi

Di bagian ini, mahasiswa diharapkan untuk menyajikan dan menginterpretasikan hasil dari setiap tahap analisis.

### 5.1. Statistik Deskriptif
- **Ukuran Pemusatan (Mean, Median, Modus):**
  *Ukuran pemusatan digunakan untuk menentukan titik tengah atau nilai khas dari dataset:*
  *Mean (Rata-rata): *[32.0] — Menunjukkan nilai rata-rata pengeluaran/pendapatan
  *Median: *[31,5] — Nilai tengah data setelah diurutkan.
  *Modus:* [1,87] — Nilai yang paling sering muncul dalam data.
  *interpretasi:* Nilai Mean dan Median yang cenderung berdekatan menunjukkan bahwa data memiliki pusat yang stabil dan tidak terlalu ditarik oleh nilai ekstrem. Nilai Modus memberikan informasi mengenai besaran biaya akuisisi (CAC) dan tingkat pendapatan yang paling sering terjadi atau dialami oleh perusahaan dalam dataset ini. Secara keseluruhan, nilai-nilai ini memberikan gambaran bahwa sebagian besar data berkumpul di titik tengah yang wajar untuk kategori bisnis ini*
- **Ukuran Sebaran (Standar Deviasi, Range, Kuartil):**
 *Standar Deviasi:* [19.8] — Menunjukkan tingkat volatilitas atau keragaman data
 *Range (Rentang):* [65.9] — Selisih antara nilai tertinggi dan terendah.
 *Kuartil (Q1, Q2, Q3):*
*Q1 (25%):* [14.4]
*Q2 (50%/Median):* [31.5]
*Q3 (75%):* [49.1]
*interpretasi:* Data memiliki penyebaran yang cukup moderat dilihat dari nilai Standar Deviasi. Selisih antara Q1 dan Q3 (Interquartile Range) menunjukkan bahwa 50% data inti berada pada rentang yang stabil, namun nilai Range (rentang) yang besar mengindikasikan adanya perbedaan yang cukup kontras antara perusahaan dengan biaya akuisisi terkecil dibandingkan dengan yang terbesar. Hal ini menandakan adanya variasi strategi pemasaran atau skala bisnis di dalam dataset.
- **Visualisasi (Histogram/Boxplot):**
![Histogram](results/histogram_pendapatan.png)
  - *Interpretasi:*Bentuk distribusi pada Histogram menunjukkan apakah data cenderung simetris atau condong ke arah tertentu (misalnya, jika condong ke kanan, berarti lebih banyak perusahaan dengan pendapatan rendah). Melalui Boxplot, wawasan yang didapatkan adalah adanya deteksi pencilan (outliers) pada data CAC; jika terdapat titik di luar garis "kumis" boxplot, itu berarti ada data pengeluaran akuisisi yang sangat ekstrem dibandingkan perusahaan lainnya. Secara visual, bentuk distribusi ini mengonfirmasi bahwa model regresi linear layak digunakan jika sebaran data terlihat mengikuti pola tertentu tanpa gangguan outlier yang parah.

### 5.2. Uji Normalitas
- **Hasil Uji Shapiro-Wilk:**
  - *Nilai p-value adalah : 2.2e-16*
  - *Interpretasi:* Berdasarkan hasil uji Shapiro-Wilk, nilai p-value yang diperoleh adalah lebih kecil dari 0.05. Hal ini berarti data tidak terdistribusi normal.
  - *implikasi:*Karena data tidak normal, model regresi mungkin memiliki standar error yang kurang akurat untuk prediksi nilai individu yang sangat ekstrem. Namun, karena tren data sangat kuat, model tetap dapat digunakan untuk melihat hubungan umum antara CAC dan Pendapatan, dengan catatan perlu berhati-hati saat menginterpretasikan data pada rentang yang sangat tinggi atau rendah.
- **Plot Q-Q:**
  - *(results/qq_plot.png)*
  - *Interpretasi:* Titik-titik data terlihat tidak mengikuti garis lurus merah sepenuhnya, terutama pada bagian ujung atas dan bawah (terdapat lengkungan).Artinya Hal ini menunjukkan adanya penyimpangan dari distribusi normal yang disebabkan oleh adanya data pencilan (outliers) atau nilai-nilai ekstrem dalam dataset yang jaraknya jauh dari rata-rata

### 5.3. Analisis Korelasi
- **Nilai Koefisien Korelasi:**
  - *Nilai r nya adalah:*[0.995643]
  - *Interpretasi:* Berdasarkan hasil uji korelasi Pearson, hubungan antara Biaya Akuisisi Pelanggan (CAC) dan Pendapatan Tahunan memiliki arah hubungan Positif. Artinya, kedua variabel bergerak searah; jika biaya akuisisi meningkat, maka pendapatan tahunan juga cenderung meningkat. Dari segi kekuatan, nilai r menunjukkan hubungan yang Sangat Kuat, yang berarti Biaya Akuisisi memiliki kaitan yang sangat erat dan signifikan dalam menentukan besar kecilnya Pendapatan Tahunan perusahaan.
- **Visualisasi (Scatter Plot):**
  - *(results/grafik_korelasi_scattar.png)*
  - *Interpretasi:* Berdasarkan hasil uji Pearson, nilai korelasi (r) sebesar 0.9956 menunjukkan adanya hubungan Positif yang Sangat Kuat. Hal ini berarti variabel Biaya Akuisisi Pelanggan (CAC) dan Pendapatan Tahunan bergerak searah secara hampir sempurna; jika biaya akuisisi meningkat, maka pendapatan tahunan juga akan meningkat secara signifikan.Pola pada scatter plot sangat mendukung hasil koefisien korelasi tersebut. Secara visual, titik-titik data pada grafik membentuk pola garis lurus yang mendongak ke arah kanan atas dengan sangat rapat. Konsistensi sebaran titik yang mengikuti jalur linear ini membuktikan bahwa hubungan antara kedua variabel memang sangat erat dan linear, sesuai dengan angka korelasi yang mendekati nilai 1.

### 5.4. Analisis Regresi
- **Model Regresi:**
  - *Persamaan regresi:*Y = -1.0618 + 0.9834 x X
  - *Interpretasi:* Nilai intersep (b0) sebesar -1.0618 menunjukkan estimasi pendapatan saat biaya akuisisi nol, sementara slope (b1) sebesar 0.9834 berarti setiap kenaikan biaya akuisisi sebesar 1 juta IDR diprediksi akan meningkatkan pendapatan tahunan sebesar 0.9834 miliar IDR.
- **Evaluasi Model (R-squared):**
  - *Nilai R-squared adalah:*0.9913
  - *Interpretasi:* Sebesar 99.13% variasi dari variabel dependen (Pendapatan Tahunan) dapat dijelaskan oleh model regresi ini, sedangkan sisanya sebesar 0.87% dipengaruhi oleh faktor lain di luar penelitian.
- **Visualisasi (Garis Regresi pada Scatter Plot):**
  - *Sematkan gambar plot dari folder /results...*
  - *Interpretasi:* Sebesar 99.13% variasi dari variabel dependen (Pendapatan Tahunan) dapat dijelaskan oleh model regresi ini, sedangkan sisanya sebesar 0.87% dipengaruhi oleh faktor lain di luar penelitian.

---

## 6. Kesimpulan

ecara keseluruhan, strategi pengeluaran biaya akuisisi pelanggan (CAC) pada dataset ini terbukti sangat efektif karena memiliki kaitan positif yang hampir sempurna terhadap peningkatan pendapatan perusahaan