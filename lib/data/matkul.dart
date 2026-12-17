class Matkul {
  const Matkul({
    required this.kode,
    required this.nama,
    required this.dosen,
    required this.sks,
  });

  final String kode;
  final String nama;
  final String dosen;
  final int sks;
}

const daftarMatkul = [
  Matkul(
    kode: 'IF-024',
    nama: 'Pemrograman Mobile II',
    dosen: 'Sutani, S.T., M.T.',
    sks: 3,
  ),
  Matkul(
    kode: 'IF-031',
    nama: 'Basis Data Lanjut',
    dosen: 'Dewi Lestari, M.Kom.',
    sks: 3,
  ),
  Matkul(
    kode: 'IF-027',
    nama: 'Rekayasa Perangkat Lunak',
    dosen: 'Agus Hermawan, M.T.',
    sks: 2,
  ),
];
