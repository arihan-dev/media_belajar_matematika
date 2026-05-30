import 'package:shared_preferences/shared_preferences.dart';

class UserData {
  static late SharedPreferences _prefs;

  // Inisialisasi awal saat aplikasi buka
  static Future init() async => _prefs = await SharedPreferences.getInstance();

  // --- Nama & Sekolah ---
  static Future setNama(String val) async => await _prefs.setString('nama', val);
  static String getNama() => _prefs.getString('nama') ?? "Siswa Baru";

  static Future setSekolah(String val) async => await _prefs.setString('sekolah', val);
  static String getSekolah() => _prefs.getString('sekolah') ?? "SD Negeri Sukosewu 1";

  // --- Skor Tertinggi (High Score) ---
  // Tetap menggunakan INT agar bisa dibandingkan matematikanya
  static Future setHighScore(int score) async {
    int current = _prefs.getInt('highscore') ?? 0;
    if (score > current) await _prefs.setInt('highscore', score);
  }
  static int getHighScore() => _prefs.getInt('highscore') ?? 0;

  // --- Riwayat Kuis (Penyimpanan Skor + Tanggal) ---
  // Sekarang menerima STRING (Contoh: "100|14-05-2026 19:30")
  static Future simpanRiwayat(String dataBaru) async {
    // Menggunakan getStringList agar lebih rapi dan aman dibanding CSV manual
    List<String> riwayat = _prefs.getStringList('riwayat_list') ?? [];
    
    // Masukkan data terbaru ke posisi paling atas (index 0)
    riwayat.insert(0, dataBaru);
    
    // Batasi penyimpanan maksimal 20 riwayat agar memori tidak bengkak
    if (riwayat.length > 20) {
      riwayat = riwayat.sublist(0, 20);
    }
    
    await _prefs.setStringList('riwayat_list', riwayat);
  }

  // Mengambil daftar riwayat dalam bentuk List
  static List<String> getRiwayat() {
    return _prefs.getStringList('riwayat_list') ?? [];
  }

  // --- Progres Materi ---
  static Future updateProgres(String materi) async {
    await _prefs.setBool('selesai_$materi', true);
  }
  static bool isSelesai(String materi) => _prefs.getBool('selesai_$materi') ?? false;

  // Fungsi Opsional: Reset Data (Jika dibutuhkan untuk testing)
  static Future clearData() async => await _prefs.clear();
}