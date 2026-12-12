<div align="center">

# Tugas Besar Inteligensi Buatan - Eksplorasi Artificial Neural Network

**Program Studi Teknik Informatika · Institut Teknologi Sumatera**  
Tahun Ajaran 2026/2027 Semester Gasal

![Model](https://img.shields.io/badge/Model-Artificial%20Neural%20Network-1f6feb?style=flat-square)
![Bahasa](https://img.shields.io/badge/Bahasa-Python-2ea043?style=flat-square)
![Students](https://img.shields.io/badge/Students%20Notebook-Selesai-success?style=flat-square)
![Diabetes](https://img.shields.io/badge/Diabetes%20Notebook-Kerangka-orange?style=flat-square)

</div>

---

## Daftar Isi

1. [Identitas Kelompok](#1-identitas-kelompok)
2. [Ringkasan Proyek](#2-ringkasan-proyek)
3. [Struktur Repository](#3-struktur-repository)
4. [Cara Membuka Notebook](#4-cara-membuka-notebook)
5. [Hasil Eksperimen (Students)](#5-hasil-eksperimen-students)
6. [Status Pengerjaan](#6-status-pengerjaan)

---

## 1. Identitas Kelompok

| Keterangan | Isi |
| :-- | :-- |
| **Nama Kelompok** | Bit Utara |
| **Mata Kuliah** | Inteligensi Buatan |
| **Program Studi** | Teknik Informatika |
| **Institusi** | Institut Teknologi Sumatera |
| **Tahun Ajaran** | 2026/2027 Semester Gasal |

### Anggota Kelompok

| No. | Nama | NIM |
| :-: | :-- | :-: |
| 1 | Erhan Kurniawan | 124140217 |
| 2 | Rasya Dhiandra Bangsawan | 124140163 |
| 3 | Maulana Muhammad Rizki | 124140008 |

---

## 2. Ringkasan Proyek

Proyek ini mengeksplorasi dan memodifikasi model Artificial Neural Network (ANN) untuk tugas klasifikasi pada dua dataset yang ditentukan dalam spesifikasi tugas: satu dataset binary-class dan satu dataset multi-class.

| Dataset | Jenis klasifikasi | Target | Notebook |
| :-- | :-- | :-- | :-- |
| Predict Students' Dropout and Academic Success | Multi-class | `Target` (Dropout, Enrolled, Graduate) | [Notebooks/Students_ANN.ipynb](./Notebooks/Students_ANN.ipynb) |
| CDC Diabetes Health Indicators | Binary-class | `Diabetes_binary` | [Diabetes_ANN.ipynb](./Diabetes_ANN.ipynb) |

Notebook disusun dengan kerangka pemahaman data, preprocessing, pembagian data, baseline ANN, eksperimen modifikasi, evaluasi, serta analisis dan kesimpulan. Detail preprocessing dan eksperimen disesuaikan dengan karakter dataset masing-masing.

Untuk dataset Diabetes tersedia dua pilihan file: data penuh yang tidak seimbang dan versi 50:50 yang seimbang. Pilihan file, alasan, serta dampaknya terhadap preprocessing dan evaluasi akan dicatat di notebook Diabetes.

### Status notebook Students

Notebook Students telah **selesai** dan dipindahkan ke folder `Notebooks/`.
Isinya mencakup pemahaman data, preprocessing, dua varian eksperimen, eksperimen
terkontrol (7 konfigurasi × 5 seed × 2 varian = 70 pelatihan), evaluasi test set,
dan kesimpulan. Hasil lengkapnya ada di bagian [5. Hasil Eksperimen](#5-hasil-eksperimen-students).

---

## 3. Struktur Repository

```text
.
├── README.md
├── environment.yml                            # Dependensi dan environment Conda
├── run-notebook.sh                            # Launcher notebook Students
├── Notebooks/
│   └── Students_ANN.ipynb                     # Eksplorasi ANN multi-class (selesai)
├── Diabetes_ANN.ipynb                         # Kerangka eksplorasi ANN binary
├── Data/
│   ├── Data1/
│   │   └── Predict_Students'_Dropout_and_Academic_Success.csv
│   └── Data2/
│       ├── diabetes_binary_health_indicators_BRFSS2015.csv
│       ├── diabetes_binary_5050split_health_indicators_BRFSS2015.csv
│       └── diabetes_012_health_indicators_BRFSS2015.csv
└── Spek-Tubes/
    └── Minggu ke-13_Spesifikasi Tugas Besar (UAS).pdf
```

---

## 4. Cara Membuka Notebook

Notebook dapat dibuka melalui Jupyter Notebook, JupyterLab, atau Google Colab.

### Environment (disarankan)

```bash
conda env create -f environment.yml
conda activate tubes-ann
```

Environment tersebut memasang Python 3.11, TensorFlow, pustaka analisis, dan
`ipykernel`. Jika environment belum muncul di daftar kernel:

```bash
python -m ipykernel install --user --name tubes-ann --display-name "Python (tubes-ann)"
```

### Menjalankan notebook Students

Notebook Students memakai path relatif `../Data/Data1/...`, sehingga **harus
dijalankan dari dalam folder `Notebooks/`**. Menjalankannya dari direktori lain
akan menghasilkan `FileNotFoundError`.

```bash
cd Notebooks
jupyter notebook Students_ANN.ipynb
```

Atau gunakan launcher yang sudah disiapkan:

```bash
./run-notebook.sh
```

Untuk menjalankan ulang seluruh notebook dari terminal:

```bash
cd Notebooks
jupyter nbconvert --to notebook --execute --inplace Students_ANN.ipynb \
  --ExecutePreprocessor.kernel_name=tubes-ann
```

### Export ke PDF

```bash
cd Notebooks
jupyter nbconvert Students_ANN.ipynb --to pdf \
  --output "BitUtara_124140217_124140163_124140008_ModelANN"
```

Jika `--to pdf` gagal karena LaTeX belum terpasang, gunakan HTML lalu cetak ke
PDF dari browser:

```bash
jupyter nbconvert Students_ANN.ipynb --to html
```

Notebook Diabetes masih berupa kerangka; sel `TODO` perlu dilengkapi sebelum
seluruh alur dapat dijalankan.

---

## 5. Hasil Eksperimen (Students)

### Skema eksperimen

| Item | Nilai |
| :-- | :-- |
| Varian | 2 (A: semua fitur · B: tanpa semester 2) |
| Konfigurasi diuji | 7 per varian (arsitektur × dropout × learning rate) |
| Seed per konfigurasi | 5 (42, 7, 123, 2024, 99) |
| **Total pelatihan** | **70** |
| Batch size | 64 (seragam untuk semua varian dan konfigurasi) |
| Metrik pemilihan | F1-macro rata-rata pada validation set |

Varian **B** menghapus 6 fitur semester 2 untuk mensimulasikan skenario prediksi
dini (*early warning*), karena nilai semester 2 baru diketahui setelah mahasiswa
menyelesaikan tahun pertama.

### Konfigurasi terbaik (hasil 5 seed)

| Varian | Arsitektur | Dropout | F1-macro validation |
| :-- | :-- | :-- | :-- |
| A — semua fitur (238 fitur) | **32-16** | 0.4 | 0.7036 ± 0.0027 |
| B — tanpa semester 2 (232 fitur) | **32-16** | 0.4 | 0.6675 ± 0.0134 |

Jaringan **paling kecil** (32-16) mengungguli 128-64 dan 256-128. Dengan hanya
2.831 baris latih, jaringan besar lebih mudah menghafal data.

### Hasil pada test set (model final)

| Varian | Accuracy | F1-macro | F1-weighted |
| :-- | :-- | :-- | :-- |
| A — semua fitur | 0.7186 | **0.6699** | 0.7252 |
| B — tanpa semester 2 | 0.6915 | 0.6412 | 0.6984 |
| **Selisih** | **2,7 poin** | **2,9 poin** | 2,7 poin |

### Temuan utama

1. **Arsitektur besar tidak lebih baik.** Konfigurasi terbaik di kedua varian adalah jaringan terkecil (32-16).
2. **Harga prediksi dini kecil.** Selisih A vs B hanya 2,7 poin accuracy dan 2,9 poin F1-macro, dengan seluruh variabel kontrol identik.
3. **Dampak semester 2 tidak merata.** Penurunan recall A → B: Dropout −3,9 poin, Enrolled −3,8 poin, Graduate hanya −1,6 poin.
4. **Kelas `Enrolled` paling sulit.** Recall 0.5157 (A) dan 0.4780 (B). Dari 159 mahasiswa `Enrolled` di varian A, hanya 82 terdeteksi benar.

### Pemetaan notebook Students ke struktur laporan

| Bab laporan | Bagian notebook |
| :-- | :-- |
| **1.1 Pemahaman Dataset** | §4 Memuat Data · §5 Distribusi Kelas · §6 Kualitas Data |
| **1.2 Pemrosesan Awal** | §7 Leakage · §8 Preprocessing · §9 Pembagian · §10 Imbalance |
| **2.1 Metode dan Model** | §2 Landasan Teori · §11 Arsitektur ANN |
| **2.2 Skema Eksperimen** | §3 Skema Eksperimen |
| **3.1 Hasil Pelatihan** | §12–§13 Pelatihan · §14 Kurva · §15 Eksperimen · §16 Latih Ulang |
| **3.2 Hasil Pengujian** | §17 Evaluasi Test Set · §18 Analisis |
| **4. Kesimpulan** | §19 Kesimpulan |

### Dokumentasi

| Materi | Hasil / tautan |
| :-- | :-- |
| Notebook Students | [Notebooks/Students_ANN.ipynb](./Notebooks/Students_ANN.ipynb) |
| Notebook Diabetes | [Diabetes_ANN.ipynb](./Diabetes_ANN.ipynb) |
| PDF hasil eksplorasi Students | Belum dibuat |
| Laporan PDF | Belum dibuat |
| Video presentasi | Belum dibuat |

---

## 6. Status Pengerjaan

| No. | Tahap | Status |
| :-: | :-- | :--: |
| 1 | Menyiapkan kerangka notebook Students dan Diabetes | Selesai |
| 2 | Memilih file Diabetes dan melengkapi preprocessing | Belum dimulai |
| 3 | Melatih baseline ANN untuk kedua dataset | Students selesai · Diabetes belum |
| 4 | Menjalankan dan menganalisis eksperimen modifikasi ANN | Students selesai · Diabetes belum |
| 5 | Evaluasi akhir dan penulisan kesimpulan | Students selesai · Diabetes belum |
| 6 | Menyusun laporan PDF dan video presentasi | Belum dimulai |

Status dan hasil pada README ini diperbarui seiring pengerjaan proyek.

---

<div align="center">

**© 2026 · Kelompok Bit Utara · Inteligensi Buatan · Teknik Informatika ITERA**

</div>
