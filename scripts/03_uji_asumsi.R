# --- 03_uji_asumsi.R ---

# 1. Pastikan folder results tersedia
if (!dir.exists("results")) {
  dir.create("results", showWarnings = FALSE)
}

# 2. Buat Model & Ambil Residual
model_asumsi <- lm(Pendapatan_Tahunan_Miliar_IDR ~ Biaya_Akuisisi_Pelanggan_Juta_IDR, data = data_bersih)
residu <- residuals(model_asumsi)

# 3. SIMPAN GRAFIK Q-Q PLOT SEBAGAI PNG
# Perintah ini membuka 'pintu' penyimpanan file
png(filename = "results/qq_plot.png", width = 800, height = 600)

# Jalankan plotnya
qqnorm(residu, main = "Normal Q-Q Plot", col = "steelblue", pch = 16)
qqline(residu, col = "red", lwd = 2)

dev.off()


# 4. UJI SHAPIRO-WILK (Ditampilkan di Console)
uji_shapiro <- shapiro.test(residu)
print(uji_shapiro)

writeLines(capture.output(print(uji_shapiro)), "results/hasil_shapiro.txt")

cat("\n--- BERHASIL: Grafik disimpan di results/qq_plot.png ---\n")