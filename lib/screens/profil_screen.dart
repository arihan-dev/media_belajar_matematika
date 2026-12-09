import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../helpers/user_data.dart';
import '../helpers/audio_helper.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  final TextEditingController _namaCtrl = TextEditingController();
  final TextEditingController _sekolahCtrl = TextEditingController();
  
  final List<IconData> _daftarAvatar = [
    Icons.face_retouching_natural_rounded, // Anak 1
    Icons.face_5_rounded,                 // Anak 2
    Icons.face_6_rounded,                 // Anak 3
    Icons.face_2_rounded,                 // Anak 4
    Icons.face_4_rounded,                 // Anak 5
  ];
  
  int _avatarTerpilih = 0;

  @override
  void initState() {
    super.initState();
    _namaCtrl.text = UserData.getNama();
    _sekolahCtrl.text = UserData.getSekolah();
    _avatarTerpilih = _getAvatarIndex();
    AudioHelper.playBGM('bgm_menu.mp3');
  }

  int _getAvatarIndex() {
    return 0; 
  }

  void _simpanProfil() {
    AudioHelper.playSFX('sfx_klik.mp3');
    UserData.setNama(_namaCtrl.text);
    UserData.setSekolah(_sekolahCtrl.text);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Profil berhasil disimpan, hebat! 🌟"),
        backgroundColor: Colors.teal.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
    setState(() {}); 
  }

  void _bukaPilihanAvatar() {
    AudioHelper.playSFX('sfx_klik.mp3');
    showDialog(
      context: context,
      builder: (context) {
        double screenWidth = MediaQuery.of(context).size.width;
        int jumlahKolom = screenWidth > 600 ? 5 : 3;
        
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          title: const Text("Pilih Avatarmu!", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w900, color: Colors.teal)),
          content: Container(
            constraints: const BoxConstraints(maxWidth: 450),
            width: screenWidth * 0.8,
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: _daftarAvatar.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: jumlahKolom, 
                crossAxisSpacing: 12, 
                mainAxisSpacing: 12
              ),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() => _avatarTerpilih = index);
                  Navigator.pop(context);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: _avatarTerpilih == index ? Colors.teal.shade100 : Colors.teal.shade50,
                    shape: BoxShape.circle,
                    border: Border.all(color: _avatarTerpilih == index ? Colors.teal : Colors.transparent, width: 3),
                    boxShadow: _avatarTerpilih == index 
                        ? [BoxShadow(color: Colors.teal.withOpacity(0.2), blurRadius: 6)] 
                        : [],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: FittedBox(
                      child: Icon(_daftarAvatar[index], color: Colors.teal.shade700),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    int highScore = UserData.getHighScore();
    List<String> riwayat = UserData.getRiwayat();
    
    double progresKenal = UserData.isSelesai("kenal") ? 1.0 : 0.0;
    double progresBanding = UserData.isSelesai("banding") ? 1.0 : 0.0;
    double progresTambah = UserData.isSelesai("tambah") ? 1.0 : 0.0;
    double progresKurang = UserData.isSelesai("kurang") ? 1.0 : 0.0;
    double progresKali = UserData.isSelesai("kali") ? 1.0 : 0.0;
    double progresBagi = UserData.isSelesai("bagi") ? 1.0 : 0.0;
    double progresDesimal = UserData.isSelesai("desimal") ? 1.0 : 0.0;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade200, Colors.cyan.shade50, Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          Positioned(top: 80, right: -20, child: Icon(Icons.cloud, size: 90, color: Colors.white.withOpacity(0.7))),
          Positioned(top: 250, left: -30, child: Icon(Icons.wb_cloudy_rounded, size: 100, color: Colors.white.withOpacity(0.5))),
          Positioned(bottom: 150, right: 20, child: Icon(Icons.star_rounded, size: 30, color: Colors.amber.withOpacity(0.3))),

          SafeArea(
            child: Column(
              children: [
                _buildAppBar(riwayat),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildAvatarArea(),
                        const SizedBox(height: 25),

                        _buildBubblyCard(
                          color: Colors.teal,
                          child: Column(
                            children: [
                              _buildRoundedField(_namaCtrl, "Siapa namamu?", Icons.face_rounded),
                              const SizedBox(height: 15),
                              _buildRoundedField(_sekolahCtrl, "Nama sekolahmu?", Icons.school_rounded),
                              const SizedBox(height: 20),
                              _buildSaveButton(),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        Row(
                          children: [
                            Expanded(child: _buildStatBox("Skor Top", highScore.toString(), Colors.orange)),
                            const SizedBox(width: 15),
                            Expanded(child: _buildStatBox("Total Main", riwayat.length.toString(), Colors.blue.shade600)),
                          ],
                        ),

                        const SizedBox(height: 25),

                        _buildSectionHeader("Lencana Hebat", Icons.emoji_events_rounded, Colors.amber.shade700),
                        const SizedBox(height: 15),
                        
                        _buildPodiumLencana(highScore, riwayat.isNotEmpty),

                        const SizedBox(height: 30),

                        _buildSectionHeader("Petualangan Materi", Icons.map_rounded, Colors.green.shade600),
                        const SizedBox(height: 10),
                        _buildBubblyCard(
                          color: Colors.green,
                          child: Column(
                            children: [
                              _buildProgressBar("Mengenal Pecahan", progresKenal, Colors.pinkAccent),
                              const Divider(height: 20, thickness: 0.5),
                              _buildProgressBar("Banding & Urut", progresBanding, Colors.orange),
                              const Divider(height: 20, thickness: 0.5),
                              _buildProgressBar("Penjumlahan", progresTambah, Colors.green),
                              _buildProgressBar("Pengurangan", progresKurang, Colors.redAccent),
                              _buildProgressBar("Perkalian", progresKali, Colors.purple),
                              _buildProgressBar("Pembagian", progresBagi, Colors.blue),
                              const Divider(height: 20, thickness: 0.5),
                              _buildProgressBar("Bilangan Desimal", progresDesimal, Colors.teal),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 40),

                        GestureDetector(
                          onDoubleTap: () async {
                            AudioHelper.playSFX('sfx_klik.mp3');
                            bool? konfirmasi = await showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                                title: const Text("Mode Developer"),
                                content: const Text("Hapus semua data (Nama, Skor, Riwayat)? Aplikasi akan di-reset."),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("BATAL")),
                                  TextButton(
                                    onPressed: () => Navigator.pop(context, true), 
                                    child: const Text("YA, RESET", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))
                                  ),
                                ],
                              ),
                            );

                            if (konfirmasi == true) {
                              await UserData.clearData();
                              if (context.mounted) {
                                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                              }
                            }
                          },
                          child: Column(
                            children: [
                              Text("Versi 1.0.1", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                              const Text("Dibuat oleh Ari Handoyo", style: TextStyle(color: Colors.grey, fontSize: 10)),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- WIDGET HELPERS UTAMA ---

  Widget _buildAppBar(List<String> riwayat) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI KENYAL (ANTI-KAKU) ---
          TombolKenyal(
            label: "Home",
            onPressed: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12), // Area sentuh jari tetap luas
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Menggunakan warna teal pastel super lembut sebagai badan gelembung
                color: Colors.teal.shade100.withOpacity(0.6),
                // TANPA BORDER KAKU! Kita ganti dengan kilauan bayangan halus (Glow Effect)
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              // Ikon rumah jamur melayang indah di dalam gelembung
              child: Icon(Icons.cottage_rounded, color: Colors.teal.shade800, size: 26),
            ),
          ),
          
          const Text("PROFILKU", 
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.teal, letterSpacing: 1.5)),
          
          IconButton(
            icon: const Icon(Icons.summarize_rounded, color: Colors.teal, size: 32),
            onPressed: () => _showLaporanGuru(context, riwayat),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarArea() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white, 
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.teal.withOpacity(0.2), blurRadius: 15)]
          ),
          child: CircleAvatar(
            radius: 55,
            backgroundColor: Colors.teal.shade400,
            child: Icon(_daftarAvatar[_avatarTerpilih], size: 75, color: Colors.white),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: _bukaPilihanAvatar,
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.orange,
              child: Icon(Icons.edit_rounded, size: 18, color: Colors.white),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildPodiumLencana(int highScore, bool rajinUnlocked) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.7, 
            child: Lottie.asset(
              'assets/lottie/confetti_explosion.json',
              fit: BoxFit.cover, 
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85), 
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.amber.withOpacity(0.3), width: 3),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildPodiumStep(
                badge: _buildBadgeIcon(Icons.bolt, Colors.blue, highScore >= 80),
                label: "Kilat",
                podiumHeight: 65,
                podiumColor: Colors.grey.shade300,
                rankText: "2",
              ),
              const SizedBox(width: 10),
              _buildPodiumStep(
                badge: _buildBadgeIcon(Icons.workspace_premium, Colors.amber.shade700, highScore >= 90),
                label: "Pakar",
                podiumHeight: 95,
                podiumColor: Colors.amber.shade300,
                rankText: "1",
                isCenter: true,
              ),
              const SizedBox(width: 10),
              _buildPodiumStep(
                badge: _buildBadgeIcon(Icons.auto_stories, Colors.green.shade600, rajinUnlocked),
                label: "Rajin",
                podiumHeight: 45,
                podiumColor: Colors.orange.shade200,
                rankText: "3",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPodiumStep({
    required Widget badge, 
    required String label, 
    required double podiumHeight, 
    required Color podiumColor, 
    required String rankText,
    bool isCenter = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isCenter ? Colors.black87 : Colors.black54)),
        const SizedBox(height: 8),
        Container(
          width: 75,
          height: podiumHeight,
          decoration: BoxDecoration(
            color: podiumColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
          ),
          child: Center(
            child: Text(
              rankText, 
              style: TextStyle(fontSize: isCenter ? 28 : 22, fontWeight: FontWeight.w900, color: Colors.white.withOpacity(0.9)),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildBadgeIcon(IconData icon, Color color, bool isUnlocked) {
    return Opacity(
      opacity: isUnlocked ? 1.0 : 0.25,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15), 
          shape: BoxShape.circle,
          border: Border.all(color: isUnlocked ? color : Colors.transparent, width: 2),
        ),
        child: Icon(icon, color: color, size: 35),
      ),
    );
  }

  Widget _buildSaveButton() {
    return ElevatedButton(
      onPressed: _simpanProfil,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
      ),
      child: const Text("SIMPAN PROFIL", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
    );
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.4), width: 4),
        boxShadow: [BoxShadow(color: color.withOpacity(0.15), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }

  Widget _buildRoundedField(TextEditingController ctrl, String hint, IconData icon) {
    return TextField(
      controller: ctrl,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.teal, size: 24),
        filled: true,
        fillColor: Colors.teal.shade50,
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
      ),
    );
  }

  Widget _buildStatBox(String label, String val, Color col) {
    return _buildBubblyCard(
      color: col,
      child: Column(
        children: [
          Text(val, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: col)),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.blueGrey, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color col) {
    return Row(
      children: [
        Icon(icon, color: col, size: 32),
        const SizedBox(width: 12),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.black87)),
      ],
    );
  }

  Widget _buildProgressBar(String label, double progress, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
              Text("${(progress * 100).toInt()}%", style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: LinearProgressIndicator(
              value: progress,
              color: color,
              backgroundColor: color.withOpacity(0.1),
              minHeight: 12,
            ),
          ),
        ],
      ),
    );
  }

  void _showLaporanGuru(BuildContext context, List<String> riwayat) {
    // Membaca hasil diagnosis materi terlemah siswa
    String babTerlemah = UserData.getMateriPalingLemah();
    
    // Logika penentuan teks rekomendasi cerdas dari asisten robot
    String teksRekomendasiCerdas = "🎉 Hebat! Si kecil sejauh ini belajar dengan sangat baik dan adonan matematikanya matang sempurna. Pertahankan ya!";
    Color warnaTemaResep = Colors.teal;
    
    if (babTerlemah == "kenal") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil masih sering keliru pada konsep dasar bentuk pecahan. Yuk, ajak membaca kembali materi di menu 'Mengenal Pecahan'!";
      warnaTemaResep = Colors.pinkAccent;
    } else if (babTerlemah == "banding") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil agak kesulitan membandingkan porsi makanan. Yuk, dampingi belajar lagi di 'Lab Pecahan (Banding & Urut)'!";
      warnaTemaResep = Colors.orange;
    } else if (babTerlemah == "tambah") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil sering keliru saat menyamakan penyebut KPK penjumlahan. Yuk, berlatih lagi di 'Dapur Pecahan'!";
      warnaTemaResep = Colors.green;
    } else if (babTerlemah == "kurang") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil kesulitan menghitung sisa pengurangan kue. Yuk, coba eksperimen kembali di 'Toko Sisa Kue'!";
      warnaTemaResep = Colors.redAccent;
    } else if (babTerlemah == "kali") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Logika kelipatan perkalian pecahan si kecil masih agak bingung. Yuk, tengok resep di 'Lab Perkalian'!";
      warnaTemaResep = Colors.blue;
    } else if (babTerlemah == "bagi") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil kesulitan membagi kue sama rata kepada robot. Yuk, main bersama lagi di 'Lab Pembagian'!";
      warnaTemaResep = Colors.purple;
    } else if (babTerlemah == "desimal") {
      teksRekomendasiCerdas = "💡 Analisis Kuis: Si kecil masih bingung mengubah pecahan ke angka koma desimal. Yuk, jalan-jalan kembali ke 'Taman Koma'!";
      warnaTemaResep = Colors.teal;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(35))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(30),
        height: MediaQuery.of(context).size.height * 0.85, // Diperluas sedikit agar grafik leluasa
        child: Column(
          children: [
            Container(width: 60, height: 6, decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10))),
            const SizedBox(height: 20),
            const Text("CATATAN BELAJARKU (MONITOR GURU/ORANG TUA)", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.teal, fontFamily: 'Quicksand')),
            const Divider(thickness: 1.5, height: 25),
            _buildInfoRow("Nama Siswa", UserData.getNama()),
            _buildInfoRow("Sekolah", UserData.getSekolah()),
            const SizedBox(height: 15),

            // ==============================================================
            // ✨ SEKSI UPGRADE 1: BOX DIAGNOSIS REKOMENDASI CERDAS UNTUK ORANG TUA
            // ==============================================================
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: warnaTemaResep.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: warnaTemaResep.withOpacity(0.3), width: 2),
              ),
              child: Row(
                children: [
                  Icon(Icons.psychology_rounded, color: warnaTemaResep, size: 35),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      teksRekomendasiCerdas,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade800, fontFamily: 'Quicksand', height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Perkembangan Grafik Nilai Kuis:", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.blueGrey, fontFamily: 'Quicksand')),
            ),
            const SizedBox(height: 10),

            // AREA GRAFIK BALOK INTERAKTIF
            Expanded(
              child: riwayat.isEmpty
                  ? const Center(child: Text("Belum ada data nilai kuis.", style: TextStyle(fontFamily: 'Quicksand')))
                  : ListView.separated(
                      itemCount: riwayat.length,
                      physics: const BouncingScrollPhysics(),
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        List<String> data = riwayat[index].split('|');
                        String skorText = data[0];
                        String waktu = data.length > 1 ? data[1] : "-";
                        
                        double skorAngka = double.tryParse(skorText) ?? 0.0;
                        double persentaseBar = (skorAngka / 100).clamp(0.0, 1.0);

                        // Penentuan warna bar grafik berdasarkan tinggi nilai anak
                        Color warnaGrafik = Colors.redAccent;
                        if (skorAngka >= 80) {
                          warnaGrafik = Colors.teal;
                        } else if (skorAngka >= 60) {
                          warnaGrafik = Colors.orange;
                        }

                        return Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white, 
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(color: Colors.grey.shade200, width: 2),
                            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))]
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Kuis ke-${riwayat.length - index}", 
                                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, fontFamily: 'Quicksand')),
                                      Text("📅 $waktu", style: TextStyle(fontSize: 11, color: Colors.grey.shade500, fontFamily: 'Quicksand')),
                                    ],
                                  ),
                                  Text(skorText, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: warnaGrafik, fontFamily: 'Quicksand')),
                                ],
                              ),
                              const SizedBox(height: 10),
                              
                              // ==============================================================
                              // ✨ SEKSI UPGRADE 2: GRAFIK PROGRESS BAR SEBAGAI SUBSTANSI FL_CHART
                              // ==============================================================
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: persentaseBar,
                                  color: warnaGrafik,
                                  backgroundColor: warnaGrafik.withOpacity(0.1),
                                  minHeight: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal, 
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  padding: const EdgeInsets.symmetric(vertical: 14)
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("TUTUP LAPORAN GURU", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontFamily: 'Quicksand', letterSpacing: 0.5)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.w800)),
          Text(val, style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.black87)),
        ],
      ),
    );
  }
}

