import 'dart:io';

// Menyimpan data perpustakaan
List<String> kategoriBuku = [];
List<String> jenisBuku = [];
List<List<int>> dataBuku = [];

// Membaca input angka dengan validasi
int inputAngka(String pesan, {int minimal = 0}) {
  while (true) {
    stdout.write(pesan);
    String input = stdin.readLineSync() ?? '';

    int? angka = int.tryParse(input.trim());

    if (angka != null && angka >= minimal) {
      return angka;
    }

    print('Input tidak valid! Masukkan angka minimal $minimal.');
  }
}

// Membaca input teks
String inputTeks(String pesan) {
  while (true) {
    stdout.write(pesan);
    String teks = stdin.readLineSync() ?? '';

    // Menggunakan trim()
    teks = teks.trim();

    if (teks.isNotEmpty) {
      return teks;
    }

    print('Nama tidak boleh kosong!');
  }
}

// Membuat tabel data perpustakaan
void inputData() {
  print('\n===== INPUT DATA PERPUSTAKAAN =====');

  int jumlahKategori =
      inputAngka('Masukkan jumlah kategori buku: ', minimal: 1);

  int jumlahJenis =
      inputAngka('Masukkan jumlah jenis buku: ', minimal: 1);

  kategoriBuku.clear();
  jenisBuku.clear();
  dataBuku.clear();

  print('\n--- Masukkan Nama Kategori ---');

  for (int i = 0; i < jumlahKategori; i++) {
    String nama = inputTeks('Kategori ke-${i + 1}: ');

    // Menggunakan toUpperCase()
    kategoriBuku.add(nama.toUpperCase());
  }

  print('\n--- Masukkan Nama Jenis Buku ---');

  for (int j = 0; j < jumlahJenis; j++) {
    String nama = inputTeks('Jenis ke-${j + 1}: ');
    jenisBuku.add(nama.toUpperCase());
  }

  print('\n--- Masukkan Jumlah Buku ---');

  for (int i = 0; i < jumlahKategori; i++) {
    List<int> baris = [];

    print('\nKategori: ${kategoriBuku[i]}');

    for (int j = 0; j < jumlahJenis; j++) {
      int jumlah = inputAngka(
        'Jumlah ${jenisBuku[j]}: ',
        minimal: 0,
      );

      baris.add(jumlah);
    }

    dataBuku.add(baris);
  }

  print('\nData perpustakaan berhasil disimpan!');
}

// Menampilkan tabel perpustakaan
void tampilData() {
  if (dataBuku.isEmpty) {
    print('\nData belum tersedia. Silakan input data dahulu.');
    return;
  }

  print('\n========== TABEL DATA PERPUSTAKAAN ==========\n');

  stdout.write('Kategori'.padRight(18));

  for (String jenis in jenisBuku) {
    stdout.write(jenis.padRight(15));
  }

  print('Total');

  print('-' * (18 + (jenisBuku.length * 15) + 10));

  for (int i = 0; i < dataBuku.length; i++) {
    stdout.write(kategoriBuku[i].padRight(18));

    int totalBaris = 0;

    for (int j = 0; j < dataBuku[i].length; j++) {
      stdout.write(dataBuku[i][j].toString().padLeft(10).padRight(15));
      totalBaris += dataBuku[i][j];
    }

    print(totalBaris.toString().padLeft(8));
  }

  print('-' * (18 + (jenisBuku.length * 15) + 10));

  // Menghitung total setiap kolom
  stdout.write('Total'.padRight(18));

  for (int j = 0; j < jenisBuku.length; j++) {
    int totalKolom = 0;

    for (int i = 0; i < dataBuku.length; i++) {
      totalKolom += dataBuku[i][j];
    }

    stdout.write(totalKolom.toString().padLeft(10).padRight(15));
  }

  print('\n');
}

// Menghitung total setiap kategori dan jenis buku
void hitungRingkasan() {
  if (dataBuku.isEmpty) {
    print('\nData belum tersedia.');
    return;
  }

  print('\n===== RINGKASAN DATA PERPUSTAKAAN =====');

  int totalSemua = 0;

  // Total setiap baris
  print('\nTotal Buku Berdasarkan Kategori:');

  for (int i = 0; i < dataBuku.length; i++) {
    int total = 0;

    for (int j = 0; j < dataBuku[i].length; j++) {
      total += dataBuku[i][j];
    }

    totalSemua += total;

    print('${kategoriBuku[i]}: $total buku');
  }

  // Total setiap kolom
  print('\nTotal Buku Berdasarkan Jenis:');

  for (int j = 0; j < jenisBuku.length; j++) {
    int total = 0;

    for (int i = 0; i < dataBuku.length; i++) {
      total += dataBuku[i][j];
    }

    print('${jenisBuku[j]}: $total buku');
  }

  print('\nJumlah Seluruh Buku: $totalSemua buku');
}

