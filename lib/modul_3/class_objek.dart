import 'dart:io';

class Mahasiswa {
  String? nama;
  int? nim;
  String? jurusan;

  void tampilkanData() {
    print("Nama: ${nama ?? 'Belum diisi'}");
    print("NIM: ${nim ?? 'Belum diisi'}");
    print("Jurusan: ${jurusan ?? 'Belum diisi'}");
  }
}

class MahasiswaAktif extends Mahasiswa {
  String? semester;
  String? statusKRS;

  MahasiswaAktif({String? nama, int? nim, String? jurusan, this.semester, this.statusKRS}) {
    this.nama = nama;
    this.nim = nim;
    this.jurusan = jurusan;
  }

  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Semester: ${semester ?? 'Belum diisi'}");
    print("Status KRS: ${statusKRS ?? 'Belum diisi'}");
  }
}

class MahasiswaAlumni extends Mahasiswa {
  String? tahunLulus;
  String? pekerjaan;

  MahasiswaAlumni({String? nama, int? nim, String? jurusan, this.tahunLulus, this.pekerjaan}) {
    this.nama = nama;
    this.nim = nim;
    this.jurusan = jurusan;
  }

  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Tahun Lulus: ${tahunLulus ?? 'Belum diisi'}");
    print("Pekerjaan: ${pekerjaan ?? 'Belum diisi'}");
  }
}

mixin BisaMengajar {
  String? mataKuliah;

  void mengajar() {
    print("Mengajar mata kuliah: ${mataKuliah ?? 'Belum ditentukan'}");
  }
}

mixin PunyaGelar {
  String? gelar;

  void tampilkanGelar() {
    print("Gelar: ${gelar ?? 'Belum diisi'}");
  }
}

mixin AnggotaFakultas {
  String? namaFakultas;
  String? jabatan;

  void tampilkanFakultas() {
    print("Fakultas: ${namaFakultas ?? 'Belum diisi'}");
    print("Jabatan: ${jabatan ?? 'Belum diisi'}");
  }
}

class Dosen extends Mahasiswa with BisaMengajar, PunyaGelar, AnggotaFakultas {
  String? nip;

  Dosen({String? nama, this.nip, String? gelar, String? mataKuliah, String? namaFakultas, String? jabatan}) {
    this.nama = nama;
    this.gelar = gelar;
    this.mataKuliah = mataKuliah;
    this.namaFakultas = namaFakultas;
    this.jabatan = jabatan;
  }

  @override
  void tampilkanData() {
    super.tampilkanData();
    print("NIP: ${nip ?? 'Belum diisi'}");
    tampilkanGelar();
    mengajar();
    tampilkanFakultas();
  }
}

class Fakultas extends Mahasiswa with AnggotaFakultas, PunyaGelar {
  String? kodeFakultas;

  Fakultas({String? namaFakultas, this.kodeFakultas}) {
    this.namaFakultas = namaFakultas;
    this.jabatan = 'Dekan';
    this.gelar = 'Prof. Dr.';
  }

  @override
  void tampilkanData() {
    print("Kode Fakultas: ${kodeFakultas ?? 'Belum diisi'}");
    tampilkanFakultas();
    tampilkanGelar();
  }
}

void main() {
  // --- b. Object ---
  print("=== OBJECT MAHASISWA ===");
  Mahasiswa mahasiswa = Mahasiswa();
  print("Masukkan Nama Mahasiswa:");
  mahasiswa.nama = stdin.readLineSync();
  print("Masukkan NIM Mahasiswa:");
  mahasiswa.nim = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
  print("Masukkan Jurusan Mahasiswa:");
  mahasiswa.jurusan = stdin.readLineSync();
  mahasiswa.tampilkanData();

  print("\n=== EXTENDS: MahasiswaAktif ===");
  MahasiswaAktif aktif = MahasiswaAktif(
    nama: "Budi Santoso",
    nim: 202301001,
    jurusan: "Teknik Informatika",
    semester: "5",
    statusKRS: "Sudah KRS",
  );
  aktif.tampilkanData();

  print("\n=== EXTENDS: MahasiswaAlumni ===");
  MahasiswaAlumni alumni = MahasiswaAlumni(
    nama: "Siti Rahayu",
    nim: 201801002,
    jurusan: "Teknik Informatika",
    tahunLulus: "2022",
    pekerjaan: "Software Engineer",
  );
  alumni.tampilkanData();

  print("\n=== MIXIN: Dosen ===");
  Dosen dosen = Dosen(
    nama: "Dr. Andi Wijaya",
    nip: "198501012010011001",
    gelar: "Dr.",
    mataKuliah: "Pemrograman Mobile",
    namaFakultas: "Fakultas Teknik",
    jabatan: "Dosen Tetap",
  );
  dosen.tampilkanData();

  print("\n=== MIXIN: Fakultas ===");
  Fakultas fakultas = Fakultas(
    namaFakultas: "Fakultas Vokasi",
    kodeFakultas: "FV-001",
  );
  fakultas.tampilkanData();
}