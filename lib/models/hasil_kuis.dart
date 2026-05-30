class HasilKuis {
  final String tanggal;
  final int skor;
  final int benar;
  final int salah;

  // Pastikan ada kata 'const' di sini
  const HasilKuis({
    required this.tanggal,
    required this.skor,
    required this.benar,
    required this.salah,
  });
}