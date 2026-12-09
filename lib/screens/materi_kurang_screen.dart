import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../helpers/audio_helper.dart';
import 'materi_banding_screen.dart'; // Untuk MasterVisualPecahan & ModelVisual
import '../helpers/user_data.dart';

class MateriKurangScreen extends StatefulWidget {
  const MateriKurangScreen({super.key});

  @override
  State<MateriKurangScreen> createState() => _MateriKurangScreenState();
}

class _MateriKurangScreenState extends State<MateriKurangScreen> {
  final DateTime _waktuMasuk = DateTime.now();
  // State Input Pecahan
  int b1 = 1, p1 = 3, y1 = 4;
  int b2 = 0, p2 = 1, y2 = 2;
  
  ModelVisual modelTerpilih = ModelVisual.kue;

  @override
  void initState() {
    super.initState();
    AudioHelper.playBGM('bgm_materi.mp3');
  }

  // Fungsi pembantu untuk mencari FPB (untuk penyederhanaan tampilan)
  int _cariFPB(int a, int b) {
    while (b != 0) {
      int t = b;
      b = a % b;
      a = t;
    }
    return a;
  }

  // Fungsi mencari KPK
  int _cariKPK(int a, int b) {
    if (a == 0 || b == 0) return 0;
    return (a * b) ~/ _cariFPB(a, b);
  }

  // FUNGSI BANTUAN: Menghasilkan barisan deret angka kelipatan KPK di lapangan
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
    // 1. Logika KPK dan Samakan Penyebut
    int kpk = _cariKPK(y1, y2);
    int pengali1 = kpk ~/ y1;
    int pengali2 = kpk ~/ y2;

    int pBaru1 = p1 * pengali1;
    int pBaru2 = p2 * pengali2;

    // 2. Hitung Total Pengurangan (Konversi ke Pecahan Biasa)
    int totalP1 = (b1 * kpk) + pBaru1;
    int totalP2 = (b2 * kpk) + pBaru2;
    int hTotalP = totalP1 - totalP2;
    
    bool isNegatif = hTotalP < 0;

    // 3. Siapkan Hasil untuk Visual
    int resP = isNegatif ? 0 : hTotalP;
    int hBulat = resP ~/ kpk;
    int hPembilang = resP % kpk;
    int hPenyebut = kpk;

    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red.shade100, Colors.white, Colors.orange.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // DEKORASI
          Positioned(top: 80, left: -20, child: Icon(Icons.cloud, size: 90, color: Colors.white.withOpacity(0.7))),
          Positioned(bottom: 100, right: -10, child: Icon(Icons.star, size: 40, color: Colors.orange.withOpacity(0.2))),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                _buildModelSelector(),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        // --- BARU: PAPAN PETUNJUK TOKO SISA KUE ---
                        _buildPapanBantuanToko(),
                        const SizedBox(height: 15),

