class MahasiswaGlobal {
  // ini aku buat sambil belajar dart :v
  //properties atribut
  String nama;
  String nim;
  String jurusan;
  int angkatan;

  //constructor
  MahasiswaGlobal({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
  });

  //method
  void tampilkanDataMahasiswa() {
    print("Nama Mahasiswa : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
    print("Angkatan : $angkatan");
  }
}

class AsistenDosen extends MahasiswaGlobal {
  String mataKuliah;

  AsistenDosen({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
    required this.mataKuliah,
  }) : super(nama: nama, nim: nim, jurusan: jurusan, angkatan: angkatan);
  //overide method
  @override
  void tampilkanDataMahasiswa() {
    super.tampilkanDataMahasiswa();
    print("Asisten Mata Kuliah : $mataKuliah");
  }
}

abstract class Pendaftaran {
  void daftarMatkuliah(String namaMatkul);
}

class MahasiswaAktif extends MahasiswaGlobal implements Pendaftaran {
  List<String> mataKuliahDiambil = [];

  MahasiswaAktif({
    required String nama,
    required String nim,
    required String jurusan,
    required int angkatan,
  }) : super(nama: nama, nim: nim, jurusan: jurusan, angkatan: angkatan);

  @override
  void daftarMatkuliah(String namaMatkul) {
    mataKuliahDiambil.add(namaMatkul);
    print("$nama telah mendaftar mata kuliah: $namaMatkul");
  }
}

void main() {
  //buat objek mahasiswa global
  var mahasiswa1 = MahasiswaGlobal(
    nama: "Muhammad Farhan Nabawi",
    nim: "1123150170",
    jurusan: "Teknik Informatika",
    angkatan: 2023,
  );
  mahasiswa1.tampilkanDataMahasiswa();
  print("-----------------");
  //buat objek asisten dosen
  var asdos = AsistenDosen(
    nama: "Dinda Huwaida Kholis",
    nim: "1123150150",
    jurusan: "Keperawatan",
    angkatan: 2023,
    mataKuliah: "Pemrograman Mobile",
  );
  asdos.tampilkanDataMahasiswa();
  print("-----------------");
  //implementasi interface
  var mhsAktif = MahasiswaAktif(
    nama: "Dara Aprilia",
    nim: "1123150147",
    jurusan: "Akutansi",
    angkatan: 2023,
  );
  mhsAktif.daftarMatkuliah("Basis Data");
  mhsAktif.daftarMatkuliah("Jaringan Komputer");
  print("Mata Kuliah yang diambil ${mhsAktif.mataKuliahDiambil}");
}