# Memasang dan memuat library
if (!require("tidyverse")) install.packages("tidyverse")
library(tidyverse)

# memastikan saya sudah membuka Project ini melalui file .Rproj atau folder utama
file_path <- "../data/data_startup_saas.csv"

# untuk ngecek apakah file ada
if (file.exists(file_path)) {
  data_mentah <- read_csv(file_path)
  
  # untuk MEMBUAT OBJEK data_bersih
  data_bersih <- na.omit(data_mentah)
  
  print("--- BERHASIL! ---")
  print("Objek 'data_bersih' sekarang sudah ada di memori.")
  print(paste("Jumlah data:", nrow(data_bersih), "baris"))
} else {
  print("--- GAGAL! ---")
  print(paste("R tidak menemukan file di:", getwd()))
  print("Pencet menu 'Session' -> 'Set Working Directory' -> 'To Source File Location'")
}

# Verifikasi akhir
exists("data_bersih")
