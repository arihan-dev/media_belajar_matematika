import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart'; // UNTUK FORMAT TANGGAL
import '../helpers/user_data.dart'; // UNTUK KONEKSI KE PROFIL
import '../models/soal_model.dart';
import '../data/bank_soal.dart';
import '../helpers/audio_helper.dart';
import '../screens/materi_banding_screen.dart'; // Membaca ModelVisual

class KuisScreen extends StatefulWidget {
  const KuisScreen({super.key});

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen> {
  List<Soal> daftarSoalAktif = [];
  int nomorSekarang = 0;
  int totalSkor = 0;
  
  Timer? _timer;
  int _detikSisa = 90; 

  bool? jawabanBenarGa;
  int? indexJawabanUser;

  @override
  void initState() {
    super.initState();
    _persiapkanSoal();
    _mulaiTimer();
    AudioHelper.playBGM('bgm_kuis.mp3');
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // --- FUNGSI SIMPAN DATA KE PROFIL ---
  void _simpanHasilKuis() {
    String waktuSekarang = DateFormat('dd-MM-yyyy HH:mm').format(DateTime.now());
    UserData.setHighScore(totalSkor); 
    UserData.simpanRiwayat("$totalSkor|$waktuSekarang");
    UserData.updateProgres("kuis");
  }

  // --- FUNGSI DIALOG KONFIRMASI KELUAR ---
  Future<bool> _tampilkanKonfirmasiKeluar() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        title: const Text("Berhenti Kuis?", style: TextStyle(fontWeight: FontWeight.w900)),
        content: const Text("Sayang sekali kalau berhenti sekarang, poinmu tidak akan tersimpan!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: const Text("Lanjut Main", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green))
          ),
          TextButton(
            onPressed: () {
              AudioHelper.playBGM('bgm_menu.mp3');
              Navigator.pop(context, true);
            }, 
            child: const Text("Keluar", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    ) ?? false;
  }

  // --- LOGIKA FORMATTER PECAHAN (VERTIKAL) ---
  Widget _formatTeksSoal(String teks, {bool isJawaban = false}) {
    List<InlineSpan> children = [];
    final RegExp regex = RegExp(r'(\d+)/(\d+)');
    int lastMatchEnd = 0;

    TextStyle defaultStyle = Theme.of(context).textTheme.bodyLarge!.copyWith(
      fontSize: isJawaban ? 18 : 20,
      fontWeight: FontWeight.w900,
      color: Colors.black87,
    );

    for (final Match match in regex.allMatches(teks)) {
      if (match.start > lastMatchEnd) {
        children.add(TextSpan(
          text: teks.substring(lastMatchEnd, match.start),
          style: defaultStyle,
        ));
      }
      children.add(WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: _buildPecahanMini(match.group(1)!, match.group(2)!, isJawaban: isJawaban),
      ));
      lastMatchEnd = match.end;
    }
    
    if (lastMatchEnd < teks.length) {
      children.add(TextSpan(
        text: teks.substring(lastMatchEnd),
        style: defaultStyle,
      ));
    }

    return RichText(
      textAlign: isJawaban ? TextAlign.left : TextAlign.center,
      text: TextSpan(children: children),
    );
  }

  Widget _buildPecahanMini(String p, String y, {bool isJawaban = false}) {
    double size = isJawaban ? 16 : 18;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(p, style: TextStyle(fontSize: size, fontWeight: FontWeight.w900, color: Colors.pink.shade700)),
          Container(height: 2, width: size, color: Colors.black87),
          Text(y, style: TextStyle(fontSize: size, fontWeight: FontWeight.w900, color: Colors.pink.shade700)),
        ],
      ),
    );
  }

  Widget _buildMiniVisualWrapper({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.shade200.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }

  Widget _buildVisualSeparator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.pink.shade100.withOpacity(0.5),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.arrow_forward_rounded, 
          size: 22, 
          color: Colors.pink.shade700
        ),
      ),
    );
  }

  ModelVisual getModelSesuaiSoal(String pertanyaan) {
    String teks = pertanyaan.toLowerCase();
    if (teks.contains("coklat")) return ModelVisual.coklat;
    if (teks.contains("gelas") || teks.contains("air") || teks.contains("liter") || teks.contains("sirup")) return ModelVisual.gelas;
    return ModelVisual.kue; 
  }

  void _mulaiTimer() {
    _detikSisa = 90;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_detikSisa > 0) {
            _detikSisa--;
          } else {
            cekJawaban(-1);
          }
        });
      }
    });
  }

  void _persiapkanSoal() {
    var seluruhSoal = List<Soal>.from(bankSoalLengkap);
    
    // Saring soal berdasarkan kode TAGS mutlak dan status gembok materi
    List<Soal> soalYangSudahTerbuka = seluruhSoal.where((soal) {
      if (soal.tags == 'banding') {
        return UserData.isMateriUnlocked('materi_banding_screen');
      } else if (soal.tags == 'tambah') {
        return UserData.isMateriUnlocked('materi_tambah_screen');
      } else if (soal.tags == 'kurang') {
        return UserData.isMateriUnlocked('materi_kurang_screen');
      } else if (soal.tags == 'kali') {
        return UserData.isMateriUnlocked('materi_kali_screen');
      } else if (soal.tags == 'bagi') {
        return UserData.isMateriUnlocked('materi_bagi_screen');
      } else if (soal.tags == 'desimal') {
        return UserData.isMateriUnlocked('materi_desimal_screen');
      }
      
      // Jika tags == 'kenal', otomatis selalu true (terbuka sejak awal)
      return true; 
    }).toList();

    // Kocok daftar soal yang lolos sensor
    soalYangSudahTerbuka.shuffle();

    setState(() {
      // Mengambil 20 soal secara mutlak
      daftarSoalAktif = soalYangSudahTerbuka.take(20).toList();
    });
  }

  void cekJawaban(int index) {
    if (jawabanBenarGa != null) return;
    _timer?.cancel(); // Hentikan hitung mundur durasi kuis saat boks diklik

    var soal = daftarSoalAktif[nomorSekarang];
    bool betulanBenar = index == soal.jawabanBenar;

    setState(() {
      indexJawabanUser = index;
      jawabanBenarGa = betulanBenar;
      if (betulanBenar) {
        totalSkor += 5;
        AudioHelper.playSFX('sfx_benar.mp3');
      } else {
        AudioHelper.playSFX('sfx_salah.mp3');
        
        // --- SUNTIKAN INTEGRASI DASHBOARD CERDAS ---
        // Mendeteksi bab materi soal berdasarkan kata kunci pertanyaannya
        String babSoalIni = "kenal"; // Default awal
        String teksPertanyaan = soal.pertanyaan.toLowerCase();
        
        if (teksPertanyaan.contains("banding") || teksPertanyaan.contains("urut")) {
          babSoalIni = "banding";
        } else if (teksPertanyaan.contains("tambah") || teksPertanyaan.contains("gabung")) {
          babSoalIni = "tambah";
        } else if (teksPertanyaan.contains("kurang") || teksPertanyaan.contains("sisa") || teksPertanyaan.contains("ambil")) {
          babSoalIni = "kurang";
        } else if (teksPertanyaan.contains("kali") || teksPertanyaan.contains("lipat")) {
          babSoalIni = "kali";
        } else if (teksPertanyaan.contains("bagi") || teksPertanyaan.contains("rata")) {
          babSoalIni = "bagi";
        } else if (teksPertanyaan.contains("koma") || teksPertanyaan.contains("desimal")) {
          babSoalIni = "desimal";
        }
        
        // Catat secara senyap ke SharedPreferences
        UserData.catatSalahJawab(babSoalIni);
      }
    });

    int durasiJedaWaktu = betulanBenar ? 3000 : 6000;

    Future.delayed(Duration(milliseconds: durasiJedaWaktu), () {
      if (mounted) {
        if (nomorSekarang < daftarSoalAktif.length - 1) {
          setState(() {
            nomorSekarang++;
            jawabanBenarGa = null;
            indexJawabanUser = null;
            _mulaiTimer(); 
          });
        } else {
          _simpanHasilKuis();
          _showHasilDialog();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (daftarSoalAktif.isEmpty) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    
    var soal = daftarSoalAktif[nomorSekarang];
    List<String> labels = ["A", "B", "C", "D"];

    return PopScope(
      canPop: false, 
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldPop = await _tampilkanKonfirmasiKeluar();
        if (shouldPop && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pink.shade100, Colors.white, Colors.pink.shade50],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            Positioned(top: 100, left: -20, child: Icon(Icons.cloud, size: 100, color: Colors.white.withOpacity(0.6))),
            Positioned(top: 250, right: 20, child: Icon(Icons.auto_awesome, size: 30, color: Colors.pink.withOpacity(0.3))),
            Positioned(bottom: 200, left: 30, child: Icon(Icons.star, size: 20, color: Colors.pink.withOpacity(0.2))),

            SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.pinkAccent, size: 35),
                          onPressed: () async {
                            final shouldPop = await _tampilkanKonfirmasiKeluar();
                            if (shouldPop && mounted) Navigator.pop(context);
                          },
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.pinkAccent,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: Colors.pinkAccent.withOpacity(0.4), blurRadius: 8)],
                          ),
                          child: Text(
                            "SOAL ${nomorSekarang + 1}/20", 
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)
                          ),
                        ),
                        const SizedBox(width: 48), 
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: LinearProgressIndicator(
                            value: _detikSisa / 90,
                            backgroundColor: Colors.white,
                            color: _detikSisa < 20 ? Colors.red : Colors.pinkAccent,
                            minHeight: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Lottie.asset(
                              'assets/lottie/sand_clock.json',
                              height: 32, 
                              fit: BoxFit.contain,
                              animate: _detikSisa > 0 && jawabanBenarGa == null, 
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "SISA WAKTU: $_detikSisa DETIK", 
                              style: TextStyle(
                                fontWeight: FontWeight.w900, 
                                color: _detikSisa < 20 ? Colors.red : Colors.pink.shade900, 
                                fontSize: 13,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // --- FIX UTAMA: Widget Center & BoxConstraints Dihapus ---
                  // Sekarang SingleChildScrollView langsung memakan ruang maksimal layar desktop tanpa terpotong!
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          _buildPapanAturanKuis(),
                          const SizedBox(height: 15),

                          _buildBubblyCard(
                            color: Colors.pinkAccent,
                            child: Column(
                              children: [
                                if (soal.tipe == TipeSoal.gambar && soal.dataVisual != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                                    margin: const EdgeInsets.only(bottom: 15),
                                    decoration: BoxDecoration(
                                      color: Colors.pink.shade50,
                                      borderRadius: BorderRadius.circular(25),
                                      border: Border.all(color: Colors.pink.shade100, width: 2)
                                    ),
                                    child: FittedBox( 
                                      fit: BoxFit.scaleDown,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          _buildMiniVisualWrapper(
                                            child: MasterVisualPecahan(
                                              bulat: 0,
                                              pembilang: soal.dataVisual!['p']!,
                                              penyebut: soal.dataVisual!['y']!,
                                              color: Colors.pinkAccent,
                                              model: getModelSesuaiSoal(soal.pertanyaan), 
                                              size: 90, 
                                            ),
                                          ),
                                          
                                          if (soal.dataVisual!.containsKey('p2')) ...[
                                            _buildVisualSeparator(), 
                                            _buildMiniVisualWrapper(
                                              child: MasterVisualPecahan(
                                                bulat: 0,
                                                pembilang: soal.dataVisual!['p2']!,
                                                penyebut: soal.dataVisual!['y2']!,
                                                color: Colors.blue.shade600,
                                                model: getModelSesuaiSoal(soal.pertanyaan), 
                                                size: 90,
                                              ),
                                            ),
                                          ],

                                          if (soal.dataVisual!.containsKey('p3')) ...[
                                            _buildVisualSeparator(), 
                                            _buildMiniVisualWrapper(
                                              child: MasterVisualPecahan(
                                                bulat: 0,
                                                pembilang: soal.dataVisual!['p3']!,
                                                penyebut: soal.dataVisual!['y3']!,
                                                color: Colors.green.shade600, 
                                                model: getModelSesuaiSoal(soal.pertanyaan), 
                                                size: 90,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                _formatTeksSoal(soal.pertanyaan),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),

                          ...List.generate(soal.pilihan.length, (index) {
                            bool isCorrectIdx = index == soal.jawabanBenar;
                            bool isUserIdx = index == indexJawabanUser;
                            
                            Color cardColor = Colors.white;
                            Color borderColor = Colors.pink.shade100;
                            if (jawabanBenarGa != null) {
                              if (isCorrectIdx) {
                                cardColor = Colors.green.shade50;
                                borderColor = Colors.green;
                              } else if (isUserIdx) {
                                cardColor = Colors.red.shade50;
                                borderColor = Colors.red;
                              }
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: InkWell(
                                onTap: () => cekJawaban(index),
                                borderRadius: BorderRadius.circular(25),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  padding: const EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: cardColor,
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(color: borderColor, width: 4),
                                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.pink.shade400,
                                        radius: 20,
                                        child: Text(labels[index], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                                      ),
                                      const SizedBox(width: 15),
                                      Expanded(child: _formatTeksSoal(soal.pilihan[index], isJawaban: true)),
                                      if (jawabanBenarGa != null)
                                        Icon(
                                          isCorrectIdx ? Icons.check_circle : (isUserIdx ? Icons.cancel : null),
                                          color: isCorrectIdx ? Colors.green : Colors.red,
                                          size: 30,
                                        )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (jawabanBenarGa != null)
              Container(
                color: Colors.black12,
                child: Center(
                  child: Lottie.asset(
                    jawabanBenarGa! ? 'assets/lottie/animasi_benar.json' : 'assets/lottie/animasi_salah.json',
                    width: 280,
                    repeat: false,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPapanAturanKuis() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.pink.shade200, width: 2),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.timer_rounded, color: Colors.pink.shade800, size: 20),
              const SizedBox(width: 8),
              Text("Aturan Uji Nyali Kuis 🕒", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.pink.shade900)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            "• Baca pertanyaan dengan teliti, perhatikan gambar pecahan yang muncul di kotak atas.\n"
            "• Klik salah satu pilihan jawaban A, B, C, atau D sebelum garis sisa waktu kehabisan ya!",
            style: TextStyle(fontSize: 12, color: Colors.grey.shade800, height: 1.3, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildBubblyCard({required Widget child, required Color color}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: color.withOpacity(0.4), width: 5),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: child,
    );
  }

  void _showHasilDialog() {
    AudioHelper.stopBGM();
    AudioHelper.playSFX('sfx_menang.mp3');

    int jumlahBintang = 0;
    if (totalSkor >= 90) {
      jumlahBintang = 5;
    } else if (totalSkor >= 75) {
      jumlahBintang = 4;
    } else if (totalSkor >= 50) {
      jumlahBintang = 3;
    } else if (totalSkor >= 30) {
      jumlahBintang = 2;
    } else if (totalSkor > 0) {
      jumlahBintang = 1;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(35)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset('assets/lottie/piala.json', width: 180),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Icon(
                  index < jumlahBintang ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: Colors.pinkAccent, 
                  size: 45,
                );
              }),
            ),
            
            const SizedBox(height: 10),
            const Text("HORE! SELESAI!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.pinkAccent)),
            const SizedBox(height: 5),
            Text("$totalSkor", style: const TextStyle(fontSize: 60, fontWeight: FontWeight.w900, color: Colors.pinkAccent)),
            const SizedBox(height: 20),
            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pinkAccent,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                AudioHelper.playBGM('bgm_menu.mp3');
              },
              child: const Text("KEMBALI KE MENU", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}