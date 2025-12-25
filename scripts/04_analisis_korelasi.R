# --- 04_korelasi.R ---
library(ggplot2)

# 1. Tentukan Kolom Analisis
kolom_x <- "Biaya_Akuisisi_Pelanggan_Juta_IDR"
kolom_y <- "Pendapatan_Tahunan_Miliar_IDR"

# 2. Hitung Korelasi Pearson
hasil_korelasi <- cor.test(data_bersih[[kolom_x]], data_bersih[[kolom_y]], method = "pearson")
print("--- HASIL ANALISIS KORELASI ---")
print(hasil_korelasi)

# 3. Visualisasi Scatter Plot
grafik_korelasi <- ggplot(data_bersih, aes(x = get(kolom_x), y = get(kolom_y))) +
  geom_point(color = "darkgreen", alpha = 0.6) +
  coord_cartesian(xlim = c(0, 15), ylim = c(0, 40)) + # Zoom agar tidak gepeng
  labs(title = "Scatter Plot Hubungan CAC dan Pendapatan", x = "CAC", y = "Pendapatan") +
  theme_minimal()

print(grafik_korelasi)