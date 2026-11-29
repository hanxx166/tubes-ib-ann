<div align="center">

# Tugas Besar Inteligensi Buatan — Eksplorasi Artificial Neural Network

**Program Studi Teknik Informatika · Institut Teknologi Sumatera**  
Tahun Ajaran 2026/2027 Semester Gasal

![Model](https://img.shields.io/badge/Model-Artificial%20Neural%20Network-1f6feb?style=flat-square)
![Bahasa](https://img.shields.io/badge/Bahasa-Python-2ea043?style=flat-square)
![Status](https://img.shields.io/badge/Status-Persiapan-orange?style=flat-square)

</div>

---

## Daftar Isi

1. [Identitas Kelompok](#1-identitas-kelompok)
2. [Ringkasan Proyek](#2-ringkasan-proyek)
3. [Struktur Repository](#3-struktur-repository)
4. [Cara Membuka Notebook](#4-cara-membuka-notebook)
5. [Dokumentasi dan Hasil](#5-dokumentasi-dan-hasil)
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
| Predict Students' Dropout and Academic Success | Multi-class | `Target` (Dropout, Enrolled, Graduate) | [Students_ANN.ipynb](./Students_ANN.ipynb) |
| CDC Diabetes Health Indicators | Binary-class | `Diabetes_binary` | [Diabetes_ANN.ipynb](./Diabetes_ANN.ipynb) |

Notebook disusun dengan kerangka pemahaman data, preprocessing, pembagian data, baseline ANN, eksperimen modifikasi, evaluasi, serta analisis dan kesimpulan. Detail preprocessing dan eksperimen disesuaikan dengan karakter dataset masing-masing.

Untuk dataset Diabetes tersedia dua pilihan file: data penuh yang tidak seimbang dan versi 50:50 yang seimbang. Pilihan file, alasan, serta dampaknya terhadap preprocessing dan evaluasi akan dicatat di notebook Diabetes.

---

## 3. Struktur Repository

```text
.
├── README.md
├── Students_ANN.ipynb                         # Kerangka eksplorasi ANN multiclass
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

Notebook dapat dibuka melalui Jupyter Notebook, JupyterLab, atau Google Colab. Jika menggunakan Jupyter secara lokal, jalankan perintah dari direktori utama repository:

```bash
python -m pip install jupyter
jupyter notebook
```

Lalu buka `Students_ANN.ipynb` atau `Diabetes_ANN.ipynb`. Notebook saat ini berupa kerangka; sel `TODO` perlu dilengkapi sebelum seluruh alur dapat dijalankan. Instal pustaka analisis dan ANN sesuai implementasi yang dipilih kelompok.

---

## 5. Dokumentasi dan Hasil

Bagian ini dilengkapi setelah kode dan eksperimen selesai.

| Materi | Hasil / tautan |
| :-- | :-- |
| Notebook Students | [Students_ANN.ipynb](./Students_ANN.ipynb) |
| Notebook Diabetes | [Diabetes_ANN.ipynb](./Diabetes_ANN.ipynb) |
| Perbandingan eksperimen ANN | Akan dilengkapi |
| Hasil evaluasi pada test set | Akan dilengkapi |
| Laporan PDF | Akan dilengkapi |
| Video presentasi | Akan dilengkapi |

---

## 6. Status Pengerjaan

| No. | Tahap | Status |
| :-: | :-- | :--: |
| 1 | Menyiapkan kerangka notebook Students dan Diabetes | Selesai |
| 2 | Memilih file Diabetes dan melengkapi preprocessing | Belum dimulai |
| 3 | Melatih baseline ANN untuk kedua dataset | Belum dimulai |
| 4 | Menjalankan dan menganalisis eksperimen modifikasi ANN | Belum dimulai |
| 5 | Evaluasi akhir dan penulisan kesimpulan | Belum dimulai |
| 6 | Menyusun laporan PDF dan video presentasi | Belum dimulai |

Status dan hasil pada README ini diperbarui seiring pengerjaan proyek.

---

<div align="center">

**© 2026 · Kelompok Bit Utara · Inteligensi Buatan · Teknik Informatika ITERA**

</div>
