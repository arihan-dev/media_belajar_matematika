enum TipeSoal { teks, gambar, cerita }

class Soal {
  final String pertanyaan;
  final TipeSoal tipe;
  final List<String> pilihan;
  final int jawabanBenar;
  final Map<String, int>? dataVisual; // Untuk menyimpan p dan y jika tipe gambar
  final String tags;

  Soal({
    required this.pertanyaan,
    required this.tipe,
    required this.pilihan,
    required this.jawabanBenar,
    this.dataVisual,
    required this.tags,
  });
}