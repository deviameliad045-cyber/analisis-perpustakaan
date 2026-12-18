
# SKETSA STRUKTUR DATA
## SISTEM ANALISIS PERPUSTAKAAN

### 1. Struktur Data

Program menggunakan beberapa List untuk menyimpan data perpustakaan.

**A. List Kategori Buku**

Digunakan untuk menyimpan nama kategori buku.

Contoh:
kategoriBuku = [
  "FIKSI",
  "PENDIDIKAN",
  "SEJARAH"
]

**B. List Jenis Buku**

Digunakan untuk menyimpan jenis buku.

Contoh:
jenisBuku = [
  "NOVEL",
  "KOMIK",
  "ENSIKLOPEDIA"
]

**C. Nested List**

Digunakan untuk menyimpan jumlah buku berdasarkan kategori dan jenis buku.

Contoh:

dataBuku = [
  [20, 15, 10],
  [30, 25, 40],
  [12, 8, 18]
]

### 2. Gambaran Tabel Data

| Kategori | Novel | Komik | Ensiklopedia |
|---|---:|---:|---:|
| Fiksi | 20 | 15 | 10 |
| Pendidikan | 30 | 25 | 40 |
| Sejarah | 12 | 8 | 18 |

### 3. Cara Membaca Indeks

dataBuku[0][0] = 20
Artinya jumlah buku Novel kategori Fiksi.

dataBuku[1][2] = 40
Artinya jumlah buku Ensiklopedia kategori Pendidikan.

dataBuku[2][1] = 8
Artinya jumlah buku Komik kategori Sejarah.

### 4. Sketsa Hubungan Data

Kategori Buku
       |
       v
Fiksi - Pendidikan - Sejarah

Jenis Buku
       |
       v
Novel - Komik - Ensiklopedia

Jumlah Buku
       |
       v
Nested List (List<List<int>>)

### 5. Kesimpulan

Struktur List dan Nested List digunakan agar data buku dapat disimpan dalam bentuk baris dan kolom. Dengan struktur ini, program dapat melakukan perhitungan total, pencarian nilai maksimum, dan pencarian nilai minimum.
