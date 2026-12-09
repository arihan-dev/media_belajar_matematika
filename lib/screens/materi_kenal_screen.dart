import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'materi_banding_screen.dart';
import '../helpers/user_data.dart';

class MateriKenalScreen extends StatefulWidget {
  const MateriKenalScreen({super.key});

  @override
  State<MateriKenalScreen> createState() => _MateriKenalScreenState();
}

class _MateriKenalScreenState extends State<MateriKenalScreen> {
  final ScrollController _scrollController = ScrollController();
  final DateTime _waktuMasuk = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND DINAMIS
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pink.shade200, Colors.pink.shade50, Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(top: -50, right: -50, child: _buildBgCircle(200, Colors.white24)),
          Positioned(bottom: 100, left: -80, child: _buildBgCircle(250, Colors.pink.shade100.withOpacity(0.3))),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),

                Expanded(
                  child: ListView(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildHeroSection(),
                      const SizedBox(height: 30),

                      _buildSectionTitle("Siapa Name Mereka?", Icons.face_rounded),
                      _buildAnatomiCard(),
                      const SizedBox(height: 30),

                      _buildSectionTitle("Bentuk-Bentuk Pecahan", Icons.category_rounded),
                      _buildBentukCard(
                        "Pecahan Biasa",
                        "Hanya ada pembilang dan penyebut. Contoh: Kamu punya 1 pizza, dipotong jadi 4, dan kamu makan 1 potong.",
                        _buildPecahanTeks(0, 1, 4, Colors.orange),
                        Colors.orange,
                        const MasterVisualPecahan(bulat: 0, pembilang: 1, penyebut: 4, size: 100, model: ModelVisual.kue, color: Colors.orange),
                      ),
                      const SizedBox(height: 15),
                      _buildBentukCard(
                        "Pecahan Campuran",
                        "Gabungan angka bulat dan pecahan. Contoh: Kamu punya 1 kue utuh DAN setengah kue lagi.",
                        _buildPecahanTeks(1, 1, 2, Colors.pink),
                        Colors.pink,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.cake, size: 60, color: Colors.brown),
                            Text(" + ", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.pink.shade700)),
                            const MasterVisualPecahan(bulat: 0, pembilang: 1, penyebut: 2, size: 80, model: ModelVisual.kue, color: Colors.pink),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      _buildSectionTitle("Rahasia Mengubah Pecahan", Icons.auto_fix_high_rounded),
                      _buildTransformationTutorial(),
                      const SizedBox(height: 50),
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

  // --- WIDGET HELPER KHUSUS PENULISAN PECAHAN VERTIKAL ---
  Widget _buildPecahanTeks(int bulat, int pembilang, int penyebut, Color color, {double fontSize = 24}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (bulat > 0) 
          Text("$bulat ", style: TextStyle(fontSize: fontSize * 1.5, fontWeight: FontWeight.w900, color: color)),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("$pembilang", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w900, color: color)),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              height: 3,
              width: fontSize * 1.2,
              color: color,
            ),
            Text("$penyebut", style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w900, color: color)),
          ],
        ),
      ],
    );
  }

  // --- WIDGET HELPERS LAINNYA ---

  Widget _buildBgCircle(double size, Color color) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
              // 1. Hitung berapa detik anak sudah berada di dalam halaman ini
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah sudah memenuhi syarat membaca (misal 60 detik)
              // Dan pastikan juga kalau materi berikutnya memang belum pernah terbuka
              if (durasiBelajar >= 60 && !UserData.isMateriUnlocked('materi_banding_screen')) {
                
                // Sukses! Tembak database lokal untuk membuka gerbang Materi 2
                await UserData.unlockNextMateri('materi_banding_screen');
                await UserData.updateProgres('materi_kenal_screen');

                // Tampilkan dialog pop-up apresiasi sebelum benar-benar keluar
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.pink.shade50,
                      title: const Text("Hore! Hebat Sekali 🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.pink)),
                      content: const Text(
                        "Kamu sudah berhasil memahami konsep awal pecahan! \n\nGerbang Materi 2: 'Banding & Urut' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.pink, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup pop up dialog
                              Navigator.pop(context); // Pulang ke Peta Materi
                            },
                            child: const Text("YUK LANJUT!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                          ),
                        )
                      ],
                    ),
                  );
                }
              } else {
                // Jika waktu belajar belum cukup, atau materi memang sudah terbuka sebelumnya,
                // Langsung pop keluar biasa tanpa memunculkan dialog pop-up lagi.
                Navigator.pop(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Area klik jempol luas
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
              child: Icon(Icons.pets_rounded, color: Colors.pink.shade800, size: 26),
            ),
          ),
          
          const Expanded(
            child: Text(
              "MENGENAL PECAHAN",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.pink, letterSpacing: 1.2, fontFamily: 'Quicksand'),
            ),
          ),
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return _buildBubblyCard(
      color: Colors.pink,
      child: Column(
        children: [
          Lottie.asset('assets/lottie/kue_animasi.json', width: 150, errorBuilder: (c, e, s) => const Icon(Icons.cake, size: 100, color: Colors.pink)),
          const Text("Apa itu Pecahan?", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.pink)),
          const SizedBox(height: 10),
          const Text(
            "Pecahan adalah bagian dari sesuatu yang utuh. Bayangkan kamu punya satu batang coklat besar, lalu kamu membaginya dengan temanmu. Potongan yang kamu pegang itulah yang disebut pecahan!",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildAnatomiCard() {
    return _buildBubblyCard(
      color: Colors.blue,
      child: Column(
        children: [
          const Text("Susunan Angka Pecahan", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 25),
          _buildAnatomiPart("3", "PEMBILANG", "Bagian yang kita ambil", Colors.blue),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 15),
            height: 6, width: 180,
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)),
          ),
          _buildAnatomiPart("4", "PENYEBUT", "Total semua potongan", Colors.orange),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.blue.shade100)),
            child: const Text(
              "💡 Ingat! Atas itu Pembilang, Bawah itu Penyebut. Jangan tertukar ya!",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildAnatomiPart(String angka, String label, String sub, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 60, height: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 4)),
          child: Text(angka, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 18)),
            Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          ],
        )
      ],
    );
  }

  Widget _buildTransformationTutorial() {
    return _buildBubblyCard(
      color: Colors.purple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text("Cara Mengubah ke Pecahan Biasa", 
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.purple)),
          ),
          const SizedBox(height: 25),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)),
              child: _buildPecahanTeks(2, 1, 3, Colors.blue, fontSize: 30),
            ),
          ),
          const SizedBox(height: 30),
          _buildStepRow("1", "KALIKAN!", "Kalikan angka bulat dengan penyebut bawah.", "2 x 3 = 6", Colors.orange),
          _buildStepDivider(),
          _buildStepRow("2", "TAMBAHKAN!", "Tambahkan hasilnya dengan pembilang atas.", "6 + 1 = 7", Colors.green),
          _buildStepDivider(),
          _buildStepRow("3", "SELESAI!", "Angka 7 jadi pembilang baru, penyebut tetap 3.", "", Colors.blue, 
            customMath: _buildPecahanTeks(0, 7, 3, Colors.blue, fontSize: 20)),
          const SizedBox(height: 30),
          _buildFormulaBox(),
        ],
      ),
    );
  }

  Widget _buildFormulaBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.purple.shade200, width: 2)
      ),
      child: Column(
        children: [
          const Text("Rumus Ajaib:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("(", style: TextStyle(fontSize: 30, color: Colors.purple)),
                const Column(
                  children: [
                    Text("Bulat", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
                    Text("x", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text("Bawah", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                  ],
                ),
                const Text(") + ", style: TextStyle(fontSize: 25, color: Colors.purple)),
                const Text("Atas", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 20)),
                const SizedBox(width: 10),
                const Text("=", style: TextStyle(fontSize: 25)),
                const SizedBox(width: 10),
                _buildPecahanTeks(0, 100, 100, Colors.purple, fontSize: 14), 
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepRow(String no, String title, String desc, String math, Color col, {Widget? customMath}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40, height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: col, shape: BoxShape.circle),
          child: Text(no, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: col)),
              Text(desc, style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w500)),
              const SizedBox(height: 8),
              if (math.isNotEmpty || customMath != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: col.withOpacity(0.1), borderRadius: BorderRadius.circular(10), border: Border.all(color: col.withOpacity(0.2))),
                  child: customMath ?? Text(math, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: col)),
                ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildStepDivider() {
    return Container(
      margin: const EdgeInsets.only(left: 20, top: 5, bottom: 5),
      height: 25, width: 3,
      decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(5)),
    );
  }

  Widget _buildBentukCard(String judul, String desc, Widget pecahanVisual, Color col, Widget visual) {
    return _buildBubblyCard(
      color: col,
      child: Column(
        children: [
          Text(judul, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: col)),
          const SizedBox(height: 15),
          visual,
          const SizedBox(height: 15),
          Text(desc, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 15),
          pecahanVisual,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.pink, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 15),
          Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: color.withOpacity(0.3), width: 4),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 8)),
        ],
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