                        // AREA VISUALISASI UTAMA
                        _buildBubblyCard(
                          color: Colors.redAccent,
                          child: Column(
                            children: [
                              const Text("Ambil Potongan Kuemu!", 
                                style: TextStyle(fontWeight: FontWeight.w900, color: Colors.redAccent, letterSpacing: 1.2)),
                              const SizedBox(height: 25),
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 15,
                                runSpacing: 25,
                                children: [
                                  _boxVisual(b1, p1, y1, Colors.blue, "Mula-mula"),
                                  const Icon(Icons.remove_circle_rounded, size: 35, color: Colors.red),
                                  _boxVisual(b2, p2, y2, Colors.orange, "Diambil"),
                                  const Icon(Icons.drag_handle_rounded, size: 35, color: Colors.grey),
                                  isNegatif 
                                    ? Column(
                                        children: [
                                          Icon(Icons.sentiment_very_dissatisfied, size: 55, color: Colors.red.shade400),
                                          const Text("Habis!", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red))
                                        ],
                                      )
                                    : _boxVisual(hBulat, hPembilang, hPenyebut, Colors.redAccent, "Sisa", isHasil: true),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // PAPAN CATATAN (RESEP SISA + DETAIL METODE KPK)
                        _buildRecipeBoard(kpk, pBaru1, pBaru2, resP, kpk, isNegatif),

                        const SizedBox(height: 25),

                        // KONTROL ANGKA
                        Row(
                          children: [
                            Expanded(child: _controlPecahan("Mula-mula", 1, b1, p1, y1, Colors.blue)),
                            const SizedBox(width: 15),
                            Expanded(child: _controlPecahan("Diambil", 2, b2, p2, y2, Colors.orange)),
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

  // --- UPGRADE UTAMA: PAPAN PETUNJUK TOKO DENGAN ASISTEN ROBOT (BARU!) ---
  Widget _buildPapanBantuanToko() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.red.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.assignment_turned_in_rounded, color: Colors.red.shade600),
              const SizedBox(width: 8),
              const Text("Aturan Toko Sisa Kue 🧑‍🍳", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.redAccent)),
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
                  "1. Atur persediaan makanan awal di kotak \"Mula-mula\" dan jumlah makanan yang dimakan di kotak \"Diambil\".\n"
                  "2. Layar tengah akan otomatis memotong dan menampilkan sisa porsi kue yang tersisa.\n"
                  "3. Jika kuemu kurang atau habis, karakter emoji sedih akan muncul memberi tahu!",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade800, height: 1.4, fontWeight: FontWeight.w500),
                ),
              ),
            ],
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
              // 1. Hitung durasi belajar anak di halaman pengurangan ini (dalam detik)
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek apakah Materi Perkalian (Materi 5) masih terkunci
              bool belumTerbuka = UserData.isMateriUnlocked('materi_kali_screen') == false;

              // 3. Jika sudah membaca minimal 60 detik dan gerbang berikutnya masih tergembok
              if (durasiBelajar >= 60 && belumTerbuka) {
                
                // Sukses! Buka gerbang Materi 5 (Perkalian Pecahan)
                await UserData.unlockNextMateri('materi_kali_screen');
                await UserData.updateProgres('materi_kurang_screen');

                // Tampilkan pop-up dialog penjual kue yang sukses menghitung sisa adonan
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.red.shade50,
                      title: const Text("Penjual Kue Hebat! 🍰🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.redAccent)),
                      content: const Text(
                        "Kamu sukses menguasai rahasia menghitung sisa porsi adonan pecahan!\n\nGerbang Materi 5: 'Perkalian Pecahan' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup pop-up
                              Navigator.pop(context); // Kembali ke Peta Materi
                            },
                            child: const Text("GASKAN KE LEVEL 5!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                          ),
                        )
                      ],
                    ),
                  );
                }
              } else {
                // Jika waktu belum genap 60 detik, langsung pop keluar biasa tanpa buka gembok baru
                Navigator.pop(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Hitbox luas anti meleset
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
              child: const Icon(Icons.pets_rounded, color: Colors.red, size: 24),
            ),
          ),
          
          const Expanded(
            child: Text(
              "TOKO SISA KUE", 
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.redAccent, letterSpacing: 1.5, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer agar tulisan judul tetap simetris lurus di tengah layar
          const SizedBox(width: 50),
        ],
      ),
    );
  }

  Widget _buildModelSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _modelIcon(ModelVisual.kue, Icons.pie_chart),
        _modelIcon(ModelVisual.coklat, Icons.grid_view_rounded),
        _modelIcon(ModelVisual.gelas, Icons.local_drink_rounded),
      ],
    );
  }

  Widget _modelIcon(ModelVisual m, IconData icon) {
    bool isSel = modelTerpilih == m;
    return GestureDetector(
      onTap: () => setState(() => modelTerpilih = m),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSel ? Colors.redAccent : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.redAccent, width: 3),
        ),
        child: Icon(icon, color: isSel ? Colors.white : Colors.redAccent, size: 24),
      ),
    );
  }

  Widget _boxVisual(int b, int p, int y, Color color, String label, {bool isHasil = false}) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 10),
        MasterVisualPecahan(
          bulat: b, pembilang: p, penyebut: y,
          color: color, model: modelTerpilih, size: isHasil ? 75 : 60,
        ),
        const SizedBox(height: 15),
        _buildPecahanVertikal(b, p, y),
      ],
    );
  }

  Widget _buildRecipeBoard(int kpk, int pB1, int pB2, int hP, int hY, bool isNegatif) {
    String kelipatanY1 = _getTekstKelipatan(y1, kpk);
    String kelipatanY2 = _getTekstKelipatan(y2, kpk);

    return _buildBubblyCard(
      color: Colors.orange,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.edit_note_rounded, color: Colors.orange, size: 30),
              const SizedBox(width: 10),
              const Text("Resep Sisa Kue:", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Colors.orange)),
              const Spacer(),
              _buildKPKBadge(kpk),
            ],
          ),
          const Divider(thickness: 2),
          
          _stepRow("1", "Samakan Penyebut (Cari KPK)", 
            "Cari angka kelipatan terkecil yang sama dari angka bawah:\n"
            "• Kelipatan angka bawah $y1: $kelipatanY1...\n"
            "• Kelipatan angka bawah $y2: $kelipatanY2...\n"
            "Kedua angka bertemu di potongan baru senilai /$kpk!"
          ),
          _stepRow("2", "Sesuaikan Pembilang Atas", "Mula-mula disesuaikan jadi $pB1, lalu Diambil disesuaikan jadi $pB2"),
          _stepRow("3", isNegatif ? "Kue Habis!" : "Kurangi Angka Atas", 
            isNegatif 
              ? "Jumlah kue yang diambil lebih banyak daripada persediaan kue awal!"
              : "Kurangi sisa adonan: $pB1 - $pB2 = ${pB1 - pB2}"
          ),
          
          const SizedBox(height: 15),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Hasil Sisa: ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                isNegatif 
                  ? const Text("0 (Habis)", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.red))
                  : _buildPecahanVertikal(hP ~/ hY, hP % hY, hY, fontSize: 16),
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
        color: Colors.orange.shade700, 
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 4)]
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
          CircleAvatar(radius: 11, backgroundColor: Colors.orange.shade100, child: Text(no, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.orange))),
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

  Widget _buildPecahanVertikal(int b, int p, int y, {double fontSize = 18}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (b > 0) Text("$b ", style: TextStyle(fontSize: fontSize * 1.6, fontWeight: FontWeight.w900)),
        if (p > 0) Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("$p", style: TextStyle(fontWeight: FontWeight.bold, fontSize: fontSize)),
            Container(width: fontSize * 1.2, height: 2, color: Colors.black, margin: const EdgeInsets.symmetric(vertical: 2)),
            Text("$y", style: TextStyle(fontWeight: FontWeight.bold, fontSize: fontSize)),
          ],
        ) else if (b == 0) Text("0", style: TextStyle(fontSize: fontSize * 1.5, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _controlPecahan(String label, int idx, int b, int p, int y, Color color) {
    return _buildBubblyCard(
      color: color,
      child: Column(
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.w900, color: color, fontSize: 13)),
          const SizedBox(height: 10),
          _counter("Utuh", b, (v) => _update(idx, 0, v), color),
          const Divider(),
          _counter("Atas", p, (v) => _update(idx, 1, v), color),
          _counter("Bawah", y, (v) => _update(idx, 2, v), color),
        ],
      ),
    );
  }

  Widget _counter(String title, int val, Function(int) onChg, Color c) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(onPressed: () => onChg(-1), icon: const Icon(Icons.remove_circle, color: Colors.red, size: 20)),
        Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 8, color: Colors.grey, fontWeight: FontWeight.bold)),
            Text("$val", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
          ],
        ),
        IconButton(onPressed: () => onChg(1), icon: const Icon(Icons.add_circle, color: Colors.green, size: 20)),
      ],
    );
  }

  void _update(int idx, int type, int d) {
    AudioHelper.playSFX('sfx_klik.mp3');
    setState(() {
      if (idx == 1) {
        if (type == 0) b1 = (b1 + d).clamp(0, 2);
        if (type == 1) p1 = (p1 + d).clamp(0, 12);
        if (type == 2) y1 = (y1 + d).clamp(2, 12);
        if (p1 >= y1) p1 = y1 - 1;
      } else {
        if (type == 0) b2 = (b2 + d).clamp(0, 2);
        if (type == 1) p2 = (p2 + d).clamp(0, 12);
        if (type == 2) y2 = (y2 + d).clamp(2, 12);
        if (p2 >= y2) p2 = y2 - 1;
      }
    });
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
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