// ==========================================
// --- WIDGET KUSTOM: TOMBOL KENYAL JELI ---
// ==========================================
class TombolKenyal extends StatefulWidget {
  final Widget child;
  final VoidCallback onPressed;
  final String label;

  const TombolKenyal({
    super.key, 
    required this.child, 
    required this.onPressed,
    this.label = "Kembali", // Bawaan default jika tidak diisi
  });

  @override
  State<TombolKenyal> createState() => _TombolKenyalState();
}

class _TombolKenyalState extends State<TombolKenyal> with SingleTickerProviderStateMixin {
  late double _scale;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.0,
      upperBound: 0.15,
    )..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scale = 1.0 - _controller.value;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: Transform.scale(
        scale: _scale,
        // --- KUNCI RAHSIA: Pakai Stack agar Teks melayang tanpa merusak tinggi baris ---
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none, // Memperbolehkan teks keluar dari batas boks
          children: [
            // 1. Ini bulatan gelembung jeli kamu (menjadi patokan tinggi Row utama)
            widget.child, 
            
            // 2. Ini teks label yang dipaksa melayang di bawah lingkaran
            Positioned(
              bottom: -16, // Didorong ke bawah lingkaran sejauh 16 piksel
              child: Text(
                widget.label.toUpperCase(),
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.5,
                  // Memberikan efek bayangan halus agar tulisan tetap terbaca jelas di background gradasi
                  shadows: const [
                    Shadow(color: Colors.white, blurRadius: 2, offset: Offset(1, 1))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}