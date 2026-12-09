import 'package:flutter/material.dart';
import '../helpers/audio_helper.dart';
import '../core/pecahan_helper.dart';
import 'materi_banding_screen.dart'; // Untuk MasterVisualPecahan & ModelVisual
import '../helpers/user_data.dart';

class MateriBagiScreen extends StatefulWidget {
  const MateriBagiScreen({super.key});

  @override
  State<MateriBagiScreen> createState() => _MateriBagiScreenState();
}

class _MateriBagiScreenState extends State<MateriBagiScreen> {
  final DateTime _waktuMasuk = DateTime.now();
  // State Pecahan Fokus Konsep Dasar
  int p1 = 1, y1 = 2; // Jus Utama (Biru)
  int p2 = 1, y2 = 4; // Gelas Takar (Ungu)

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  @override
  Widget build(BuildContext context) {
    // 1. Hitung Hasil Murni (Kali Silang)
    int resPMurni = p1 * y2;
    int resYMurni = y1 * p2;
    
    // 2. Hasil Sederhana
    var hasilSederhana = PecahanHelper.bagi(p1, y1, p2, y2);
    int resPSed = hasilSederhana['p']!;
    int resYSed = hasilSederhana['y']!;
    bool bisaSederhana = resPMurni != resPSed || resYMurni != resYSed;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI DENGAN DEKORASI
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade100, Colors.white, Colors.blue.shade50],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),

          // ORNAMEN MELAYANG
          Positioned(top: 80, right: 30, child: Icon(Icons.bubble_chart, size: 80, color: Colors.purple.withOpacity(0.1))),
          Positioned(bottom: 120, left: 10, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.6))),
          Positioned(top: 200, left: 20, child: Icon(Icons.auto_awesome, size: 20, color: Colors.blue.withOpacity(0.2))),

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
                        // --- AREA VISUALISASI UTAMA (DAPUR JUS) ---
                        _buildVisualLab(),

                        const SizedBox(height: 25),

                        // --- PANDUAN MEMBACA EKSPERIMEN ---
                        _buildReadingGuide(),

                        const SizedBox(height: 25),

                        // --- LANGKAH HITUNG KALI-BALIK ---
                        _buildCalculationSteps(resPMurni, resYMurni, resPSed, resYSed, bisaSederhana),

                        const SizedBox(height: 25),

                        // --- KONTROL INPUT ---
                        Row(
                          children: [
                            Expanded(child: _controlPecahan("AIR UTAMA", 1, p1, y1, Colors.blue)),
                            const SizedBox(width: 15),
                            Expanded(child: _controlPecahan("GELAS TAKAR", 2, p2, y2, Colors.purple)),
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DENGAN SILENT DETECTOR ---
          TombolKenyal(
            label: "Materi",
            onPressed: () async {
              // 1. Hitung berapa detik anak berada di dalam lab pembagian ini
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah gerbang Materi Desimal (Materi 7) masih terkunci
              bool belumTerbuka = UserData.isMateriUnlocked('materi_desimal_screen') == false;

              // 3. Jika sudah bereksperimen minimal 60 detik dan gerbang berikutnya masih tergembok
              if (durasiBelajar >= 60 && belumTerbuka) {
                
                // Sukses! Buka gerbang Materi 7 (Bilangan Desimal)
                await UserData.unlockNextMateri('materi_desimal_screen');
                await UserData.updateProgres('materi_bagi_screen');

                // Tampilkan pop-up dialog robot pemandu yang sukses membagi kue sama rata
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.purple.shade50,
                      title: const Text("Fisikawan Cilik Hebat! 🔮🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.purple)),
                      content: const Text(
                        "Kamu sukses membagi porsi kue cokelat sama rata kepada semua robot!\n\nGerbang Materi Terakhir: 'Bilangan Desimal' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup dialog pop-up
                              Navigator.pop(context); // Kembali ke Peta Materi dengan gembok menyala ceria
                            },
                            child: const Text("MENUJU LEVEL PUNCAK!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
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
                color: Colors.purple.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.pets_rounded, color: Colors.purple, size: 24),
            ),
          ),
          
          const Expanded(
            child: Text(
              "LAB PEMBAGIAN", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.purple, letterSpacing: 1.5, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer sisi kanan agar teks judul berdiri tegak lurus presisi di tengah layar
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildVisualLab() {
    return _buildBubblyCard(
      color: Colors.purple,
      child: Column(
        children: [
          const Text("DAPUR JUS AJAIB", 
            style: TextStyle(fontWeight: FontWeight.w900, color: Colors.purple, fontSize: 18)),
          const SizedBox(height: 20),
          
          _buildVisualStep(
            "1. Jus yang kita punya:",
            MasterVisualPecahan(bulat: 0, pembilang: p1, penyebut: y1, color: Colors.blue, model: ModelVisual.gelas, size: 80),
            "Kita punya jus sebanyak ",
            _pecahanNotasi(p1, y1, Colors.blue),
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Icon(Icons.arrow_downward, color: Colors.grey, size: 24),
          ),

          _buildVisualStep(
            "2. Ukuran gelas takar:",
            MasterVisualPecahan(bulat: 0, pembilang: p2, penyebut: y2, color: Colors.purple, model: ModelVisual.gelas, size: 50),
            "Ukuran satu gelas kecil ",
            _pecahanNotasi(p2, y2, Colors.purple),
          ),

          const Divider(height: 40, thickness: 2),

          const Text("3. Hasilnya:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 15),
          _buildHasilTuang(p1, y1, p2, y2),
        ],
      ),
    );
  }

  Widget _buildVisualStep(String title, Widget visual, String teks, Widget pecahan) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            visual,
            const SizedBox(width: 20),
            Column(
              children: [
                Text(teks, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                const SizedBox(height: 5),
                pecahan,
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHasilTuang(int p1, int y1, int p2, int y2) {
    double hasilDesimal = (p1 / y1) / (p2 / y2);
    int jumlahGelasUtuh = hasilDesimal.floor();
    
    return Column(
      children: [
        const Text("Berapa gelas yang bisa terisi penuh?", style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic)),
        const SizedBox(height: 15),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            ...List.generate(jumlahGelasUtuh, (index) => Column(
              children: [
                MasterVisualPecahan(bulat: 0, pembilang: p2, penyebut: y2, color: Colors.green, model: ModelVisual.gelas, size: 40),
                const SizedBox(height: 4),
                Text("Gelas ${index + 1}", style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.green)),
              ],
            )),
            if (hasilDesimal > jumlahGelasUtuh)
              const Icon(Icons.more_horiz, color: Colors.grey, size: 30),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.green.shade200)),
          child: Text(
            "Air Biru cukup untuk mengisi $jumlahGelasUtuh Gelas Ungu!",
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 14),
          ),
        )
      ],
    );
  }

  Widget _buildReadingGuide() {
    return _buildBubblyCard(
      color: Colors.teal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("CARA MEMBACA EKSPERIMEN:", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.teal, fontSize: 14)),
          const Divider(),
          _guidePoint("💧", "Botol BIRU adalah jus yang kita punya sekarang."),
          _guidePoint("🥛", "Gelas UNGU adalah takaran untuk menyajikan jus."),
          _guidePoint("✅", "Kita hitung berapa kali jus di botol bisa memenuhi gelas UNGU sampai habis."),
          const SizedBox(height: 10),
          const Text(
            "💡 Membagi pecahan = Mencari 'Berapa banyak gelas kecil yang muat di dalam botol besar'.",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.teal, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _guidePoint(String emoji, String teks) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji),
          const SizedBox(width: 10),
          Expanded(child: Text(teks, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildCalculationSteps(int pm, int ym, int ps, int ys, bool canShrink) {
    return _buildBubblyCard(
      color: Colors.orange,
      child: Column(
        children: [
          const Text("JURUS KALI-BALIK (INVERSI)", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.orange)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _pecahanNotasi(p1, y1, Colors.blue),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 15), child: Text("÷", style: TextStyle(fontSize: 30, color: Colors.grey))),
              _pecahanNotasi(p2, y2, Colors.purple),
            ],
          ),
          const Icon(Icons.arrow_downward, color: Colors.orange, size: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _pecahanNotasi(p1, y1, Colors.blue),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("×", style: TextStyle(fontSize: 25, color: Colors.red, fontWeight: FontWeight.bold))),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.orange, width: 2)),
                child: _pecahanNotasi(y2, p2, Colors.purple), 
              ),
              const Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: Text("=", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold))),
              _pecahanNotasi(pm, ym, Colors.green),
            ],
          ),
          if (canShrink) ...[
            const Divider(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Hasil Sederhana: ", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                _pecahanNotasi(ps, ys, Colors.green),
                if (ps >= ys) Text(" = ${ps ~/ ys}${ps % ys != 0 ? ' ${ps % ys}/$ys' : ''}", style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.blue, fontSize: 16)),
              ],
            ),
          ]
        ],
      ),
    );
  }

  Widget _pecahanNotasi(int p, int y, Color c) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("$p", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        Container(width: 25, height: 2, color: c, margin: const EdgeInsets.symmetric(vertical: 2)),
        Text("$y", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      ],
    );
  }

  Widget _controlPecahan(String label, int idx, int p, int y, Color color) {
    return _buildBubblyCard(
      color: color,
      child: Column(
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 11)),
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
        IconButton(onPressed: () => onChg(-1), icon: const Icon(Icons.remove_circle_outline, size: 20, color: Colors.red)),
        Text("$v", style: const TextStyle(fontWeight: FontWeight.bold)),
        IconButton(onPressed: () => onChg(1), icon: const Icon(Icons.add_circle_outline, size: 20, color: Colors.green)),
      ],
    );
  }

  void _update(int idx, int type, int d) {
    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      if (idx == 1) {
        if (type == 1) p1 = (p1 + d).clamp(1, 9);
        if (type == 2) y1 = (y1 + d).clamp(1, 9);
      } else {
        if (type == 1) p2 = (p2 + d).clamp(1, 9);
        if (type == 2) y2 = (y2 + d).clamp(1, 9);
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