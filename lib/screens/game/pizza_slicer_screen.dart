import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../helpers/audio_helper.dart';
import '../materi_banding_screen.dart';

class PizzaSlicerScreen extends StatefulWidget {
  const PizzaSlicerScreen({super.key});

  @override
  State<PizzaSlicerScreen> createState() => _PizzaSlicerScreenState();
}

class _PizzaSlicerScreenState extends State<PizzaSlicerScreen> {
  int skor = 0;
  late int pembilangTarget;
  late int penyebutTarget;
  int jumlahDipilih = 0;
  bool isCorrect = false;

  @override
  void initState() {
    super.initState();
    _buatPesananBaru();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tampilkanPanduan());
  }

  void _buatPesananBaru() {
    setState(() {
      isCorrect = false;
      jumlahDipilih = 0;
      penyebutTarget = Random().nextInt(5) + 2; 
      pembilangTarget = Random().nextInt(penyebutTarget) + 1;
    });
  }

  void _tampilkanPanduan() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        backgroundColor: Colors.orange.shade50,
        title: const Text("Halo Koki Cilik! 👨‍🍳", 
          textAlign: TextAlign.center, 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Pelanggan lapar sudah datang! Tugasmu:\n\n"
              "1. Lihat angka pesanan di papan tulis.\n"
              "2. Ketuk pizza untuk memotong sebanyak angka ATAS (Pembilang).\n"
              "3. Klik tombol SAJIKAN jika sudah pas!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 15),
            Lottie.asset('assets/lottie/koki_siap.json', height: 120, 
              errorBuilder: (c,e,s) => const Icon(Icons.restaurant_menu, size: 80, color: Colors.orange)),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: const StadiumBorder()),
              onPressed: () => Navigator.pop(context),
              child: const Text("SIAP, KAPTEN!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  void _sajikan() {
    if (jumlahDipilih == pembilangTarget) {
      AudioHelper.playSFX('sfx_benar.mp3');
      setState(() {
        skor += 10;
        isCorrect = true;
      });
      Future.delayed(const Duration(seconds: 1), () => _buatPesananBaru());
    } else {
      AudioHelper.playSFX('sfx_salah.mp3');
      String pesan = jumlahDipilih < pembilangTarget ? "Potongannya kurang! 🍕" : "Wah, kebanyakan tuh! 🍕";
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(pesan, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND DINAMIS (Dengan Pengaman)
          Container(
            decoration: BoxDecoration(
              color: Colors.orange.shade50, 
              image: DecorationImage(
                image: const AssetImage('assets/images/pantry_pattern.png'),
                repeat: ImageRepeat.repeat,
                opacity: 0.1,
                onError: (exception, stackTrace) {
                  debugPrint("Gambar background belum ada, menggunakan warna polos.");
                },
              ),
            ),
          ),
          
          // Efek Meja Kayu di Bawah
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.35,
              decoration: BoxDecoration(
                color: Colors.brown.shade400,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(50)),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20)],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                
                // 2. PAPAN PESANAN KOKI
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.brown, width: 4),
                      boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        const Icon(Icons.assignment, color: Colors.brown, size: 40),
                        Column(
                          children: [
                            const Text("MENU HARI INI", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.grey, fontSize: 12)),
                            Text(
                              "$pembilangTarget / $penyebutTarget PIZZA",
                              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.orange),
                            ),
                          ],
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // 3. AREA PIZZA (Pusat Perhatian)
                Center(
                  child: GestureDetector(
                    onTap: () {
                      if (!isCorrect) {
                        setState(() {
                          AudioHelper.playSFX('sfx_klik.mp3');
                          jumlahDipilih = (jumlahDipilih + 1) % (penyebutTarget + 1);
                        });
                      }
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Piring Putih
                        Container(
                          width: 250, height: 250,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, spreadRadius: 5)],
                          ),
                        ),
                        // Visual Pizza Berdasarkan Input
                        MasterVisualPecahan(
                          bulat: 0,
                          pembilang: jumlahDipilih,
                          penyebut: penyebutTarget,
                          color: Colors.orange.shade700,
                          model: ModelVisual.kue,
                          size: 220,
                        ),
                        // Overlay Berhasil
                        if (isCorrect)
                          Lottie.asset('assets/lottie/sparkle.json', width: 200),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  "TAP PIZZA UNTUK MEMOTONG ($jumlahDipilih/$penyebutTarget)",
                  style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.2),
                ),

                const Spacer(),

                // 4. TOMBOL SAJIKAN (Bubbly)
                Padding(
                  padding: const EdgeInsets.fromLTRB(30, 0, 30, 40),
                  child: SizedBox(
                    width: double.infinity,
                    height: 70,
                    child: ElevatedButton(
                      onPressed: isCorrect ? null : _sajikan,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.yellow.shade800,
                        foregroundColor: Colors.white,
                        elevation: 10,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        side: const BorderSide(color: Colors.white, width: 3),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.restaurant, size: 30),
                          SizedBox(width: 15),
                          Text("SAJIKAN SEKARANG!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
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

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DAUN BIRU YANG KENYAL ---
          TombolKenyal(
            onPressed: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12), // Hitbox luas pas di jempol anak
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // Berwarna biru muda jeli pastel transparan, klop dengan langit Arena Game
                color: Colors.brown.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.brown.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.eco_rounded, color: Colors.brown, size: 26),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.brown,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Text("⭐ SKOR: $skor", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18)),
          ),
          
          IconButton(
            icon: const Icon(Icons.help_center, color: Colors.brown, size: 35),
            onPressed: _tampilkanPanduan,
          ),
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