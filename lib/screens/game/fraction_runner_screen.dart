import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:lottie/lottie.dart';
import '../../helpers/audio_helper.dart';

class GerbangRunner {
  int p, y, jalur;
  GerbangRunner({required this.p, required this.y, required this.jalur});
}

class FractionRunnerScreen extends StatefulWidget {
  const FractionRunnerScreen({super.key});

  @override
  State<FractionRunnerScreen> createState() => _FractionRunnerScreenState();
}

class _FractionRunnerScreenState extends State<FractionRunnerScreen> with SingleTickerProviderStateMixin {
  int skor = 0;
  bool isGameOver = false;
  int jalurKarakter = 1; 
  
  late Map<String, int> pecahanMisi;
  late List<GerbangRunner> daftarGerbang;
  
  Timer? gameTimer;
  double gerbangX = 1000; 
  double bgOffset = 0;
  bool sudahInitialSize = false;

  // --- UPGRADE UTAMA: STATE UNTUK PICU EFEK SPARKLE TABRAKAN ---
  bool isSparkleActive = false;
  int jalurSparkle = 0;

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    
    _buatMisiBaru();
    _startGameLoop();
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    _focusNode.dispose(); 
    
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    
    super.dispose();
  }

  void _buatMisiBaru() {
    List<Map<String, int>> dasar = [
      {'p': 1, 'y': 2}, {'p': 1, 'y': 3}, {'p': 1, 'y': 4}, {'p': 2, 'y': 3}
    ];
    pecahanMisi = dasar[Random().nextInt(dasar.length)];
    
    int jalurBenar = Random().nextBool() ? 0 : 1;
    int pengali = Random().nextInt(2) + 2;

    daftarGerbang = [
      GerbangRunner(
        p: jalurBenar == 0 ? pecahanMisi['p']! * pengali : Random().nextInt(5) + 1,
        y: jalurBenar == 0 ? pecahanMisi['y']! * pengali : 9,
        jalur: 0
      ),
      GerbangRunner(
        p: jalurBenar == 1 ? pecahanMisi['p']! * pengali : Random().nextInt(5) + 1,
        y: jalurBenar == 1 ? pecahanMisi['y']! * pengali : 7,
        jalur: 1
      ),
    ];
    
    if (sudahInitialSize) {
      gerbangX = MediaQuery.of(context).size.width + 100;
    }
  }

  void _startGameLoop() {
    gameTimer = Timer.periodic(const Duration(milliseconds: 20), (timer) {
      if (isGameOver) return;
      setState(() {
        gerbangX -= 8; 
        bgOffset -= 2; 

        if (gerbangX > 60 && gerbangX < 120) {
          _cekTabrakan();
        }

        if (gerbangX < -150) {
          _buatMisiBaru();
        }
      });
    });
  }

  void _cekTabrakan() {
    var gerbangDitabrak = daftarGerbang.firstWhere((g) => g.jalur == jalurKarakter);

    double nilaiMisi = pecahanMisi['p']! / pecahanMisi['y']!;
    double nilaiGerbang = gerbangDitabrak.p / gerbangDitabrak.y;

    if ((nilaiMisi - nilaiGerbang).abs() > 0.01) {
      _gameOver();
    } else {
      if (gerbangX < 75 && gerbangX > 65) {
        AudioHelper.playSFX('sfx_benar.mp3');
        
        // --- UPGRADE KINERJA: AKTIFKAN SPARKLE DI JALUR YANG BENAR ---
        setState(() {
          skor += 20;
          isSparkleActive = true;
          jalurSparkle = jalurKarakter;
        });

        // Matikan efek sparkle setelah 1 detik agar tidak mengambang terus
        Timer(const Duration(milliseconds: 1000), () {
          if (mounted) {
            setState(() => isSparkleActive = false);
          }
        });
      }
    }
  }

  void _gameOver() {
    gameTimer?.cancel();
    AudioHelper.playSFX('sfx_salah.mp3');
    setState(() => isGameOver = true);
  }

  void _pindahJalur(int targetJalur) {
    if (isGameOver) return;
    if (jalurKarakter != targetJalur) {
      setState(() {
        AudioHelper.playSFX('sfx_klik.mp3');
        jalurKarakter = targetJalur;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!sudahInitialSize) {
      gerbangX = MediaQuery.of(context).size.width + 100;
      sudahInitialSize = true;
    }

    double screenHeight = MediaQuery.of(context).size.height;
    bool isMobileLandscape = screenHeight < 500;

    double tinggiGerbang = isMobileLandscape ? 100 : 140;
    double lebarGerbang = isMobileLandscape ? 80 : 100;
    double ukuranKarakter = isMobileLandscape ? 90 : 130;

    double topJalurAtas = isMobileLandscape ? 50 : 120;
    double topJalurBawahGerbang = isMobileLandscape ? screenHeight - 140 : screenHeight - 280;
    double bottomJalurBawahKarakter = isMobileLandscape ? 35 : 120;
    double topJalurAtasKarakter = isMobileLandscape ? 25 : screenHeight - 250;

    // Hitung posisi vertikal sparkle agar lurus seimbang dengan tinggi gerbang
    double topPosisiSparkle = jalurSparkle == 0 
        ? topJalurAtas - 20 
        : topJalurBawahGerbang - 20;

    FocusScope.of(context).requestFocus(_focusNode);

    return Scaffold(
      body: KeyboardListener(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: (KeyEvent event) {
          if (event is KeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _pindahJalur(0); 
            } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _pindahJalur(1); 
            }
          }
        },
        child: GestureDetector(
          onTap: () {
            _pindahJalur(jalurKarakter == 1 ? 0 : 1);
          },
          child: Stack(
            children: [
              // 1. BACKGROUND GRADASI LANGIT
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade400, Colors.blue.shade100, Colors.white],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              // AWAN PARALLAX
              Positioned(
                left: bgOffset % 800 - 200,
                top: isMobileLandscape ? 30 : 80,
                child: Opacity(opacity: 0.4, child: Icon(Icons.cloud, size: isMobileLandscape ? 100 : 180, color: Colors.white)),
              ),

              // 2. GERBANG-GERBANG (PULAU MELAYANG)
              ...daftarGerbang.map((g) => Positioned(
                left: gerbangX,
                top: g.jalur == 0 ? topJalurAtas : topJalurBawahGerbang,
                child: _buildIslandGate(g, lebarGerbang, tinggiGerbang, isMobileLandscape),
              )).toList(),

              // 3. KARAKTER LARI
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                bottom: jalurKarakter == 1 ? bottomJalurBawahKarakter : (isMobileLandscape ? null : topJalurAtasKarakter),
                top: (jalurKarakter == 0 && isMobileLandscape) ? topJalurAtasKarakter : null,
                left: isMobileLandscape ? 120 : 80,
                child: Column(
                  children: [
                    _buildMisiBubble(isMobileLandscape),
                    Lottie.asset(
                      'assets/lottie/karakter_lari.json', 
                      width: ukuranKarakter,
                      errorBuilder: (context, error, stackTrace) => 
                        Icon(Icons.directions_run, size: isMobileLandscape ? 60 : 100, color: Colors.white),
                    ),
                  ],
                ),
              ),

              // --- UPGRADE STRATEGIS: EMBED EFEK SPARKLE SAAT BERHASIL MENABRAK ---
              if (isSparkleActive)
                Positioned(
                  left: isMobileLandscape ? 140 : 100, // Dimunculkan tepat di area depan posisi lari karakter
                  top: topPosisiSparkle,
                  child: Lottie.asset(
                    'assets/lottie/sparkle.json',
                    width: isMobileLandscape ? 160 : 220,
                    height: tinggiGerbang + 40,
                    fit: BoxFit.contain,
                  ),
                ),

              // 4. UI OVERLAY (SKOR + KONTROL HUBUNGAN)
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          TombolKenyal(
                            onPressed: () {
                              AudioHelper.playBGM('bgm_game.mp3');
                              Navigator.pop(context);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(10), 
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
                              child: const Icon(Icons.eco_rounded, color: Colors.blueAccent, size: 24),
                            ),
                          ),
                          const SizedBox(width: 15),
                          
                          _buildGlassCard(
                            child: Text("SKOR: $skor", 
                              style: TextStyle(fontSize: isMobileLandscape ? 16 : 22, fontWeight: FontWeight.w900, color: Colors.blue)),
                          ),
                        ],
                      ),
                      
                      Text(
                        isMobileLandscape ? "TAP LAYAR UNTUK PINDAH JALUR!" : "GUNAKAN TOMBOL PANAH ⬆ ⬇ / TAP UNTUK PINDAH!", 
                        style: TextStyle(
                          color: Colors.white, 
                          fontWeight: FontWeight.bold, 
                          fontSize: isMobileLandscape ? 12 : 14,
                          shadows: const [Shadow(blurRadius: 5, color: Colors.black38)]
                        )
                      ),
                    ],
                  ),
                ),
              ),

              if (isGameOver) _buildGameOverOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIslandGate(GerbangRunner g, double w, double h, bool isMobile) {
    return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.blue.shade800, width: isMobile ? 4 : 6),
        boxShadow: [
          BoxShadow(color: Colors.blue.withOpacity(0.2), blurRadius: 15, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("${g.p}", style: TextStyle(fontSize: isMobile ? 20 : 28, fontWeight: FontWeight.w900, color: Colors.blue)),
          Container(width: w * 0.5, height: isMobile ? 3 : 5, color: Colors.blue, margin: const EdgeInsets.symmetric(vertical: 4)),
          Text("${g.y}", style: TextStyle(fontSize: isMobile ? 20 : 28, fontWeight: FontWeight.w900, color: Colors.blue)),
        ],
      ),
    );
  }

  Widget _buildMisiBubble(bool isMobile) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 18, vertical: isMobile ? 5 : 10),
      margin: EdgeInsets.only(bottom: isMobile ? 4 : 12),
      decoration: BoxDecoration(
        color: Colors.yellow.shade700,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: isMobile ? 2 : 3),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
      ),
      child: Text(
        "CARI: ${pecahanMisi['p']}/${pecahanMisi['y']}",
        style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white, fontSize: isMobile ? 12 : 16),
      ),
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: child,
    );
  }

  Widget _buildGameOverOverlay() {
    return Container(
      color: Colors.blue.shade900.withOpacity(0.85),
      width: double.infinity,
      height: double.infinity, 
      child: Center(
        child: SingleChildScrollView( 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                'assets/lottie/game_over.json',
                height: 140, 
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 10),
              
              const Text(
                "PERMAINAN SELESAI", 
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 1)
              ),
              const SizedBox(height: 5),
              
              Text(
                "Kamu berhasil mengumpulkan $skor poin!", 
                style: const TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold)
              ),
              const SizedBox(height: 25),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildActionBtn("MAIN LAGI", Colors.yellow.shade800, Colors.white, () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const FractionRunnerScreen()));
                  }),
                  const SizedBox(width: 15),
                  _buildActionBtn("KELUAR", Colors.white, Colors.blue.shade900, () => Navigator.pop(context)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionBtn(String label, Color bg, Color text, VoidCallback onTap) {
    return SizedBox(
      width: 220,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: text,
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: onTap,
        child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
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