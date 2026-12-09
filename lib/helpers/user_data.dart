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
  static Future setHighScore(int score) async {
    int current = _prefs.getInt('highscore') ?? 0;
    if (score > current) await _prefs.setInt('highscore', score);
  }
  static int getHighScore() => _prefs.getInt('highscore') ?? 0;

  // --- Riwayat Kuis ---
  static Future simpanRiwayat(String dataBaru) async {
    List<String> riwayat = _prefs.getStringList('riwayat_list') ?? [];
    riwayat.insert(0, dataBaru);
    if (riwayat.length > 20) {
      riwayat = riwayat.sublist(0, 20);
    }
    await _prefs.setStringList('riwayat_list', riwayat);
  }

  static List<String> getRiwayat() {
    return _prefs.getStringList('riwayat_list') ?? [];
  }

  // --- Progres Materi ---
  static Future updateProgres(String materi) async {
    await _prefs.setBool('selesai_$materi', true);
  }
  static bool isSelesai(String materi) => _prefs.getBool('selesai_$materi') ?? false;

  // ========================================================
  // --- UPGRADE DASHBOARD CERDAS: ANALISIS SALAH JAWAB ---
  // ========================================================
  
  // Fungsi mencatat riwayat bab materi yang salah diketuk anak
  static Future catatSalahJawab(String kategoriMateri) async {
    int akumulasiSalah = _prefs.getInt('salah_$kategoriMateri') ?? 0;
    await _prefs.setInt('salah_$kategoriMateri', akumulasiSalah + 1);
  }

  // Fungsi mendiagnosis materi apa yang paling banyak salah dijawab
  static String getMateriPalingLemah() {
    List<String> daftarBab = ["kenal", "banding", "tambah", "kurang", "kali", "bagi", "desimal"];
    String babTerlemah = "aman";
    int skorSalahTertinggi = 0;

    for (String bab in daftarBab) {
      int jumlahSalah = _prefs.getInt('salah_$bab') ?? 0;
      if (jumlahSalah > skorSalahTertinggi) {
        skorSalahTertinggi = jumlahSalah;
        babTerlemah = bab;
      }
    }
    return babTerlemah;
  }

  // --- LOGIKA GEMBOK STRATEGIS 7 MATERI ---
  static bool isMateriUnlocked(String namaFileMateri) {
    if (namaFileMateri == 'materi_kenal_screen') {
      return _prefs.getBool('unlock_materi_kenal_screen') ?? true;
    }
    return _prefs.getBool('unlock_$namaFileMateri') ?? false;
  }

  static Future unlockNextMateri(String namaFileMateri) async {
    await _prefs.setBool('unlock_$namaFileMateri', true);
  }

  static Future clearData() async => await _prefs.clear();
}