import 'package:flutter/material.dart';
import '../helpers/audio_helper.dart';
import '../core/pecahan_helper.dart';
import '../helpers/user_data.dart';

class MateriKaliScreen extends StatefulWidget {
  const MateriKaliScreen({super.key});

  @override
  State<MateriKaliScreen> createState() => _MateriKaliScreenState();
}

class _MateriKaliScreenState extends State<MateriKaliScreen> {
  final DateTime _waktuMasuk = DateTime.now();
  int p1 = 1, y1 = 2; // Biru
  int p2 = 2, y2 = 3; // Kuning

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  @override
  Widget build(BuildContext context) {
    // 1. HITUNG HASIL MURNI
    int resPMurni = p1 * p2;
    int resYMurni = y1 * y2;

    // 2. HITUNG PENYEDERHANAAN
    var hasilSederhana = PecahanHelper.kali(p1, y1, p2, y2);
    int resPSederhana = hasilSederhana['p']!;
    int resYSederhana = hasilSederhana['y']!;
    bool bisaDisederhanakan = resPMurni != resPSederhana;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade100, Colors.white, Colors.purple.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          _buildDecorativeElements(),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildVisualLab(),

                        const SizedBox(height: 25),

                        _buildReadingGuide(resPMurni, resYMurni),

                        const SizedBox(height: 25),

                        // LANGKAH HITUNG DETAIL DENGAN RUMUS JELAS LURUS
                        _buildCalculationSteps(resPMurni, resYMurni, resPSederhana, resYSederhana, bisaDisederhanakan),

                        const SizedBox(height: 25),

                        Row(
                          children: [
                            Expanded(child: _controlPecahan("KERTAS A", 1, p1, y1, Colors.blue)),
                            const SizedBox(width: 15),
                            Expanded(child: _controlPecahan("KERTAS B", 2, p2, y2, Colors.orange)),
                          ],
                        ),
                        const SizedBox(height: 40),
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

  // --- UI ELEMENTS ---

  Widget _buildDecorativeElements() {
    return Stack(
      children: [
        Positioned(top: 80, left: -20, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.7))),
        Positioned(top: 200, right: 20, child: Icon(Icons.star, size: 30, color: Colors.orange.withOpacity(0.2))),
        Positioned(bottom: 150, left: 10, child: Icon(Icons.circle, size: 20, color: Colors.purple.withOpacity(0.1))),
        Positioned(bottom: 100, right: -10, child: Icon(Icons.cloud, size: 120, color: Colors.white.withOpacity(0.6))),
        _buildFloatingDots(),
      ],
    );
  }

  Widget _buildFloatingDots() {
    return Stack(
      children: List.generate(5, (i) => Positioned(
        top: 100.0 * (i + 1),
        left: (i % 2 == 0) ? 20 : 350,
        child: Icon(Icons.auto_awesome, size: 15, color: Colors.blue.withOpacity(0.2)),
      )),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DENGAN SILENT DETECTOR ---
          TombolKenyal(
            label: "Materi",
            onPressed: () async {
              // 1. Hitung berapa detik anak berada di dalam lab perkalian ini
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah gerbang Materi Pembagian (Materi 6) masih terkunci
              bool belumTerbuka = UserData.isMateriUnlocked('materi_bagi_screen') == false;

              // 3. Jika sudah bereksperimen minimal 60 detik dan gerbang berikutnya masih tergembok
              if (durasiBelajar >= 60 && belumTerbuka) {
                
                // Sukses! Buka gerbang Materi 6 (Pembagian)
                await UserData.unlockNextMateri('materi_bagi_screen');
                await UserData.updateProgres('materi_kali_screen');

                // Tampilkan pop-up dialog ilmuwan cilik yang sukses mengalikan pecahan
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.blue.shade50,
                      title: const Text("Ilmuwan Cilik Hebat! 🧪🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.blue)),
                      content: const Text(
                        "Kamu sukses melipatgandakan porsi pecahan di dalam laboratorium!\n\nGerbang Materi 6: 'Pembagian Pecahan' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup dialog pop-up
                              Navigator.pop(context); // Kembali ke Peta Materi dengan gembok menyala ceria
                            },
                            child: const Text("LANJUT PETUALANGAN!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                          ),
                        )
                      ],
                    ),
                  );
                }
              } else {
                // Jika waktu belum genap 60 detik, langsung biarkan keluar biasa tanpa gembok baru
                Navigator.pop(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Area sentuh hitbox luas anti meleset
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
              child: const Icon(Icons.pets_rounded, color: Colors.blue, size: 24),
            ),
          ),
          
          const Expanded(
            child: Text(
              "LAB PERKALIAN", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.blue, letterSpacing: 2, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer sisi kanan agar tulisan judul berdiri presisi lurus di tengah layar
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildVisualLab() {
    return _buildBubblyCard(
      color: Colors.blue,
      child: Column(
        children: [
          const Text("ARSIR SILANG KERTAS", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.blue)),
          const SizedBox(height: 20),
          Container(
            width: 200, height: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.blue.shade900, width: 4),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(11),
              child: CustomPaint(painter: MultiplyGridPainter(p1, y1, p2, y2)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadingGuide(int pm, int ym) {
    int kotakPutih = (y1 - p1) * (y2 - p2);
    int kotakBiruSisa = (p1 * y2) - pm;
    int kotakKuningSisa = (p2 * y1) - pm;

    return _buildBubblyCard(
      color: Colors.teal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("CARA MEMBACA GAMBAR:", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.teal, fontSize: 14)),
          const Divider(),
          
          _guideRow(Colors.blue.withOpacity(0.5), "Warna Biru", "Bagian Kertas A ($kotakBiruSisa Kotak)"),
          const SizedBox(height: 6),
          _guideRow(Colors.orange.withOpacity(0.5), "Warna Kuning", "Bagian Kertas B ($kotakKuningSisa Kotak)"),
          const SizedBox(height: 6),
          _guideRow(Colors.green, "Warna Hijau", "Hasil tumpukan Kertas A & B ($pm dari $ym Kotak)"),
          const SizedBox(height: 6),
          _guideRow(Colors.white, "Warna Putih", "Bagian kosong tidak terpakai ($kotakPutih Kotak)", border: true),
          
          const Divider(height: 20),
          Center(
            child: Text("Jadi, jawabannya adalah $pm/$ym", 
              style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.green, fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _guideRow(Color c, String t, String d, {bool border = false}) {
    return Row(
      children: [
        Container(
          width: 14, 
          height: 14, 
          decoration: BoxDecoration(
            color: c, 
            borderRadius: BorderRadius.circular(4),
            border: border ? Border.all(color: Colors.grey.shade400, width: 1.5) : null,
          ),
        ),
        const SizedBox(width: 10),
        Text("$t: ", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
        Expanded(child: Text(d, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.black87))),
      ],
    );
  }

  Widget _buildCalculationSteps(int pm, int ym, int ps, int ys, bool canShrink) {
    return _buildBubblyCard(
      color: Colors.purple,
      child: Column(
        children: [
          const Text("LANGKAH HITUNG RAHASIA", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.purple)),
          const SizedBox(height: 10),
          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.purple.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "⭐ Perkalian pecahan itu mudah! Caranya lurus:\n"
              "Angka Atas × Angka Atas  dan  Angka Bawah × Angka Bawah",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.purple, height: 1.3),
            ),
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _pecahanNotasi(p1, y1, Colors.blue),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Icon(Icons.close, size: 16)),
              _pecahanNotasi(p2, y2, Colors.orange),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text("=", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
              
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("$p1 × $p2", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.purple)),
                  Container(width: 55, height: 2, color: Colors.purple, margin: const EdgeInsets.symmetric(vertical: 4)),
                  Text("$y1 × $y2", style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.purple)),
                ],
              ),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text("=", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
              _pecahanNotasi(pm, ym, Colors.green),
            ],
          ),
          
          if (canShrink) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Icon(Icons.arrow_downward, color: Colors.purple, size: 20),
            ),
            const Text("Disederhanakan menjadi:", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 5),
            _pecahanNotasi(ps, ys, Colors.purple, isResult: true),
          ],
        ],
      ),
    );
  }

  Widget _pecahanNotasi(int p, int y, Color c, {bool isResult = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("$p", style: TextStyle(fontSize: isResult ? 24 : 18, fontWeight: FontWeight.w900, color: c)),
        Container(width: 30, height: 3, color: c, margin: const EdgeInsets.symmetric(vertical: 4)),
        Text("$y", style: TextStyle(fontSize: isResult ? 24 : 18, fontWeight: FontWeight.w900, color: c)),
      ],
    );
  }

  Widget _controlPecahan(String label, int idx, int p, int y, Color color) {
    return _buildBubblyCard(
      color: color,
      child: Column(
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 12)),
          const Divider(),
          _counter("Atas", p, (v) => _update(idx, 1, v), color),
          _counter("Bawah", y, (v) => _update(idx, 2, v), color),
        ],
      ),
    );
  }

  Widget _counter(String t, int v, Function(int) onChg, Color c) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(onPressed: () => onChg(-1), icon: const Icon(Icons.remove_circle_outline, size: 18, color: Colors.red)),
        Text("$v", style: const TextStyle(fontWeight: FontWeight.bold)),
        IconButton(onPressed: () => onChg(1), icon: const Icon(Icons.add_circle_outline, size: 18, color: Colors.green)),
      ],
    );
  }

  void _update(int idx, int type, int d) {
    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      if (idx == 1) {
        if (type == 1) p1 = (p1 + d).clamp(1, y1);
        if (type == 2) y1 = (y1 + d).clamp(1, 6);
        if (p1 > y1) p1 = y1;
      } else {
        if (type == 1) p2 = (p2 + d).clamp(1, y2);
        if (type == 2) y2 = (y2 + d).clamp(1, 6);
        if (p2 > y2) p2 = y2;
      }
    });
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.4), width: 3),
        boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: child,
    );
  }
}

class MultiplyGridPainter extends CustomPainter {
  final int p1, y1, p2, y2;
  MultiplyGridPainter(this.p1, this.y1, this.p2, this.y2);

  @override
  void paint(Canvas canvas, Size size) {
    double unitW = size.width / y1;
    double unitH = size.height / y2;

    final paintBlue = Paint()..color = Colors.blue.withOpacity(0.35);
    final paintYellow = Paint()..color = Colors.orange.withOpacity(0.35);
    final paintGreen = Paint()..color = Colors.green.withOpacity(0.85);
    final paintLine = Paint()..color = Colors.black26..style = PaintingStyle.stroke..strokeWidth = 1.5;

    canvas.drawRect(Rect.fromLTWH(0, 0, unitW * p1, size.height), paintBlue);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, unitH * p2), paintYellow);
    canvas.drawRect(Rect.fromLTWH(0, 0, unitW * p1, unitH * p2), paintGreen);

    for (int i = 0; i <= y1; i++) {
      canvas.drawLine(Offset(i * unitW, 0), Offset(i * unitW, size.height), paintLine);
    }
    for (int i = 0; i <= y2; i++) {
      canvas.drawLine(Offset(0, i * unitH), Offset(size.width, i * unitH), paintLine);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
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