import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart'; 
import '../helpers/audio_helper.dart';

// Import semua game
import 'game_pecahan_screen.dart'; 
import 'game/pizza_slicer_screen.dart';
import 'game/fraction_balancer_screen.dart';
import 'game/merge_cake_screen.dart';
import 'game/fraction_runner_screen.dart';

class GameMenuScreen extends StatefulWidget {
  const GameMenuScreen({super.key});

  @override
  State<GameMenuScreen> createState() => _GameMenuScreenState();
}

class _GameMenuScreenState extends State<GameMenuScreen> {
  
  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_game.mp3');
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _navigasiGame(BuildContext context, Widget screen) {
    AudioHelper.playSFX('sfx_klik.mp3');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    ).then((_) {
      AudioHelper.playBGM('bgm_game.mp3');
    });
  }

  @override
  Widget build(BuildContext context) {
    double lebarLayar = MediaQuery.of(context).size.width;
    int jumlahKolom = lebarLayar > 900 ? 4 : (lebarLayar > 600 ? 3 : 2);
    double rasioKartu = lebarLayar > 600 ? 1.0 : 0.85;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI CERIA
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade200, Colors.white, Colors.orange.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 2. ORNAMEN DEKORASI
          Positioned(top: -40, left: -40, child: _buildBgCircle(200, Colors.blue.withOpacity(0.1))),
          Positioned(bottom: -80, right: -80, child: _buildBgCircle(300, Colors.orange.withOpacity(0.1))),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(context, lebarLayar),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Pilih tantanganmu dan kumpulkan poin!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      color: Colors.blueGrey.shade700,
                      fontSize: lebarLayar > 600 ? 16 : 14,
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                Lottie.asset(
                  'assets/lottie/rocket_launch.json',
                  height: 130, 
                  fit: BoxFit.contain,
                ),

                Expanded(
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: GridView.count(
                        padding: const EdgeInsets.fromLTRB(25, 5, 25, 40),
                        crossAxisCount: jumlahKolom,
                        mainAxisSpacing: 25,
                        crossAxisSpacing: 25,
                        childAspectRatio: rasioKartu,
                        physics: const BouncingScrollPhysics(),
                        children: [
                          _buildGameCard(context, "Cari Pasangan", "Latih Ingatan", Icons.psychology_rounded, Colors.green, const GamePecahanScreen(), lebarLayar),
                          _buildGameCard(context, "Pizza Slicer", "Potong Pizza", Icons.local_pizza_rounded, Colors.orange, const PizzaSlicerScreen(), lebarLayar),
                          _buildGameCard(context, "Balancer", "Timbangan Pas", Icons.balance_rounded, Colors.purple, const FractionBalancerScreen(), lebarLayar),
                          _buildGameCard(context, "Merge Cake", "Gabung Kue", Icons.bakery_dining_rounded, Colors.pink, const MergeCakeScreen(), lebarLayar),
                          _buildGameCard(context, "Runner", "Lari & Tangkap", Icons.directions_run_rounded, Colors.blue, const FractionRunnerScreen(), lebarLayar),
                        ],
                      ),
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

  // --- WIDGET HELPER ---

  Widget _buildHeader(BuildContext context, double lebar) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DAUN BIRU KENYAL ---
          TombolKenyal(
            label: "Home",
            onPressed: () {
              AudioHelper.playBGM('bgm_menu.mp3');
              Navigator.pop(context);
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Hitbox luas anti-meleset
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Berwarna biru langit pastel semi transparan layaknya gelembung sabun ajaib
                color: Colors.blue.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Icon(Icons.eco_rounded, color: Colors.blue.shade800, size: 26),
            ),
          ),
          
          Expanded(
            child: Text(
              "ARENA BERMAIN",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: lebar > 600 ? 36 : 26, 
                fontWeight: FontWeight.w900, 
                color: Colors.blue, 
                letterSpacing: 2.0,
              ),
            ),
          ),
          // Balancer di sebelah kanan agar teks "ARENA BERMAIN" presisi di tengah simetris
          const SizedBox(width: 50), 
        ],
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, String title, String sub, IconData icon, Color color, Widget screen, double lebar) {
    bool isMobile = lebar < 600;

    return InkWell(
      onTap: () => _navigasiGame(context, screen),
      borderRadius: BorderRadius.circular(35),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          border: Border.all(color: color.withOpacity(0.3), width: 3),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15), 
              blurRadius: 15, 
              offset: const Offset(0, 8)
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isMobile ? 75 : 95,
              height: isMobile ? 75 : 95,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1), 
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: isMobile ? 38 : 50, color: color),
            ),
            SizedBox(height: isMobile ? 12 : 18),
            Text(
              title.toUpperCase(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w900, 
                fontSize: isMobile ? 14 : 17, 
                color: color,
                letterSpacing: 0.5,
              ),
            ),
            if (!isMobile) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  sub,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 12, 
                    color: Colors.blueGrey.shade400, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildBgCircle(double size, Color color) {
    return Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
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