class PecahanHelper {
  // 1. Menyederhanakan Pecahan (Penting untuk hasil akhir)
  // Menggunakan algoritma FPB (Greatest Common Divisor)
  static int cariFPB(int a, int b) {
    return b == 0 ? a : cariFPB(b, a % b);
  }

  // 2. Logika Penjumlahan & Pengurangan
  // Menghasilkan Map agar kita bisa ambil pembilang dan penyebutnya
  static Map<String, int> tambah(int p1, int y1, int p2, int y2) {
    // Rumus: (p1*y2 + p2*y1) / (y1*y2)
    int pembilangHasil = (p1 * y2) + (p2 * y1);
    int penyebutHasil = y1 * y2;
    
    // Sederhanakan menggunakan FPB
    int fpb = cariFPB(pembilangHasil, penyebutHasil);
    return {
      'p': pembilangHasil ~/ fpb,
      'y': penyebutHasil ~/ fpb,
    };
  }

  static Map<String, int> kurang(int p1, int y1, int p2, int y2) {
    // Rumus: (p1*y2 - p2*y1) / (y1*y2)
    int pembilangHasil = (p1 * y2) - (p2 * y1);
    int penyebutHasil = y1 * y2;
    
    // Jika hasil negatif, kita set ke 0 agar tidak error di visual (khusus SD)
    if (pembilangHasil < 0) pembilangHasil = 0;

    int fpb = cariFPB(pembilangHasil, penyebutHasil);
    return {
      'p': pembilangHasil ~/ fpb,
      'y': penyebutHasil ~/ fpb,
    };
  }

  // 3. Logika Membandingkan
  // Mengembalikan 1 jika p1/y1 lebih besar, -1 jika lebih kecil, 0 jika sama
  static int bandingkan(int p1, int y1, int p2, int y2) {
    double nilai1 = p1 / y1;
    double nilai2 = p2 / y2;
    if (nilai1 > nilai2) return 1;
    if (nilai1 < nilai2) return -1;
    return 0;
  }

  // Mengubah pecahan ke string desimal dengan jumlah angka di belakang koma tertentu
  static String keDesimal(int p, int y, {int digit = 2}) {
    return (p / y).toStringAsFixed(digit);
  }

  // Tambahkan ini di dalam class PecahanHelper
  static List<Map<String, int>> urutkanPecahan(List<Map<String, int>> daftar, {bool ascending = true}) {
    List<Map<String, int>> copyDaftar = List.from(daftar);
    copyDaftar.sort((a, b) {
      double nilaiA = a['p']! / a['y']!;
      double nilaiB = b['p']! / b['y']!;
      return ascending ? nilaiA.compareTo(nilaiB) : nilaiB.compareTo(nilaiA);
    });
    return copyDaftar;
  }

  static Map<String, int> kali(int p1, int y1, int p2, int y2) {
    int pembilangHasil = p1 * p2;
    int penyebutHasil = y1 * y2;
    
    int fpb = cariFPB(pembilangHasil, penyebutHasil);
    return {
      'p': pembilangHasil ~/ fpb,
      'y': penyebutHasil ~/ fpb,
    };
  }

  static Map<String, int> bagi(int p1, int y1, int p2, int y2) {
    // Balik pecahan kedua lalu kalikan
    int pembilangHasil = p1 * y2;
    int penyebutHasil = y1 * p2;
    
    int fpb = cariFPB(pembilangHasil, penyebutHasil);
    return {
      'p': pembilangHasil ~/ fpb,
      'y': penyebutHasil ~/ fpb,
    };
  }
}