# --- 05_regresi.R ---
library(ggplot2)

# 1. Tentukan Kolom Analisis
kolom_x <- "Biaya_Akuisisi_Pelanggan_Juta_IDR"
kolom_y <- "Pendapatan_Tahunan_Miliar_IDR"

# 2. Membuat Model Regresi dan Evaluasi R-Square
model_regresi <- lm(get(kolom_y) ~ get(kolom_x), data = data_bersih)
ringkasan <- summary(model_regresi)

print("--- EVALUASI MODEL REGRESI (R-SQUARE) ---")
print(ringkasan)
print(paste("Nilai R-Square:", round(ringkasan$r.squared, 4)))

# 3. Visualisasi Garis Regresi
grafik_regresi <- ggplot(data_bersih, aes(x = get(kolom_x), y = get(kolom_y))) +
  geom_point(color = "steelblue", alpha = 0.5) +
  geom_smooth(method = "lm", color = "red") +
  coord_cartesian(xlim = c(0, 15), ylim = c(0, 40)) + # Zoom agar tidak gepeng
  labs(title = "Analisis Regresi Linear", x = "CAC", y = "Pendapatan") +
  theme_minimal()

print(grafik_regresi)