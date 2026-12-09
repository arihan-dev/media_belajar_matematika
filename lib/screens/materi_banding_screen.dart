import 'dart:math';
import 'package:flutter/material.dart';
import '../helpers/audio_helper.dart';
import '../helpers/user_data.dart';

enum ModelVisual { kue, coklat, gelas }

class MateriBandingScreen extends StatefulWidget {
  const MateriBandingScreen({super.key});

  @override
  State<MateriBandingScreen> createState() => _MateriBandingScreenState();
}

class _MateriBandingScreenState extends State<MateriBandingScreen> with SingleTickerProviderStateMixin {
  final DateTime _waktuMasuk = DateTime.now();
  late TabController _tabController;
  ModelVisual modelTerpilih = ModelVisual.kue;

  // State Bandingkan
  int bulat1 = 0, pembilang1 = 1, penyebut1 = 2;
  int bulat2 = 0, pembilang2 = 1, penyebut2 = 4;

  // State Urutkan (3 Pecahan)
  List<Map<String, int>> daftarUrutan = [
    {'p': 1, 'y': 3},
    {'p': 1, 'y': 2},
    {'p': 2, 'y': 3},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADASI CERIA
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade100, Colors.white, Colors.blue.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 2. ELEMEN DEKORASI AWAN & BINTANG
          Positioned(top: 100, left: -20, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.6))),
          Positioned(bottom: 150, right: -30, child: Icon(Icons.cloud, size: 120, color: Colors.white.withOpacity(0.5))),
          Positioned(top: 200, right: 40, child: Icon(Icons.star, size: 30, color: Colors.orange.withOpacity(0.3))),

          SafeArea(
            child: Column(
              children: [
                _buildCustomAppBar(),
                _buildModelSelector(),
                
                // TAB BAR BUBBLY
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.4), blurRadius: 5)],
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.orange,
                    labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    tabs: const [
                      Tab(text: "Bandingkan"),
                      Tab(text: "Urutkan"),
                    ],
                  ),
                ),

                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildBandingkanTab(),
                      _buildUrutkanTab(),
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

  Widget _buildCustomAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Row(
        children: [
          // --- UPGRADE SENSASIONAL: TOMBOL GELEMBUNG JELI DENGAN SILENT DETECTOR ---
          TombolKenyal(
            label: "Materi",
            onPressed: () async {
              // 1. Hitung berapa detik anak sudah berada di dalam halaman lab ini
              int durasiBelajar = DateTime.now().difference(_waktuMasuk).inSeconds;

              // 2. Cek status gembok materi ke-3 (Penjumlahan) apakah masih terkunci
              bool belumTerbuka = UserData.isMateriUnlocked('materi_tambah_screen') == false;

              // 3. Jika sudah 60 detik dan materi ke-3 memang belum pernah terbuka
              if (durasiBelajar >= 60 && belumTerbuka) {
                
                // Sukses! Tembak database lokal untuk membuka gerbang Materi 3
                await UserData.unlockNextMateri('materi_tambah_screen');
                await UserData.updateProgres('materi_banding_screen');

                // Tampilkan dialog pop-up apresiasi detektif cilik sebelum keluar
                if (context.mounted) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      backgroundColor: Colors.orange.shade50,
                      title: const Text("Detektif Hebat! 🕵️‍♂️🎉", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w900, color: Colors.orange)),
                      content: const Text(
                        "Kamu sukses menguasai rahasia membandingkan dan mengurutkan pecahan!\n\nGerbang Materi 3: 'Penjumlahan' sekarang resmi TERBUKA! 🔓", 
                        textAlign: TextAlign.center,
                        style: TextStyle(fontFamily: 'Quicksand', fontWeight: FontWeight.w700, color: Colors.black87, height: 1.4)
                      ),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange, 
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12)
                            ),
                            onPressed: () {
                              Navigator.pop(context); // Tutup dialog pop up
                              Navigator.pop(context); // Pulang ke Peta Materi
                            },
                            child: const Text("SIAP, LANJUTKAN!", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Quicksand')),
                          ),
                        )
                      ],
                    ),
                  );
                }
              } else {
                // Jika waktu belum cukup atau materi emang sudah terbuka, langsung keluar biasa
                AudioHelper.playBGM('bgm_materi.mp3');
                Navigator.pop(context);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12), // Area sentuh hitbox luas anti meleset
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.shade100.withOpacity(0.6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.shade300.withOpacity(0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Icon(Icons.pets_rounded, color: Colors.orange.shade800, size: 26),
            ),
          ),
          
          const Expanded(
            child: Text(
              "LAB PECAHAN",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.orange, letterSpacing: 2, fontFamily: 'Quicksand'),
            ),
          ),
          // Balancer sisi kanan agar tulisan "LAB PECAHAN" berdiri presisi di tengah layar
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
          _modelIcon(ModelVisual.kue, Icons.pie_chart, "Kue"),
          _modelIcon(ModelVisual.coklat, Icons.grid_view_rounded, "Cokelat"),
          _modelIcon(ModelVisual.gelas, Icons.local_drink_rounded, "Gelas"),
        ],
      ),
    );
  }

  Widget _modelIcon(ModelVisual m, IconData icon, String label) {
    bool isSelected = modelTerpilih == m;
    return GestureDetector(
      onTap: () {
        AudioHelper.playSFX('sfx_klik.mp3');
        setState(() => modelTerpilih = m);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orange, width: 3),
          boxShadow: isSelected ? [BoxShadow(color: Colors.orange.withOpacity(0.5), blurRadius: 10)] : [],
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.orange, size: 30),
            Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildBandingkanTab() {
    double val1 = bulat1 + (pembilang1 / penyebut1);
    double val2 = bulat2 + (pembilang2 / penyebut2);
    String simbol = val1 > val2 ? ">" : (val1 < val2 ? "<" : "=");

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          _buildPapanPetunjuk(
            judul: "🕵️‍♂️ Yuk, Jadi Detektif Pecahan!",
            isi: "1. Tekan tombol hijau (+) atau merah (-) di bawah untuk mengubah porsi makanan.\n"
                 "2. Bandingkan gambar Kue A dan Kue B. Mana yang areanya terlihat lebih luas atau penuh?\n"
                 "3. Rahasia Matematika: Jika angka bawah (penyebut) sama, cukup lihat angka atas (pembilang) yang paling besar!",
          ),

          const SizedBox(height: 15),
          Container(
            height: 200,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildVisualSection(bulat1, pembilang1, penyebut1, Colors.blue, "Kue A"),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(color: Colors.orange.shade50, shape: BoxShape.circle),
                  child: Text(simbol, style: const TextStyle(fontSize: 45, fontWeight: FontWeight.w900, color: Colors.orange)),
                ),
                _buildVisualSection(bulat2, pembilang2, penyebut2, Colors.red, "Kue B"),
              ],
            ),
          ),
          _buildControlsBanding(),
        ],
      ),
    );
  }

  Widget _buildUrutkanTab() {
    List<Map<String, int>> sortedList = List.from(daftarUrutan);
    sortedList.sort((a, b) => (a['p']! / a['y']!).compareTo(b['p']! / b['y']!));

    return Column(
      children: [
        _buildPapanPetunjuk(
          judul: "📊 Atur Barisan Pecahan!",
          isi: "1. Ubah nilai Pecahan 1, 2, dan 3 menggunakan tombol di daftar bawah.\n"
               "2. Kotak hijau di atas akan otomatis menyusun gambar dari yang PALING SEDIKIT ke yang PALING BANYAK.\n"
               "3. Rahasia Matematika: Pecahan dengan angka bawah (penyebut) yang semakin kecil justru porsi potongannya terlihat semakin besar lho!",
        ),

        const SizedBox(height: 10),
        const Text("Hasil Urutan (Terkecil ke Terbesar):", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange, fontSize: 14)),
        const SizedBox(height: 10),
        
        Container(
          height: 120,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: sortedList.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    MasterVisualPecahan(bulat: 0, pembilang: item['p']!, penyebut: item['y']!, color: Colors.green, model: modelTerpilih, size: 60),
                    const SizedBox(height: 5),
                    Text("${item['p']}/${item['y']}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 15)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const Divider(thickness: 2, indent: 40, endIndent: 40),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: daftarUrutan.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.orange.shade200, width: 2),
                ),
                child: Row(
                  children: [
                    MasterVisualPecahan(bulat: 0, pembilang: daftarUrutan[index]['p']!, penyebut: daftarUrutan[index]['y']!, color: Colors.blue, model: modelTerpilih, size: 50),
                    const SizedBox(width: 20),
                    Text("Pecahan ${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    _buildMiniCounter(index),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPapanPetunjuk({required String judul, required String isi}) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 5),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.orange.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(judul, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.orange)),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isi,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade800, height: 1.4, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniCounter(int index) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(icon: const Icon(Icons.remove_circle, color: Colors.red), onPressed: () => _updateUrutan(index, true, -1)),
            Text("${daftarUrutan[index]['p']}", style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () => _updateUrutan(index, true, 1)),
          ],
        ),
        Row(
          children: [
            IconButton(icon: const Icon(Icons.expand_more, color: Colors.blue), onPressed: () => _updateUrutan(index, false, -1)),
            Text("${daftarUrutan[index]['y']}", style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(icon: const Icon(Icons.expand_less, color: Colors.blue), onPressed: () => _updateUrutan(index, false, 1)),
          ],
        ),
      ],
    );
  }

  void _updateUrutan(int index, bool isP, int d) {
    setState(() {
      if (isP) {
        daftarUrutan[index]['p'] = (daftarUrutan[index]['p']! + d).clamp(1, daftarUrutan[index]['y']!);
      } else {
        daftarUrutan[index]['y'] = (daftarUrutan[index]['y']! + d).clamp(2, 12);
        if (daftarUrutan[index]['p']! > daftarUrutan[index]['y']!) {
          daftarUrutan[index]['p'] = daftarUrutan[index]['y']!;
        }
      }
    });
  }

  Widget _buildVisualSection(int b, int p, int y, Color color, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MasterVisualPecahan(bulat: b, pembilang: p, penyebut: y, color: color, model: modelTerpilih, size: 100),
        const SizedBox(height: 10),
        _buildPecahanLabel(b, p, y),
      ],
    );
  }

  Widget _buildPecahanLabel(int b, int p, int y) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (b > 0) Text("$b ", style: const TextStyle(fontSize: 35, fontWeight: FontWeight.w900)),
        Column(
          children: [
            Text("$p", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Container(width: 25, height: 3, color: Colors.black, margin: const EdgeInsets.symmetric(vertical: 2)),
            Text("$y", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildControlsBanding() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [_controlGroup(1), _controlGroup(2)],
      ),
    );
  }

  Widget _controlGroup(int index) {
    return Column(
      children: [
        Text("Atur Pecahan $index", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
        const SizedBox(height: 10),
        _counterUI("Utuh", index, 0),
        _counterUI("Atas", index, 1),
        _counterUI("Bawah", index, 2),
      ],
    );
  }

  Widget _counterUI(String label, int idx, int type) {
    return Row(
      children: [
        IconButton(icon: const Icon(Icons.remove_circle, color: Colors.red), onPressed: () => _updateBanding(idx, type, -1)),
        SizedBox(width: 50, child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () => _updateBanding(idx, type, 1)),
      ],
    );
  }

  void _updateBanding(int idx, int type, int d) {
    setState(() {
      if (idx == 1) {
        if (type == 0) bulat1 = (bulat1 + d).clamp(0, 2);
        if (type == 1) pembilang1 = (pembilang1 + d).clamp(1, penyebut1);
        if (type == 2) penyebut1 = (penyebut1 + d).clamp(2, 10);
        if (pembilang1 > penyebut1) pembilang1 = penyebut1;
      } else {
        if (type == 0) bulat2 = (bulat2 + d).clamp(0, 2);
        if (type == 1) pembilang2 = (pembilang2 + d).clamp(1, penyebut2);
        if (type == 2) penyebut2 = (penyebut2 + d).clamp(2, 10);
        if (pembilang2 > penyebut2) pembilang2 = penyebut2;
      }
    });
  }
}

class MasterVisualPecahan extends StatelessWidget {
  final int bulat, pembilang, penyebut;
  final Color color;
  final ModelVisual model;
  final double size;

  const MasterVisualPecahan({
    super.key, required this.bulat, required this.pembilang, required this.penyebut,
    required this.color, required this.model, this.size = 100,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12, runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        ...List.generate(bulat, (index) => _renderSingle(penyebut, penyebut)),
        if (pembilang > 0) _renderSingle(pembilang, penyebut),
      ],
    );
  }

  Widget _renderSingle(int p, int y) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
          )
        ],
      ),
      child: CustomPaint(painter: PecahanPainter(p, y, color, model)),
    );
  }
}

