import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../helpers/audio_helper.dart';
import '../materi_banding_screen.dart'; 

class MergeCakeScreen extends StatefulWidget {
  const MergeCakeScreen({super.key});

  @override
  State<MergeCakeScreen> createState() => _MergeCakeScreenState();
}

class _MergeCakeScreenState extends State<MergeCakeScreen> {
  int skor = 0;
  List<KueJatuh> daftarKue = [];
  late Map<String, int> kueBerikutnya;
  Timer? gameTimer;
  double groundLevel = 0;

  @override
  void initState() {
    super.initState();
    _acakKueBerikutnya();
    
    // Detak jantung game (gravitasi & merge)
    gameTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      _updateGravitasi();
    });

    // Tampilkan panduan otomatis berisi pesan dari robot saat pertama masuk
    WidgetsBinding.instance.addPostFrameCallback((_) => _tampilkanPanduanBantuan());
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
  }

  void _acakKueBerikutnya() {
    List<Map<String, int>> opsi = [
      {'p': 1, 'y': 8},
      {'p': 1, 'y': 4},
      {'p': 1, 'y': 2},
    ];
    kueBerikutnya = opsi[Random().nextInt(opsi.length)];
  }

  void _jatuhkanKue(double xPos, double yTouch) {
    // Membatasi area jatuh agar tidak bentrok dengan tombol header & papan resep atas
    if (yTouch < 180) return;
    if (daftarKue.length > 25) return; 

    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      daftarKue.add(KueJatuh(
        p: kueBerikutnya['p']!,
        y: kueBerikutnya['y']!,
        x: xPos.clamp(50, MediaQuery.of(context).size.width - 100),
        yPos: 170, // Jatuh bebas dimulai tepat di bawah batas papan resep
      ));
      _acakKueBerikutnya();
    });
  }

  void _updateGravitasi() {
    if (!mounted) return;
    setState(() {
      for (var i = 0; i < daftarKue.length; i++) {
        if (daftarKue[i].yPos < groundLevel - 70) {
          daftarKue[i].yPos += 8;
        }

        for (var j = i + 1; j < daftarKue.length; j++) {
          double jarak = sqrt(pow(daftarKue[i].x - daftarKue[j].x, 2) + 
                              pow(daftarKue[i].yPos - daftarKue[j].yPos, 2));
          
          if (jarak < 55 && daftarKue[i].y == daftarKue[j].y) {
            _mergeKue(i, j);
            break;
          }
        }
      }
    });
  }

  void _mergeKue(int i, int j) {
    AudioHelper.playSFX('sfx_benar.mp3');
    int penyebutBaru = daftarKue[i].y ~/ 2;
    double newX = (daftarKue[i].x + daftarKue[j].x) / 2;
    double newY = (daftarKue[i].yPos + daftarKue[j].yPos) / 2;

    setState(() {
      if (i < daftarKue.length && j < daftarKue.length) {
        daftarKue.removeAt(max(i, j));
        daftarKue.removeAt(min(i, j));

        if (penyebutBaru >= 1) {
          if (penyebutBaru == 1) {
            skor += 100; 
          } else {
            daftarKue.add(KueJatuh(p: 1, y: penyebutBaru, x: newX, yPos: newY));
            skor += 20;
          }
        }
      }
    });
  }

  // --- DIALOG POP-UP PANDUAN MISI UTAMA ROBOT ---
  void _tampilkanPanduanBantuan() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
        backgroundColor: Colors.pink.shade50,
        contentPadding: const EdgeInsets.all(20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.cake_rounded, color: Colors.pink.shade700, size: 24),
                const SizedBox(width: 8),
                Text("Toko Kue Pecahan 🧑‍🍳", 
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.pink.shade900)),
              ],
            ),
            const Divider(height: 20, thickness: 1.5),
            
            Lottie.asset(
              'assets/lottie/cute_robot.json',
              height: 110, 
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 12),
            
            Text(
              "Tujuan: Belajar penjumlahan pecahan senilai agar kue berkembang jadi utuh!\n\n"
              "1. Ketuk layar bagian bawah untuk menjatuhkan kue.\n"
              "2. Satukan 2 potongan kue pecahan yang nilainya SAMA.\n"
              "3. Dorong penggabungan hingga sukses mencetak 1 Kue Utuh penuh!",
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade900, height: 1.4, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent, 
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 12)
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("SIAP, KOKI!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    groundLevel = MediaQuery.of(context).size.height * 0.88;

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTapDown: (details) => _jatuhkanKue(details.localPosition.dx, details.localPosition.dy),
        child: Stack(
          children: [
            // 1. BACKGROUND TOKO KUE AJAIB
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink.shade100, Colors.orange.shade100, Colors.white],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            
            // Hiasan Meja Cokelat di bawah
            Positioned(
              top: groundLevel,
              left: 0, right: 0, bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.brown.shade600,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
                  boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 15, offset: Offset(0, -5))],
                ),
                child: Center(
                  child: Column(
                    children: [
                      const SizedBox(height: 15),
                      Text("MEJA PENYAJIAN KUE AJAIB", 
                        style: TextStyle(color: Colors.white.withOpacity(0.5), fontWeight: FontWeight.w900, letterSpacing: 3, fontSize: 13)),
                    ],
                  ),
                ),
              ),
            ),

            // 2. KONTEN ATAS (HEADER, PANDUAN RESEP PERMANEN & PREVIEW)
            SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 5),
                  
                  // Batasan lebar bungkus komponen informasi atas agar stabil di desktop
                  Container(
                    constraints: const BoxConstraints(maxWidth: 800),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _buildKamusMergeKue(), // Tetap dipajang permanen di layar utama game
                        const SizedBox(height: 10),
                        _buildPreviewNext(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // RENDER KUE YANG SEDANG JATUH
            ...daftarKue.map((kue) => Positioned(
              left: kue.x,
              top: kue.yPos,
              child: _buildVisualKue(kue),
            )).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildVisualKue(KueJatuh kue) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: _warnaKue(kue.y).withOpacity(0.5), blurRadius: 20, spreadRadius: 2)
        ],
      ),
      child: MasterVisualPecahan(
        bulat: 0, pembilang: kue.p, penyebut: kue.y,
        color: _warnaKue(kue.y), model: ModelVisual.kue, size: 60,
      ),
    );
  }

  Color _warnaKue(int y) {
    if (y == 8) return Colors.purpleAccent;
    if (y == 4) return Colors.blueAccent;
    if (y == 2) return Colors.orangeAccent;
    return Colors.redAccent;
  }

  // --- RECONSTRUCTION: KAMUS VISUAL RESEP PECAHAN BERDIRI TEGAK PERMANEN ---
  Widget _buildKamusMergeKue() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.orange.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)],
      ),
      child: Column(
        children: [
          Text("📖 RESEP GABUNGAN PECAHAN KUE", 
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.orange.shade900, letterSpacing: 0.5)),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _itemKamusMini("1/8 + 1/8", "1/4 KUE", Colors.purpleAccent, Colors.blueAccent),
                _buildKamusArrow(),
                _itemKamusMini("1/4 + 1/4", "1/2 KUE", Colors.blueAccent, Colors.orangeAccent),
                _buildKamusArrow(),
                _itemKamusMini("1/2 + 1/2", "1 UTUH", Colors.orangeAccent, Colors.redAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemKamusMini(String formula, String hasil, Color c1, Color c2) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.orange.shade50.withOpacity(0.5), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          // --- FIX UTAMA: Mengganti FontWeight.black menjadi FontWeight.w900 yang valid ---
          Text(formula, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: c1)),
          const Text(" ➡️ ", style: TextStyle(fontSize: 11)),
          Text(hasil, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: c2)),
        ],
      ),
    );
  }

  Widget _buildKamusArrow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Icon(Icons.double_arrow_rounded, size: 14, color: Colors.orange.shade300),
    );
  }

  Widget _buildPreviewNext() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.pink.shade200, width: 3),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("BERIKUTNYA:  ", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.pink, fontSize: 11, letterSpacing: 0.5)),
          MasterVisualPecahan(
            bulat: 0, pembilang: kueBerikutnya['p']!, penyebut: kueBerikutnya['y']!, 
            color: _warnaKue(kueBerikutnya['y']!), model: ModelVisual.kue, size: 30,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Tombol Home Jeli Merah Muda
          TombolKenyal(
            label: "Home", 
            onPressed: () {
              AudioHelper.playBGM('bgm_game.mp3');
              Navigator.pop(context);
            },
            child: Container(
              padding: const EdgeInsets.all(12), 
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.eco_rounded, color: Colors.pinkAccent, size: 26),
            ),
          ),
          
          // Papan Skor Tengah
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.pink,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
            ),
            child: Text("SKOR: $skor", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)),
          ),
          
          // Tombol Bantuan Mandiri Berfungsi Memanggil Pop-up Dialog
          TombolKenyal(
            label: "Bantuan",
            onPressed: _tampilkanPanduanBantuan,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.pink.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.help_outline_rounded, color: Colors.pinkAccent, size: 26),
            ),
          ),
        ],
      ),
    );
  }
}

// ==============================================
// --- KELAS MODEL DATA UNTUK KUE YANG JATUH ---
// ==============================================
class KueJatuh {
  int p, y;
  double x, yPos;
  KueJatuh({required this.p, required this.y, required this.x, required this.yPos});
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