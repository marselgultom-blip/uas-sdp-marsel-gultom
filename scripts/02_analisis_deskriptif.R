if (!exists("data_bersih")) source("01_data_preparation.R")

kolom_analisis <- "Pendapatan_Tahunan_Miliar_IDR"

#untuk Menghitung Statistik Utama
summary_stats <- data_bersih %>%
  summarise(
    Mean   = mean(get(kolom_analisis), na.rm = TRUE),
    Median = median(get(kolom_analisis), na.rm = TRUE),
    SD     = sd(get(kolom_analisis), na.rm = TRUE),
    Min    = min(get(kolom_analisis), na.rm = TRUE),
    Max    = max(get(kolom_analisis), na.rm = TRUE),
    Q1     = quantile(get(kolom_analisis), 0.25, na.rm = TRUE)[[1]],
    Q3     = quantile(get(kolom_analisis), 0.75, na.rm = TRUE)[[1]],
    # Rumus Modus untuk masuk ke summarise
    Modus  = as.numeric(names(sort(table(get(kolom_analisis)), decreasing = TRUE)[1]))
  ) %>%
  mutate(Range = Max - Min)

print("--- HASIL SATU BARIS (LENGKAP) ---")
print(summary_stats)

# untuk Membuat Histogram
ggplot(data_bersih, aes(x = Pendapatan_Tahunan_Miliar_IDR)) +
  geom_histogram(fill = "steelblue", color = "white", bins = 30) +
  labs(title = "Distribusi Pendapatan Tahunan Startup", x = "Pendapatan (Miliar IDR)", y = "Frekuensi") +
  theme_minimal()

# untuk Menyimpan hasil ke folder results
ggsave("../results/histogram_pendapatan.png")