// Mencari nilai terbesar dan terkecil menggunakan indeks
void cariMaksimumMinimum() {
  if (dataBuku.isEmpty) {
    print('\nData belum tersedia.');
    return;
  }

  int nilaiMaksimum = dataBuku[0][0];
  int nilaiMinimum = dataBuku[0][0];

  int indeksBarisMaks = 0;
  int indeksKolomMaks = 0;

  int indeksBarisMin = 0;
  int indeksKolomMin = 0;

  for (int i = 0; i < dataBuku.length; i++) {
    for (int j = 0; j < dataBuku[i].length; j++) {
      if (dataBuku[i][j] > nilaiMaksimum) {
        nilaiMaksimum = dataBuku[i][j];
        indeksBarisMaks = i;
        indeksKolomMaks = j;
      }

      if (dataBuku[i][j] < nilaiMinimum) {
        nilaiMinimum = dataBuku[i][j];
        indeksBarisMin = i;
        indeksKolomMin = j;
      }
    }
  }

  print('\n===== NILAI MAKSIMUM DAN MINIMUM =====');

  print('Jumlah terbanyak: $nilaiMaksimum buku');
  print('Kategori: ${kategoriBuku[indeksBarisMaks]}');
  print('Jenis: ${jenisBuku[indeksKolomMaks]}');

  print('\nJumlah paling sedikit: $nilaiMinimum buku');
  print('Kategori: ${kategoriBuku[indeksBarisMin]}');
  print('Jenis: ${jenisBuku[indeksKolomMin]}');
}

// Mengubah jumlah buku
void ubahData() {
  if (dataBuku.isEmpty) {
    print('\nData belum tersedia.');
    return;
  }

  print('\n===== EDIT DATA BUKU =====');

  print('\nDaftar Kategori:');

  for (int i = 0; i < kategoriBuku.length; i++) {
    print('${i + 1}. ${kategoriBuku[i]}');
  }

  int pilihKategori = inputAngka(
    'Pilih nomor kategori: ',
    minimal: 1,
  );

  if (pilihKategori > kategoriBuku.length) {
    print('Nomor kategori tidak ditemukan!');
    return;
  }

  print('\nDaftar Jenis Buku:');

  for (int j = 0; j < jenisBuku.length; j++) {
    print('${j + 1}. ${jenisBuku[j]}');
  }

  int pilihJenis = inputAngka(
    'Pilih nomor jenis buku: ',
    minimal: 1,
  );

  if (pilihJenis > jenisBuku.length) {
    print('Nomor jenis tidak ditemukan!');
    return;
  }

  int jumlahBaru = inputAngka(
    'Masukkan jumlah buku yang baru: ',
    minimal: 0,
  );

  dataBuku[pilihKategori - 1][pilihJenis - 1] = jumlahBaru;

  print('Data buku berhasil diperbarui!');
}

// Mencari nama kategori atau jenis buku
void cariData() {
  if (dataBuku.isEmpty) {
    print('\nData belum tersedia.');
    return;
  }

  print('\n===== PENCARIAN DATA =====');

  String kataKunci = inputTeks('Masukkan nama yang dicari: ');

  // Menggunakan split() untuk memecah kata pencarian
  List<String> kata = kataKunci.split(' ');

  String pencarian = kata.join(' ').toUpperCase();

  bool ditemukan = false;

  for (int i = 0; i < kategoriBuku.length; i++) {
    if (kategoriBuku[i].contains(pencarian)) {
      print('Kategori ditemukan: ${kategoriBuku[i]}');
      ditemukan = true;
    }
  }

  for (int j = 0; j < jenisBuku.length; j++) {
    if (jenisBuku[j].contains(pencarian)) {
      print('Jenis buku ditemukan: ${jenisBuku[j]}');
      ditemukan = true;
    }
  }

  if (!ditemukan) {
    print('Data yang dicari tidak ditemukan.');
  }
}

// Menu utama program
void main() {
  int pilihan;

  do {
    print('\n========================================');
    print('       SISTEM ANALISIS PERPUSTAKAAN');
    print('========================================');
    print('1. Input Data Perpustakaan');
    print('2. Tampilkan Tabel Data');
    print('3. Hitung Ringkasan Data');
    print('4. Cari Nilai Maksimum dan Minimum');
    print('5. Edit Data Buku');
    print('6. Cari Kategori atau Jenis Buku');
    print('7. Keluar');
    print('========================================');

    pilihan = inputAngka('Pilih menu (1-7): ', minimal: 1);

    switch (pilihan) {
      case 1:
        inputData();
        break;

      case 2:
        tampilData();
        break;

      case 3:
        hitungRingkasan();
        break;

      case 4:
        cariMaksimumMinimum();
        break;

      case 5:
        ubahData();
        break;

      case 6:
        cariData();
        break;

      case 7:
        print('\nTerima kasih telah menggunakan program!');
        print('Program selesai.');
        break;

      default:
        print('Pilihan tidak tersedia! Pilih menu 1 sampai 7.');
    }
  } while (pilihan != 7);
}
