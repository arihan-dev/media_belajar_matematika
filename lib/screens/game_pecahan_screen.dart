import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../helpers/audio_helper.dart';
import 'materi_banding_screen.dart'; // Membaca ModelVisual & MasterVisualPecahan

class GamePecahanScreen extends StatefulWidget {
  const GamePecahanScreen({super.key});

  @override
  State<GamePecahanScreen> createState() => _GamePecahanScreenState();
}

class _GamePecahanScreenState extends State<GamePecahanScreen> with SingleTickerProviderStateMixin {
  int skor = 0;
  late int pTarget, yTarget;
  late List<Map<String, int>> pilihan;
  bool isCorrect = false;
  late AnimationController _controller;
  ModelVisual modelGame = ModelVisual.kue;

  @override
  void initState() {
    super.initState();
    _buatSoalBaru();
    AudioHelper.playBGM('bgm_game.mp3');

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _buatSoalBaru() {
    setState(() {
      isCorrect = false;
      modelGame = ModelVisual.values[Random().nextInt(ModelVisual.values.length)];

      List<double> nilaiPilihan = [0.5, 0.25, 0.75, 0.2, 0.4, 0.6];
      double targetNilai = nilaiPilihan[Random().nextInt(nilaiPilihan.length)];

      if (targetNilai == 0.5) { pTarget = 1; yTarget = 2; } 
      else if (targetNilai == 0.25) { pTarget = 1; yTarget = 4; } 
      else if (targetNilai == 0.75) { pTarget = 3; yTarget = 4; }
      else if (targetNilai == 0.2) { pTarget = 1; yTarget = 5; }
      else if (targetNilai == 0.4) { pTarget = 2; yTarget = 5; }
      else { pTarget = 3; yTarget = 5; }

      int pengali = [1, 2, 3][Random().nextInt(3)];
      Map<String, int> jawabanBenar = {'p': pTarget * pengali, 'y': yTarget * pengali};

      pilihan = [
        jawabanBenar,
        {'p': Random().nextInt(2) + 1, 'y': 3},
        {'p': 1, 'y': 6},
      ];
      pilihan.shuffle();
    });
  }

  void _cekJawaban(int pPilih, int yPilih) {
    if (isCorrect) return;

    // Logika matematika memeriksa kesetaraan nilai pecahan
    if ((pTarget / yTarget - pPilih / yPilih).abs() < 0.01) {
      AudioHelper.playSFX('sfx_benar.mp3');
      setState(() {
        skor += 10;
        isCorrect = true;
      });
      Future.delayed(const Duration(seconds: 2), () => _buatSoalBaru());
    } else {
      AudioHelper.playSFX('sfx_salah.mp3');
      _showSalahFeedback();
    }
  }

  void _showSalahFeedback() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Wah, ukurannya belum pas! Semangat, coba lagi! 💪", 
          textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.only(bottom: MediaQuery.of(context).size.height * 0.4, left: 50, right: 50),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI DINAMIS
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade300, Colors.green.shade100, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 2. ELEMEN DEKORASI
          Positioned(top: 50, left: -20, child: Opacity(opacity: 0.5, child: Icon(Icons.cloud, size: 120, color: Colors.white))),
          Positioned(top: 150, right: -30, child: Opacity(opacity: 0.4, child: Icon(Icons.cloud, size: 150, color: Colors.white))),
          Positioned(bottom: 300, left: 30, child: Opacity(opacity: 0.3, child: Icon(Icons.star, size: 30, color: Colors.yellow))),
          Positioned(top: 250, right: 40, child: Opacity(opacity: 0.2, child: Icon(Icons.wb_sunny, size: 40, color: Colors.orange))),

          SafeArea(
            child: Column(
              children: [
                // HEADER SKOR
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TombolKenyal(
                        label: "Keluar",
                        onPressed: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue.shade100.withOpacity(0.6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.shade300.withOpacity(0.25),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              )
                            ],
                          ),
                          child: const Icon(Icons.eco_rounded, color: Colors.blueAccent, size: 26),
                        ),
                      ),
                      _buildSkorBoard(),
                      const SizedBox(width: 50),
                    ],
                  ),
                ),

                // AREA SOAL UTAMA & DRAG TARGET (PAPAN ATAS)
                Expanded(
                  child: Center(
                    child: isCorrect
                        ? Lottie.asset('assets/lottie/sparkle.json', width: 300)
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Stack(
                                children: [
                                  Text(
                                    "Geser Pecahan yang Cocok\nke Dalam Lingkaran Target! 🎯",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      fontFamily: 'Quicksand',
                                      foreground: Paint()
                                        ..style = PaintingStyle.stroke
                                        ..strokeWidth = 3
                                        ..color = Colors.green.shade900,
                                    ),
                                  ),
                                  const Text(
                                    "Geser Pecahan yang Cocok\nke Dalam Lingkaran Target! 🎯",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      fontFamily: 'Quicksand',
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),
                              
                              // --- IMPLEMENTASI: DRAG TARGET UTAMA ---
                              DragTarget<Map<String, int>>(
                                onAcceptWithDetails: (details) {
                                  final dataDiterima = details.data;
                                  _cekJawaban(dataDiterima['p']!, dataDiterima['y']!);
                                },
                                builder: (context, candidateData, rejectedData) {
                                  // Jika ada item yang sedang melayang di atas target, beri efek border bersinar
                                  bool sedangMelayang = candidateData.isNotEmpty;

                                  return AnimatedBuilder(
                                    animation: _controller,
                                    builder: (context, child) {
                                      return Transform.translate(
                                        offset: Offset(0, 15 * _controller.value),
                                        child: child,
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: sedangMelayang ? Colors.amber : Colors.transparent,
                                          width: 4,
                                        ),
                                        boxShadow: sedangMelayang ? [
                                          BoxShadow(color: Colors.amber.withOpacity(0.6), blurRadius: 20, spreadRadius: 4)
                                        ] : [],
                                      ),
                                      child: _buildBubblyCard(
                                        color: sedangMelayang ? Colors.amber.shade700 : Colors.green.shade700,
                                        size: 140,
                                        p: pTarget,
                                        y: yTarget,
                                        showText: true,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                  ),
                ),

                // AREA DOCK PILIHAN JAWABAN DRAGGABLE (DOCK BAWAH)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(10, 25, 10, 40),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.92),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 20, offset: const Offset(0, -10))
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: pilihan.map((item) {
                      final Widget dataVisualKartu = _buildBubblyCard(
                        color: Colors.blue.shade700,
                        size: 65,
                        p: item['p']!,
                        y: item['y']!,
                        showText: true,
                        small: true,
                      );

                      // --- IMPLEMENTASI: DRAGGABLE ELEMENT ---
                      return Draggable<Map<String, int>>(
                        data: item, // Data kiriman yang diangkut saat di-drag
                        feedback: Material(
                          color: Colors.transparent,
                          child: Opacity(
                            opacity: 0.8,
                            child: _buildBubblyCard(
                              color: Colors.blue.shade800,
                              size: 70,
                              p: item['p']!,
                              y: item['y']!,
                              showText: false, // Sembunyikan teks vertikal saat melayang terbang
                            ),
                          ),
                        ),
                        childWhenDragging: Opacity(
                          opacity: 0.3,
                          child: dataVisualKartu, // Kartu asli di dock menjadi transparan saat ditarik keluar
                        ),
                        child: dataVisualKartu, // Tampilan kartu normal saat diam di dermaga
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkorBoard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.green, width: 4),
        boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 10)],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.stars, color: Colors.orange, size: 28),
          const SizedBox(width: 8),
          Text(
            "SKOR: $skor",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.green, fontFamily: 'Quicksand'),
          ),
        ],
      ),
    );
  }

  Widget _buildPecahanVertikal(int p, int y, Color c, bool small) {
    double fontSize = small ? 15 : 20;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("$p", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w900, color: c, fontFamily: 'Quicksand')),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 2),
          height: 3,
          width: fontSize * 1.3,
          color: c,
        ),
        Text("$y", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w900, color: c, fontFamily: 'Quicksand')),
      ],
    );
  }

  Widget _buildBubblyCard({
    required Color color, 
    required double size, 
    required int p, 
    required int y, 
    bool showText = false,
    bool small = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.6), width: 5),
            boxShadow: [
              BoxShadow(color: color.withOpacity(0.25), blurRadius: 12, offset: const Offset(0, 6)),
            ],
          ),
          child: MasterVisualPecahan(
            bulat: 0,
            pembilang: p,
            penyebut: y,
            color: color,
            model: modelGame,
            size: size,
          ),
        ),
        if (showText) ...[
          const SizedBox(height: 10),
          _buildPecahanVertikal(p, y, color, small),
        ]
      ],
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