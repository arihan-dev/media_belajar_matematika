import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../helpers/audio_helper.dart';
import 'materi_banding_screen.dart'; 
import '../helpers/user_data.dart';

class MateriTambahScreen extends StatefulWidget {
  const MateriTambahScreen({super.key});

  @override
  State<MateriTambahScreen> createState() => _MateriTambahScreenState();
}

class _MateriTambahScreenState extends State<MateriTambahScreen> {
  final DateTime _waktuMasuk = DateTime.now();
  int b1 = 0, p1 = 1, y1 = 2;
  int b2 = 0, p2 = 1, y2 = 3;
  ModelVisual modelTerpilih = ModelVisual.kue;

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  int cariFPB(int a, int b) {
    while (b != 0) {
      int t = b;
      b = a % b;
      a = t;
    }
    return a;
  }

  int cariKPK(int a, int b) {
    if (a == 0 || b == 0) return 0;
    return (a * b) ~/ cariFPB(a, b);
  }

  String _getTekstKelipatan(int angka, int targetKpk) {
    List<int> kelipatan = [];
    for (int i = 1; i <= 6; i++) {
      int hasil = angka * i;
      kelipatan.add(hasil);
      if (hasil == targetKpk) break; 
    }
    return kelipatan.join(', ');
  }

  @override
  Widget build(BuildContext context) {
    int kpk = cariKPK(y1, y2);
    int pengali1 = kpk ~/ y1;
    int pengali2 = kpk ~/ y2;
    int pBaru1 = p1 * pengali1;
    int pBaru2 = p2 * pengali2;
    int totalPembilang = pBaru1 + pBaru2;
    int totalBulat = b1 + b2 + (totalPembilang ~/ kpk);
    int sisaPembilang = totalPembilang % kpk;

    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI DENGAN POLA
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade200, Colors.white, Colors.yellow.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          
          // 2. ORNAMEN DEKORATIF (IKON MELAYANG)
          _buildFloatingIcons(),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                _buildModelSelector(),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        _buildPapanBantuanDapur(),
                        const SizedBox(height: 15),

                        // VISUALISASI UTAMA (AREA KERJA)
                        _buildMainDisplay(totalBulat, sisaPembilang, kpk),

                        const SizedBox(height: 25),

                        // PAPAN RESEP (LANGKAH KERJA + METODE KPK DETAIL)
                        _buildRecipeBoard(kpk, pengali1, pengali2, pBaru1, pBaru2, totalBulat, sisaPembilang),

                        const SizedBox(height: 25),

                        // KONTROL INPUT (MODERN CARD)
                        Row(
                          children: [
                            Expanded(child: _controlPecahan("BAHAN A", b1, p1, y1, Colors.blue)),
                            const SizedBox(width: 15),
                            Expanded(child: _controlPecahan("BAHAN B", b2, p2, y2, Colors.orange)),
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

  // --- UI COMPONENTS ---

  Widget _buildPapanBantuanDapur() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.green.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.lightbulb_rounded, color: Colors.green),
              SizedBox(width: 8),
              Text("Cara Memasak Kue Pecahan 🧑‍🍳", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.green)),
            ],
          ),
          const SizedBox(height: 10),
          
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Lottie.asset(
                'assets/lottie/cute_robot.json',
                height: 80, 
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              
              Expanded(
                child: Text(
                  "1. Tekan tombol (+) atau (-) di kartu BAHAN A dan BAHAN B untuk mengatur porsi makanan.\n"
                  "2. Lihat area campuran hijau di bawah, adonan piring akan otomatis bergabung bersatu!\n"
                  "3. Jika ukuran potongan berbeda, yuk baca rahasia cari KPK di Resep Biru!",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade800, height: 1.4, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingIcons() {
    return Stack(
      children: [
        Positioned(top: 100, left: 20, child: Opacity(opacity: 0.1, child: Icon(Icons.restaurant, size: 100, color: Colors.green))),
        Positioned(top: 250, right: -20, child: Opacity(opacity: 0.1, child: Icon(Icons.stars, size: 80, color: Colors.yellow))),
        Positioned(bottom: 150, left: -30, child: Opacity(opacity: 0.1, child: Icon(Icons.cake, size: 120, color: Colors.orange))),
      ],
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
              // 1. Hitung durasi belajar anak di halaman dapur ini (dalam detik)
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah Materi Pengurangan (Materi 4) masih terkunci
              bool belumTerbuka = UserData.isMateriUnlocked('materi_kurang_screen') == false;

              // 3. Jika sudah membaca minimal 60 detik dan gerbang berikutnya masih terkunci
              if (durasiBelajar >= 60 && belumTerbuka) {
                
                // Sukses! Buka gerbang Materi 4 (Pengurangan)
                await UserData.unlockNextMateri('materi_kurang_screen');
                await UserData.updateProgres('materi_tambah_screen');

                // Tampilkan pop-up dialog koki cilik yang sukses bereksperimen
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.green.shade50,
                      title: const Text("Koki Cilik Hebat! 👨‍🍳🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.green)),
                      content: const Text(
                        "Resep penjumlahan pecahanmu sudah matang sempurna!\n\nGerbang Materi 4: 'Pengurangan' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup pop-up
                              Navigator.pop(context); // Kembali ke Peta Materi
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
              padding: const EdgeInsets.all(12), // Hitbox luas anti meleset
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Icon(Icons.pets_rounded, color: Colors.green.shade800, size: 24),
            ),
          ),
          
          const Expanded(
            child: Text(
              "DAPUR PECAHAN", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.green, letterSpacing: 2, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer agar tulisan judul tetap simetris lurus di tengah layar
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildModelSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _modelBtn(ModelVisual.kue, Icons.pie_chart, "Kue"),
          _modelBtn(ModelVisual.coklat, Icons.grid_view_rounded, "Cokelat"),
          _modelBtn(ModelVisual.gelas, Icons.local_drink_rounded, "Gelas"),
        ],
      ),
    );
  }

  Widget _modelBtn(ModelVisual m, IconData icon, String label) {
    bool isSel = modelTerpilih == m;
    return GestureDetector(
      onTap: () => setState(() => modelTerpilih = m),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSel ? Colors.green : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green, width: 2),
          boxShadow: isSel ? [BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 8)] : [],
        ),
        child: Row(
          children: [
            Icon(icon, color: isSel ? Colors.white : Colors.green, size: 18),
            const SizedBox(width: 5),
            Text(label, style: TextStyle(color: isSel ? Colors.white : Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildMainDisplay(int hB, int hP, int hY) {
    return _buildBubblyCard(
      color: Colors.green,
      child: Column(
        children: [
          const Text("CAMPURAN MAKANAN HARI INI", 
            style: TextStyle(fontWeight: FontWeight.w900, color: Colors.green, letterSpacing: 1.2)),
          const SizedBox(height: 25),
          Wrap(
            alignment: WrapAlignment.center, 
            crossAxisAlignment: WrapCrossAlignment.center, 
            spacing: 15, 
            runSpacing: 20, 
            children: [
              _simpleVisual(b1, p1, y1, Colors.blue),
              const Icon(Icons.add_circle, color: Colors.green, size: 30),
              _simpleVisual(b2, p2, y2, Colors.orange),
              const Icon(Icons.drag_handle_rounded, color: Colors.grey, size: 30),
              _simpleVisual(hB, hP, hY, Colors.green, isResult: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _simpleVisual(int b, int p, int y, Color c, {bool isResult = false}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isResult ? Colors.green.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: c.withOpacity(0.3)),
          ),
          child: MasterVisualPecahan(bulat: b, pembilang: p, penyebut: y, color: c, model: modelTerpilih, size: isResult ? 65 : 55),
        ),
        const SizedBox(height: 10),
        _pecahanLabel(b, p, y),
      ],
    );
  }

  Widget _pecahanLabel(int b, int p, int y) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (b > 0) Text("$b ", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
        if (p > 0) Column(
          children: [
            Text("$p", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            Container(width: 20, height: 2, color: Colors.black, margin: const EdgeInsets.symmetric(vertical: 2)),
            Text("$y", style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ) else if (b == 0) const Text("0", style: TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildRecipeBoard(int kpk, int x1, int x2, int pb1, int pb2, int resB, int resP) {
    String kelipatanY1 = _getTekstKelipatan(y1, kpk);
    String kelipatanY2 = _getTekstKelipatan(y2, kpk);

    return _buildBubblyCard(
      color: Colors.blue,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.menu_book, color: Colors.blue),
              const SizedBox(width: 10),
              const Text("RESEP PENJUMLAHAN", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.blue, fontSize: 16)),
              const Spacer(),
              _buildKPKBadge(kpk),
            ],
          ),
          const Divider(height: 25),
          
          _stepRow(
            "1", 
            "Samakan Penyebut (Cari KPK)", 
            "Kita cari angka pertemuan dari pembagi bawah:\n"
            "• Kelipatan angka bawah $y1: $kelipatanY1...\n"
            "• Kelipatan angka bawah $y2: $kelipatanY2...\n"
            "Nah, angka yang SAMA pertama kali bertemu di angka /$kpk!"
          ),
          _stepRow("2", "Sesuaikan Angka Atas", "Bahan A: $p1 x $x1 = $pb1  |  Bahan B: $p2 x $x2 = $pb2"),
          _stepRow("3", "Hasil Gabungan Akhir", "Kita kumpulkan semua adonan menjadi: $resB $resP/$kpk"),

          const SizedBox(height: 15),
          const Divider(thickness: 1),
          const SizedBox(height: 5),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Hasil Gabungan: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87)),
                _pecahanLabel(resB, resP, kpk), 
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKPKBadge(int kpk) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.shade600, 
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.3), blurRadius: 4)]
      ),
      child: Text(
        "KPK = $kpk", 
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 0.5)
      ),
    );
  }

  Widget _stepRow(String no, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          CircleAvatar(radius: 11, backgroundColor: Colors.blue.shade100, child: Text(no, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blue))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87)),
                const SizedBox(height: 2),
                Text(desc, style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlPecahan(String label, int b, int p, int y, Color color) {
    return _buildBubblyCard(
      color: color,
      child: Column(
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 12)),
          const SizedBox(height: 10),
          _btnControl("Utuh", b, (d) => _update(label.endsWith('A') ? 1 : 2, 0, d), color),
          _btnControl("Atas", p, (d) => _update(label.endsWith('A') ? 1 : 2, 1, d), color),
          _btnControl("Bawah", y, (d) => _update(label.endsWith('A') ? 1 : 2, 2, d), color),
        ],
      ),
    );
  }

  Widget _btnControl(String title, int val, Function(int) onChg, Color c) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: () => onChg(-1), icon: const Icon(Icons.remove_circle, size: 22, color: Colors.redAccent)),
          Column(children: [
            Text(title, style: const TextStyle(fontSize: 8, color: Colors.grey, fontWeight: FontWeight.bold)),
            Text("$val", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
          ]),
          IconButton(onPressed: () => onChg(1), icon: const Icon(Icons.add_circle, size: 22, color: Colors.green)),
        ],
      ),
    );
  }

  void _update(int idx, int type, int d) {
    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      if (idx == 1) {
        if (type == 0) b1 = (b1 + d).clamp(0, 2);
        if (type == 1) p1 = (p1 + d).clamp(1, 10);
        if (type == 2) y1 = (y1 + d).clamp(2, 12);
        if (p1 >= y1 && b1 == 0) p1 = y1 - 1;
      } else {
        if (type == 0) b2 = (b2 + d).clamp(0, 2);
        if (type == 1) p2 = (p2 + d).clamp(1, 10);
        if (type == 2) y2 = (y2 + d).clamp(2, 12);
        if (p2 >= y2 && b2 == 0) p2 = y2 - 1;
      }
    });
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.4), width: 3),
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