import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart'; 
import '../helpers/user_data.dart';
import '../helpers/audio_helper.dart';
import 'materi_kenal_screen.dart';
import 'materi_banding_screen.dart';
import 'materi_tambah_screen.dart';
import 'materi_kurang_screen.dart';
import 'materi_kali_screen.dart';
import 'materi_bagi_screen.dart';
import 'materi_desimal_screen.dart';

class MateriScreen extends StatefulWidget {
  const MateriScreen({super.key});

  @override
  State<MateriScreen> createState() => _MateriScreenState();
}

class _MateriScreenState extends State<MateriScreen> {
  // Ditambahkan field 'tag' untuk mencocokkan data kunci unik di memori SharedPreferences
  final List<Map<String, dynamic>> daftarMateri = const [
    {
      "judul": "Mengenal Pecahan",
      "sub": "Apa itu pecahan?",
      "warna": Colors.pinkAccent,
      "icon": Icons.bakery_dining_rounded,
      "tag": "materi_kenal_screen"
    },
    {
      "judul": "Banding & Urut",
      "sub": "Mana yang lebih besar?",
      "warna": Colors.orange,
      "icon": Icons.compare_arrows_rounded,
      "tag": "materi_banding_screen"
    },
    {
      "judul": "Penjumlahan",
      "sub": "Ayo gabungkan kue!",
      "warna": Colors.green,
      "icon": Icons.add_circle_rounded,
      "tag": "materi_tambah_screen"
    },
    {
      "judul": "Pengurangan",
      "sub": "Sisa kue yang ada",
      "warna": Colors.redAccent,
      "icon": Icons.remove_circle_rounded,
      "tag": "materi_kurang_screen"
    },
    {
      "judul": "Perkalian",
      "sub": "Kelipatan pecahan",
      "warna": Colors.blue,
      "icon": Icons.close_rounded,
      "tag": "materi_kali_screen"
    },
    {
      "judul": "Pembagian",
      "sub": "Berbagi kue sama rata",
      "warna": Colors.purple,
      "icon": Icons.safety_divider_rounded,
      "tag": "materi_bagi_screen"
    },
    {
      "judul": "Bilangan Desimal",
      "sub": "Mengenal angka koma",
      "warna": Colors.teal,
      "icon": Icons.pin_rounded,
      "tag": "materi_desimal_screen"
    },
  ];

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  void _navigasi(BuildContext context, int index, Widget screen, String tag) {
    AudioHelper.playSFX('sfx_klik.mp3');
    // Menyimpan progres tanda centang selesai dibaca
    UserData.updateProgres(tag);
    
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    ).then((_) {
      // --- KUNCI UTAMA: Memicu pemicu muat ulang halaman saat anak kembali dari membaca ---
      // Hal ini agar gembok materi berikutnya yang baru saja terbuka langsung berubah jadi jeli ceria!
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade100, Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(top: 50, left: -20, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.5))),
          Positioned(top: 120, right: -10, child: Icon(Icons.cloud, size: 80, color: Colors.white.withOpacity(0.4))),
          
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                
                Lottie.asset(
                  'assets/lottie/book_flip.json',
                  height: 120,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(height: 10),
                ),
                const SizedBox(height: 5),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 5, 20, 20),
                    physics: const BouncingScrollPhysics(),
                    itemCount: daftarMateri.length,
                    itemBuilder: (context, index) {
                      final item = daftarMateri[index];
                      return _buildMateriCard(context, index, item);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        children: [
          TombolKenyal(
            label: "Home",
            onPressed: () {
              AudioHelper.playBGM('bgm_menu.mp3');
              Navigator.pop(context);
            },
            child: Container(
              padding: const EdgeInsets.all(12), 
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Icon(Icons.pets_rounded, color: Colors.orange.shade800, size: 26),
            ),
          ),
          
          const Expanded(
            child: Text(
              "PETA MATERI",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: Colors.orange,
                letterSpacing: 1.5,
                fontFamily: 'Quicksand',
              ),
            ),
          ),
          const SizedBox(width: 50), 
        ],
      ),
    );
  }

  Widget _buildMateriCard(BuildContext context, int index, Map<String, dynamic> item) {
    final screens = [
      const MateriKenalScreen(),
      const MateriBandingScreen(),
      const MateriTambahScreen(),
      const MateriKurangScreen(),
      const MateriKaliScreen(),
      const MateriBagiScreen(),
      const MateriDesimalScreen(),
    ];
    
    final tags = ["kenal", "banding", "tambah", "kurang", "kali", "bagi", "desimal"];

    // --- FIX UTAMA: Cek status gembok materi dari database lokal SharedPreferences ---
    bool apakahTerbuka = UserData.isMateriUnlocked(item['tag']);

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: InkWell(
        // Jika materi terbuka jalankan navigasi, jika terkunci kembalikan null (klik mati)
        onTap: apakahTerbuka ? () => _navigasi(context, index, screens[index], tags[index]) : null,
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              height: 100,
              width: double.infinity,
              margin: const EdgeInsets.only(left: 35),
              decoration: BoxDecoration(
                // Jika terkunci, warna diubah menjadi abu-abu kaku yang aman
                color: apakahTerbuka ? Colors.white : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: apakahTerbuka ? item['warna'] : Colors.grey.shade400, 
                  width: 3
                ),
                boxShadow: [
                  BoxShadow(
                    color: apakahTerbuka 
                        ? item['warna'].withOpacity(0.2) 
                        : Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 55, right: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['judul'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: apakahTerbuka ? item['warna'] : Colors.grey.shade500,
                              fontFamily: 'Quicksand',
                            ),
                          ),
                          Text(
                            apakahTerbuka ? item['sub'] : "Materi ini masih terkunci 🔒",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: apakahTerbuka ? Colors.grey.shade600 : Colors.grey.shade400,
                              fontFamily: 'Quicksand',
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Jika terbuka beri chevron kanan imut, jika terkunci beri icon gembok padat
                    Icon(
                      apakahTerbuka ? Icons.chevron_right_rounded : Icons.lock_rounded, 
                      color: apakahTerbuka ? item['warna'] : Colors.grey.shade400, 
                      size: 30
                    ),
                  ],
                ),
              ),
            ),
            // Bulatan Icon Kiri yang ikut menyesuaikan estetika gembok
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: apakahTerbuka ? item['warna'] : Colors.grey.shade400,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: Icon(
                apakahTerbuka ? item['icon'] : Icons.lock_outline_rounded, 
                color: Colors.white, 
                size: 35
              ),
            ),
          ],
        ),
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
    this.label = "Kembali", 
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
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none, 
          children: [
            widget.child, 
            Positioned(
              bottom: -16, 
              child: Text(
                widget.label.toUpperCase(),
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey.shade600,
                  letterSpacing: 0.5,
                  fontFamily: 'Quicksand',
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