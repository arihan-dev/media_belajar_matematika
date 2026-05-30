import 'dart:math';
import 'package:flutter/material.dart';
import '../../helpers/audio_helper.dart';
import '../materi_banding_screen.dart'; 

class FractionBalancerScreen extends StatefulWidget {
  const FractionBalancerScreen({super.key});

  @override
  State<FractionBalancerScreen> createState() => _FractionBalancerScreenState();
}

class _FractionBalancerScreenState extends State<FractionBalancerScreen> {
  int skor = 0;
  late int pTarget, yTarget;
  List<Map<String, int>> isiTimbanganKanan = [];
  
  final List<Map<String, int>> opsiBalok = [
    {'p': 1, 'y': 2},
    {'p': 1, 'y': 4},
    {'p': 1, 'y': 8},
  ];

  @override
  void initState() {
    super.initState();
    _buatLevelBaru();
    WidgetsBinding.instance.addPostFrameCallback((_) => _tampilkanPanduan());
  }

  void _buatLevelBaru() {
    setState(() {
      isiTimbanganKanan.clear();
      List<Map<String, int>> targets = [
        {'p': 1, 'y': 2},
        {'p': 3, 'y': 4},
        {'p': 1, 'y': 1},
        {'p': 5, 'y': 8},
      ];
      var t = targets[Random().nextInt(targets.length)];
      pTarget = t['p']!;
      yTarget = t['y']!;
    });
  }

  double get _beratKiri => pTarget / yTarget;
  double get _beratKanan {
    double total = 0;
    for (var item in isiTimbanganKanan) {
      total += item['p']! / item['y']!;
    }
    return total;
  }

  void _tambahBalok(Map<String, int> balok) {
    if (_beratKanan >= 1.5) return; 
    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      isiTimbanganKanan.add(balok);
    });

    if ((_beratKiri - _beratKanan).abs() < 0.001) {
      AudioHelper.playSFX('sfx_benar.mp3');
      Future.delayed(const Duration(seconds: 1), () {
        setState(() => skor += 15);
        _buatLevelBaru();
      });
    }
  }

  void _tampilkanPanduan() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: const Text("Misi Timbangan Ajaib! ⚖️", 
          textAlign: TextAlign.center, 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Hai Penjelas Cilik! Di sini kita akan belajar tentang Pecahan Senilai.\n\n"
              "1. Lihat berat di timbangan MERAH (Target).\n"
              "2. Masukkan balok BIRU sampai beratnya SAMA.\n"
              "3. Kamu bisa gabungkan beberapa balok kecil untuk menyamai balok besar!",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images/timbangan.png', 
              height: 100,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.balance, size: 80, color: Colors.orange);
              },
            ), 
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, shape: const StadiumBorder()),
              onPressed: () => Navigator.pop(context),
              child: const Text("AKU MENGERTI!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double selisih = _beratKiri - _beratKanan;
    double sudutTimbangan = selisih.clamp(-0.5, 0.5) * 0.5;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND DINAMIS (Laboratorium Robot - Ungu)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade200, Colors.white, Colors.blue.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          Positioned(top: 100, left: 20, child: _buildDecoration(50, Colors.white30)),
          Positioned(bottom: 200, right: 40, child: _buildDecoration(80, Colors.purple.withOpacity(0.1))),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                
                _buildInfoBanner(),

                // --- AREA TIMBANGAN ---
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedRotation(
                          turns: sudutTimbangan / (2 * pi),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.elasticOut,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              _buildScaleArm(),
                              
                              // Wadah Kiri
                              Positioned(
                                left: 0, top: -50,
                                child: _buildBasket("TARGET", Colors.red, [
                                  MasterVisualPecahan(bulat: 0, pembilang: pTarget, penyebut: yTarget, color: Colors.red, model: ModelVisual.coklat, size: 85)
                                ]),
                              ),

                              // Wadah Kanan
                              Positioned(
                                right: 0, top: -50,
                                child: _buildBasket("MILIKMU", Colors.blue, 
                                  isiTimbanganKanan.map((e) => 
                                    Padding(
                                      padding: const EdgeInsets.all(2),
                                      child: MasterVisualPecahan(bulat: 0, pembilang: e['p']!, penyebut: e['y']!, color: Colors.blue, model: ModelVisual.coklat, size: 35),
                                    )
                                  ).toList()
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.change_history_rounded, size: 80, color: Colors.grey),
                      ],
                    ),
                  ),
                ),

                _buildControlPanel(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- KOMPONEN VISUAL ---

  Widget _buildScaleArm() {
    return Container(
      width: 320, height: 12,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.grey.shade800, Colors.grey.shade600]),
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
      ),
    );
  }

  Widget _buildBasket(String label, Color color, List<Widget> items) {
    return Column(
      children: [
        Container(
          width: 110, height: 110,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color, width: 4),
            boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10)],
          ),
          child: SingleChildScrollView( 
            child: Wrap(
              alignment: WrapAlignment.center,
              children: items,
            ),
          ),
        ),
        const SizedBox(height: 8),
        _buildLabelTag(label, color),
      ],
    );
  }

  Widget _buildLabelTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  Widget _buildInfoBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          const CircleAvatar(backgroundColor: Colors.purple, child: Icon(Icons.lightbulb, color: Colors.white)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "Tahukah kamu? ${pTarget}/${yTarget} nilainya sama dengan gabungan balok-balok di sebelah kanan!",
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      child: Column(
        children: [
          const Text("👇 TAMBAHKAN BALOK PECAHAN 👇", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.blueGrey)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: opsiBalok.map((balok) {
              return InkWell(
                onTap: () => _tambahBalok(balok),
                child: Column(
                  children: [
                    MasterVisualPecahan(bulat: 0, pembilang: balok['p']!, penyebut: balok['y']!, color: Colors.purple, model: ModelVisual.coklat, size: 50),
                    const SizedBox(height: 5),
                    Text("${balok['p']}/${balok['y']}", style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          _buildResetBtn(),
        ],
      ),
    );
  }

  Widget _buildResetBtn() {
    return TextButton.icon(
      onPressed: () => setState(() => isiTimbanganKanan.clear()),
      style: TextButton.styleFrom(backgroundColor: Colors.red.shade50, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
      icon: const Icon(Icons.refresh, color: Colors.red),
      label: const Text("Ulangi Dari Nol", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DAUN UNGU YANG KENYAL (DISESUAIKAN!) ---
          TombolKenyal(
            onPressed: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12), // Hitbox luas pas di jempol anak
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                // --- SEKARANG WARNA UNGU JELI PASTEL, SERASI DENGAN LAB! ---
                color: Colors.purple.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.eco_rounded, color: Colors.purple, size: 26),
            ),
          ),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
            ),
            child: Text(
              "SKOR: $skor",
              style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.white, fontSize: 18),
            ),
          ),

          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.purple, size: 30),
            onPressed: _tampilkanPanduan,
          ),
        ],
      ),
    );
  }

  Widget _buildDecoration(double size, Color color) {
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