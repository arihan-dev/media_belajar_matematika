import 'package:flutter/material.dart';
import '../helpers/audio_helper.dart';
import '../core/pecahan_helper.dart';
import '../helpers/user_data.dart';

class MateriDesimalScreen extends StatefulWidget {
  const MateriDesimalScreen({super.key});

  @override
  State<MateriDesimalScreen> createState() => _MateriDesimalScreenState();
}

class _MateriDesimalScreenState extends State<MateriDesimalScreen> {
  final DateTime _waktuMasuk = DateTime.now();
  int pembilang = 1;
  int penyebut = 10; // Fokus pada 10 dan 100

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  @override
  Widget build(BuildContext context) {
    String desimal = PecahanHelper.keDesimal(pembilang, penyebut, 
        digit: penyebut == 100 ? 2 : 1);

    int totalKotakArsir = (penyebut == 10) ? pembilang * 10 : pembilang;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI TEAL CERIA
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.teal.shade100, Colors.white, Colors.yellow.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // DEKORASI
          Positioned(top: 100, left: -20, child: Icon(Icons.bubble_chart, size: 100, color: Colors.teal.withOpacity(0.2))),
          Positioned(bottom: 100, right: -20, child: Icon(Icons.wb_sunny, size: 80, color: Colors.orange.withOpacity(0.1))),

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
                        // --- PAPAN PETUNJUK TAMAN KOMA ---
                        _buildPapanBantuanTamanKoma(),
                        const SizedBox(height: 15),

                        // AREA VISUALISASI GRID 100
                        _buildBubblyCard(
                          color: Colors.teal,
                          child: Column(
                            children: [
                              const Text("Berapa banyak kotak yang diwarnai?", 
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.teal)),
                              const SizedBox(height: 20),
                              
                              // Grid Visual
                              Container(
                                width: 220,
                                height: 220,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.teal.shade200, width: 4),
                                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(11),
                                  child: CustomPaint(
                                    painter: DecimalGridPainter(pembilang, penyebut),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                penyebut == 10 
                                    ? "Terarsir: $pembilang Baris Penuh ($totalKotakArsir Kotak)" 
                                    : "Terarsir: $pembilang Kotak Kecil ($totalKotakArsir Kotak)", 
                                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontSize: 13)
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // PAPAN TRANSFORMASI (Pecahan -> Desimal)
                        _buildPapanTransformasi(desimal),

                        const SizedBox(height: 20),

                        // --- KAMUS KOMA KECIL ---
                        _buildKamusKomaKecil(),
                        const SizedBox(height: 20),

                        // KONTROL INTERAKTIF
                        _buildControls(),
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
              // 1. Hitung berapa detik anak berada di halaman desimal ini
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah progres materi desimal ini memang belum pernah ditandai selesai
              bool belumSelesaiTotal = UserData.isMateriUnlocked('materi_desimal_complete') == false;

              // 3. Jika sudah membaca minimal 60 detik dan baru pertama kali menyelesaikan materi ini
              if (durasiBelajar >= 60 && belumSelesaiTotal) {
                
                // Sukses! Tandai di database lokal bahwa seluruh petualangan materi SUDAH TAMAT
                await UserData.unlockNextMateri('materi_desimal_complete');
                await UserData.updateProgres('materi_desimal_screen');

                // Tampilkan pop-up selebrasi kelulusan wisuda cilik yang megah
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.teal.shade50,
                      title: const Text("SELAMAT! KAMU JADI JUARA 🎉🏆", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.teal)),
                      content: const Text(
                        "Luar biasa! Kamu sudah menyelesaikan seluruh petualangan seru di Lab Pecahan dan Taman Koma!\n\nSekarang kamu resmi menjadi Master Pecahan Cilik! 🌟🎓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup dialog selebrasi
                              Navigator.pop(context); // Kembali ke Peta Materi dengan status bintang penuh!
                            },
                            child: const Text("LIHAT PRESTASIKU! 🎖️", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                          ),
                        )
                      ],
                    ),
                  );
                }
              } else {
                // Jika waktu belum genap 60 detik, atau sudah pernah tamat sebelumnya, langsung keluar biasa
                Navigator.pop(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Area klik luas anti-meleset
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.teal.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: const Icon(Icons.pets_rounded, color: Colors.teal, size: 24),
            ),
          ),
          
          const Expanded(
            child: Text(
              "TAMAN KOMA", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.teal, letterSpacing: 1.5, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer sisi kanan agar tulisan judul berdiri presisi lurus di tengah layar
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildPapanBantuanTamanKoma() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.teal.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.star_rounded, color: Colors.teal),
              SizedBox(width: 8),
              Text("Main di Taman Koma Yuk! 🕵️‍♂️", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.teal)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "1. Tekan tombol tipe di bawah untuk memilih porsi pecahan Persepuluh atau Perseratus.\n"
            "2. Geser tombol bulat (Slider) untuk mewarnai papan kotak di atas sesukamu.\n"
            "3. Perhatikan papan tengah, angka pecahan biasa akan disulap jadi angka koma desimal!",
            style: TextStyle(fontSize: 13, color: Colors.grey.shade800, height: 1.4, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildPapanTransformasi(String desimal) {
    return _buildBubblyCard(
      color: Colors.orange,
      child: Column(
        children: [
          const Text("Angka Berubah Sesuai Bawahnya:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text("$pembilang", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  Container(width: 40, height: 3, color: Colors.black, margin: const EdgeInsets.symmetric(vertical: 4)),
                  Text("$penyebut", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Icon(Icons.auto_fix_high, color: Colors.orange, size: 30),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.teal, width: 2),
                ),
                child: Text(desimal, style: const TextStyle(fontSize: 35, fontWeight: FontWeight.w900, color: Colors.teal)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            penyebut == 10 ? "Persepuluh = 1 angka di belakang koma" : "Perseratus = 2 angka di belakang koma",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildKamusKomaKecil() {
    return _buildBubblyCard(
      color: Colors.purple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.menu_book_rounded, color: Colors.purple),
              SizedBox(width: 8),
              Text("Kamus Koma Kecil 📖", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.purple, fontSize: 14)),
            ],
          ),
          const Divider(height: 20),
          _kamusRow("🔵 Persepuluhan (Per 10)", "Satu papan dibagi jadi 10 baris tegak. Kalau kamu warnai 1 baris penuh, nilainya sama dengan 0.1"),
          const SizedBox(height: 10),
          _kamusRow("🟡 Perseratusan (Per 100)", "Satu papan dibagi kecil-kecil jadi 100 kotak. Kalau kamu warnai 1 kotak kecil saja, nilainya sama dengan 0.01"),
        ],
      ),
    );
  }

  Widget _kamusRow(String title, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.purple)),
        const SizedBox(height: 2),
        Text(desc, style: TextStyle(fontSize: 11, color: Colors.grey.shade800, height: 1.3)),
      ],
    );
  }

  Widget _buildControls() {
    return _buildBubblyCard(
      color: Colors.teal,
      child: Column(
        children: [
          const Text("Mainkan Angkanya!", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Slider(
            value: pembilang.toDouble(),
            min: 1,
            max: penyebut.toDouble(),
            divisions: penyebut,
            activeColor: Colors.teal,
            inactiveColor: Colors.teal.shade100,
            label: "$pembilang",
            onChanged: (val) {
              AudioHelper.playSFX('sfx_klik.mp3');
              setState(() => pembilang = val.toInt());
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _tipeTombol("Persepuluhan (10)", penyebut == 10, () => setState(() { 
                penyebut = 10; 
                if(pembilang > 10) pembilang = 10; 
              })),
              const SizedBox(width: 10),
              _tipeTombol("Perseratusan (100)", penyebut == 100, () => setState(() => penyebut = 100)),
            ],
          )
        ],
      ),
    );
  }

  Widget _tipeTombol(String label, bool isSelected, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.teal),
        ),
        child: Text(label, style: TextStyle(
          fontSize: 10, 
          fontWeight: FontWeight.bold,
          color: isSelected ? Colors.white : Colors.teal
        )),
      ),
    );
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.4), width: 4),
        boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 6))],
      ),
      child: child,
    );
  }
}

class DecimalGridPainter extends CustomPainter {
  final int p, y;
  DecimalGridPainter(this.p, this.y);

  @override
  void paint(Canvas canvas, Size size) {
    double cellSize = size.width / 10;
    
    final paintFill = Paint()
      ..shader = LinearGradient(
        colors: [Colors.teal.shade300, Colors.teal.shade600],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
      
    final paintBorder = Paint()
      ..color = Colors.teal.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    int totalKotakArsir = (y == 10) ? p * 10 : p;

    for (int i = 0; i < 100; i++) {
      double x = (i % 10) * cellSize;
      double yCoord = (i ~/ 10) * cellSize;
      Rect rect = Rect.fromLTWH(x + 1, yCoord + 1, cellSize - 2, cellSize - 2);

      if (i < totalKotakArsir) {
        canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(3)), paintFill);
      } else {
        canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(3)), 
          Paint()..color = Colors.grey.shade100..style = PaintingStyle.fill);
      }
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(3)), paintBorder);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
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