class PecahanPainter extends CustomPainter {
  final int p, y;
  final Color color;
  final ModelVisual model;
  PecahanPainter(this.p, this.y, this.color, this.model);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final paintDivider = Paint()..color = Colors.black12..style = PaintingStyle.stroke..strokeWidth = 2;

    if (model == ModelVisual.kue) {
      final paintCrust = Paint()..color = Colors.orange.shade800..style = PaintingStyle.fill;
      final paintDough = Paint()..color = Colors.yellow.shade200..style = PaintingStyle.fill;
      final paintCheese = Paint()..color = Colors.orangeAccent..style = PaintingStyle.fill;
      final paintTopping = Paint()..color = Colors.red.shade900..style = PaintingStyle.fill;
      final paintLine = Paint()..color = Colors.black26..style = PaintingStyle.stroke..strokeWidth = 1;

      canvas.drawCircle(center, radius, paintCrust);
      canvas.drawCircle(center, radius * 0.85, paintDough);

      if (p > 0) {
        double sweep = (p / y) * 2 * pi;
        canvas.drawArc(Rect.fromCircle(center: center, radius: radius * 0.85), -pi / 2, sweep, true, paintCheese);
      }

      for (int i = 0; i < y; i++) {
        double angle = (-pi / 2) + (i * 2 * pi / y) + (pi / y);
        if (i < p) {
           double dist = radius * 0.5;
           canvas.drawCircle(Offset(center.dx + dist * cos(angle), center.dy + dist * sin(angle)), radius * 0.15, paintTopping);
        }
        double lineAngle = (-pi / 2) + (i * 2 * pi / y);
        canvas.drawLine(center, Offset(center.dx + radius * cos(lineAngle), center.dy + radius * sin(lineAngle)), paintLine);
      }

    } else if (model == ModelVisual.coklat) {
      final cokelatTua = Colors.brown.shade800;
      final cokelatMuda = Colors.brown.shade600;
      final paintBg = Paint()..color = Colors.grey.shade300..style = PaintingStyle.fill;
      final paintCokelat = Paint()..color = cokelatTua..style = PaintingStyle.fill;
      final paintShadow = Paint()..color = Colors.black26..style = PaintingStyle.stroke..strokeWidth = 2;

      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(8)), paintBg);
      double unitW = size.width / y;
      for (int i = 0; i < y; i++) {
        double x = i * unitW;
        Rect rectKotak = Rect.fromLTWH(x + 2, 2, unitW - 4, size.height - 4);
        if (i < p) {
          canvas.drawRRect(RRect.fromRectAndRadius(rectKotak, const Radius.circular(4)), paintCokelat);
          final paintLight = Paint()..color = cokelatMuda..style = PaintingStyle.stroke..strokeWidth = 2;
          canvas.drawLine(Offset(x + 6, 8), Offset(x + unitW - 8, 8), paintLight);
          canvas.drawLine(Offset(x + 8, 6), Offset(x + 8, size.height - 10), paintLight);
        }
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), paintShadow);
      }
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(8)), Paint()..color = cokelatTua..style = PaintingStyle.stroke..strokeWidth = 3);

    } else {
      final paintFill = Paint()..color = color..style = PaintingStyle.fill;
      final paintBg = Paint()..color = Colors.white..style = PaintingStyle.fill; 
      final paintBorder = Paint()
        ..color = color.withDarkness(0.2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round;
      
      final path = Path()
        ..moveTo(size.width * 0.15, 0)
        ..lineTo(size.width * 0.85, 0)
        ..quadraticBezierTo(size.width * 0.8, size.height * 0.9, size.width * 0.7, size.height)
        ..lineTo(size.width * 0.3, size.height)
        ..quadraticBezierTo(size.width * 0.2, size.height * 0.9, size.width * 0.15, 0)
        ..close();

      canvas.drawPath(path, paintBg);
      
      double level = (p / y);
      canvas.save();
      canvas.clipPath(path);
      
      canvas.drawRect(Rect.fromLTWH(0, size.height * (1 - level), size.width, size.height), paintFill);
      
      if (p > 0) {
        final bubblePaint = Paint()..color = Colors.white.withOpacity(0.3);
        canvas.drawCircle(Offset(size.width * 0.4, size.height * 0.8), 4, bubblePaint);
        canvas.drawCircle(Offset(size.width * 0.6, size.height * 0.7), 6, bubblePaint);
        canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.9), 3, bubblePaint);
      }
      
      canvas.restore();

      for (int i = 1; i < y; i++) {
        double h = size.height * (i / y);
        canvas.drawLine(Offset(size.width * 0.25, h), Offset(size.width * 0.35, h), paintDivider);
      }
      
      canvas.drawPath(path, paintBorder);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

extension ColorDarken on Color {
  Color withDarkness(double factor) {
    return Color.fromARGB(
      alpha,
      (red * (1 - factor)).round(),
      (green * (1 - factor)).round(),
      (blue * (1 - factor)).round(),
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