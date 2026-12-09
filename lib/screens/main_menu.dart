import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import '../helpers/audio_helper.dart';
import 'game_menu_screen.dart';
import 'materi_screen.dart';
import 'kuis_screen.dart';
import 'profil_screen.dart';
import 'panduan_screen.dart'; // --- INTEGRASI: IMPORT HALAMAN PANDUAN BARU ---

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> with SingleTickerProviderStateMixin {
  late AnimationController _floatingController;

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_menu.mp3');

    _floatingController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatingController.dispose();
    super.dispose();
  }

  // --- DIALOG TENTANG PEMBUAT + KONTAK PERSON ---
  void _showAboutDialog(BuildContext context) {
    AudioHelper.playSFX('sfx_klik.mp3');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                ),
                Positioned(
                  top: 30,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                    ),
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: Colors.blue.shade100,
                      backgroundImage: const AssetImage('assets/images/foto_ari.png'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 65), 

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const Text(
                    "Ari Handoyo",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.blue, fontFamily: 'Quicksand'),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      "Creative Developer",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blue, fontFamily: 'Quicksand'),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Divider(),
                  
                  _buildInfoRow(Icons.computer_rounded, "Informatics and Computer Technology"),
                  _buildInfoRow(Icons.location_city_rounded, "Blitar City, East Java"),
                  
                  const SizedBox(height: 10),
                  const Divider(),
                  
                  Align(
                    alignment: Alignment.center,
                    child: Text(
                      "Hubungi Saya:",
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.grey.shade700, fontFamily: 'Quicksand'),
                    ),
                  ),
                  const SizedBox(height: 5),
                  _buildContactRow(Icons.phone_android_rounded, "+62 822-4482-0757", Colors.green),
                  _buildContactRow(Icons.email_rounded, "arihandoyo460@gmail.com", Colors.redAccent),
                  
                  const SizedBox(height: 15),
                  
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange.shade100),
                    ),
                    child: const Text(
                      "\"Media ini dibuat dengan ❤️ untuk membantu adik-adip memahami matematika dengan cara yang menyenangkan!\"",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontStyle: FontStyle.italic, 
                        fontSize: 12, 
                        color: Colors.orange,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Quicksand'
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                ),
                child: const Text("Tutup", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, fontFamily: 'Quicksand')),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.w500, fontFamily: 'Quicksand')),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 10),
          SelectableText( 
            text, 
            style: TextStyle(color: Colors.grey.shade900, fontWeight: FontWeight.bold, fontSize: 13, fontFamily: 'Quicksand')
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAboutDialog(context),
        backgroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.info_outline_rounded, color: Colors.blue, size: 30),
      ),
      body: Stack(
        children: [
          // 1. BACKGROUND LANGIT GRADASI
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.lightBlue.shade200, Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 2. DEKORASI AWAN STATIS
          Positioned(top: 50, left: -20, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.5))),
          Positioned(top: 150, right: -30, child: Icon(Icons.cloud, size: 120, color: Colors.white.withOpacity(0.4))),

          // 3. ANIMASI BURUNG TERBANG MELAYANG
          Positioned(
            top: 90,
            right: 50,
            child: Opacity(
              opacity: 0.7,
              child: Lottie.asset(
                'assets/lottie/burung_terbang.json',
                height: 80,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            top: 210,
            left: 30,
            child: Opacity(
              opacity: 0.5,
              child: Lottie.asset(
                'assets/lottie/burung_terbang.json',
                height: 55,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // 4. EFEK RERUMPUTAN & ANAK BELAJAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.shade300,
                    borderRadius: const BorderRadius.vertical(top: Radius.elliptical(500, 100)),
                  ),
                ),
                Container(
                  height: 80,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green.shade500,
                    borderRadius: const BorderRadius.vertical(top: Radius.elliptical(600, 120)),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Lottie.asset(
                    'assets/lottie/anak_belajar.json',
                    height: 150,
                    errorBuilder: (context, error, stackTrace) => const SizedBox(),
                  ),
                ),
              ],
            ),
          ),

          // 5. TOMBOL EXIT Merah
          Positioned(
            top: 40,
            right: 20,
            child: TombolKenyal(
              label: "Exit",
              onPressed: () {
                AudioHelper.playSFX('sfx_klik.mp3');
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    title: const Text("Keluar Aplikasi?", style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                    content: const Text("Apakah kamu yakin ingin menyudahi petualangan matematika ini?", style: TextStyle(fontFamily: 'Quicksand')),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("TIDAK", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                      ),
                      TextButton(
                        onPressed: () => SystemNavigator.pop(),
                        child: const Text("YA, KELUAR", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                      ),
                    ],
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red.shade100.withOpacity(0.6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.shade300.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: const Icon(Icons.exit_to_app_rounded, color: Colors.redAccent, size: 26),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 30), 

                // JUDUL ANIMASI MELAYANG
                AnimatedBuilder(
                  animation: _floatingController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 10 * _floatingController.value), 
                      child: child,
                    );
                  },
                  child: Image.asset(
                    'assets/images/judul_animasi.gif', 
                    width: MediaQuery.of(context).size.width * 0.8, 
                    height: 140, 
                    fit: BoxFit.contain,
                  ),
                ),

                // MASKOT UTAMA MELAYANG
                AnimatedBuilder(
                  animation: _floatingController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, 12 * _floatingController.value),
                      child: child,
                    );
                  },
                  child: Lottie.asset(
                    'assets/lottie/animasi_utama.json',
                    height: 110,
                    fit: BoxFit.contain,
                  ),
                ),

                // DAFTAR MENU UTAMA
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      // --- UPGRADE UTAMA: TOMBOL PANDUAN AKADEMIK KHUSUS REVISI DOSEN ---
                      _buildAdventureButton(
                        context,
                        "Panduan Aplikasi",
                        "Buku Petunjuk & Kurikulum",
                        'assets/images/guide_icon.png',
                        Colors.indigo.shade400,
                        const PanduanScreen(),
                      ),
                      _buildAdventureButton(
                        context,
                        "Ayo Belajar!",
                        "Materi Seru",
                        'assets/images/book_icon.png',
                        Colors.orangeAccent,
                        const MateriScreen(),
                      ),
                      _buildAdventureButton(
                        context,
                        "Main Game",
                        "Tantangan Menarik",
                        'assets/images/game_icon.png',
                        Colors.blueAccent.shade700,
                        const GameMenuScreen(),
                      ),
                      _buildAdventureButton(
                        context,
                        "Uji Nyali",
                        "Kuis Berwaktu",
                        'assets/images/quiz_icon.png',
                        Colors.pinkAccent,
                        const KuisScreen(),
                      ),
                      _buildAdventureButton(
                        context,
                        "Profilku",
                        "Lihat Lencana",
                        'assets/images/user_icon.png',
                        Colors.tealAccent.shade700,
                        const ProfilScreen(),
                      ),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdventureButton(BuildContext context, String title, String subtitle, String imagePath, Color color, Widget destination) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: InkWell(
        onTap: () {
          AudioHelper.playSFX('sfx_klik.mp3');
          Navigator.push(context, MaterialPageRoute(builder: (context) => destination)).then((_) {
            AudioHelper.playBGM('bgm_menu.mp3');
          });
        },
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              height: 85,
              width: double.infinity,
              margin: const EdgeInsets.only(left: 35),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))],
                border: Border.all(color: color, width: 3),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 55, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color, fontFamily: 'Quicksand')),
                        Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500, fontFamily: 'Quicksand')),
                      ],
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
                  ],
                ),
              ),
            ),
            Container(
              height: 70,
              width: 70,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.stars, color: Colors.white, size: 30),
                ),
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