import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'main_menu.dart'; 

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // --- SUBSTANSI AKADEMIK REVISI DOSEN (4 SLIDE) ---
  final List<Map<String, dynamic>> dataOnboarding = [
    {
      "title": "Halo, Sahabat Pecahan! 👋",
      "subtitle": "Target Pembelajaran & Kelas 5 SD",
      "desc": "Selamat datang di Dunia Pecahan! Aplikasi ini dirancang khusus sebagai media edukasi Matematika Kelas 5 sesuai kurikulum. Tujuannya agar kamu bisa menguasai konsep pecahan secara visual, interaktif, dan menyenangkan tanpa bosan!",
      "anim": "assets/lottie/onboarding_1.json",
      "color": "FF9800",
      "features": ["Sesuai Materi Kelas 5 SD", "Belajar Mandiri Berbasis Visual", "Tujuan: Paham Konsep Konkret"]
    },
    {
      "title": "Jelajahi Peta Materi 🗺️",
      "subtitle": "7 Gerbang Pengetahuan Pecahan",
      "desc": "Kamu akan berpetualang melewati 7 tingkatan materi terstruktur: Mulai dari Mengenal Konsep Dasar, Membandingkan Ukuran, Operasi Penjumlahan & Pengurangan, Perkalian & Pembagian Lab, hingga puncaknya menguasai Bilangan Desimal!",
      "anim": "assets/lottie/onboarding_2.json",
      "color": "2196F3",
      "features": ["Materi 1-4: Dasar & Operasi", "Materi 5-6: Lab Kali & Bagi", "Materi 7: Puncak Taman Koma"]
    },
    {
      "title": "Uji Kemampuanmu! 🎯",
      "subtitle": "Evaluasi Interaktif Kuis & Game",
      "desc": "Asah tajam otakmu lewat dua jenis menu evaluasi cerdas: Selesaikan 20 Tantangan Kuis Pecahan Adaptif di papan aturan, serta mainkan Mini Game Drag & Drop interaktif untuk mencocokkan kesetaraan ukuran pecahan secara real-time!",
      "anim": "assets/lottie/onboarding_3.json",
      "color": "4CAF50", // Warna Hijau Segar Baru untuk Slide Evaluasi
      "features": ["Kuis Evaluasi 20 Soal Acak", "Game Mekanis Drag & Drop", "Melatih Refleks Motorik Anak"]
    },
    {
      "title": "Rapor Monitor Pintar 📊",
      "subtitle": "Fitur Cerdas Guru & Orang Tua",
      "desc": "Seluruh riwayat skor, lencana prestasi, dan tanggal pengerjaan kuis akan direkam otomatis. Dilengkapi sistem kecerdasan buatan lokal yang mampu mendiagnosis materi terlemah anak untuk memberikan rekomendasi belajar yang pas!",
      "anim": "assets/lottie/onboarding_4.json", // File Lottie ke-4 pilihan Ari
      "color": "9C27B0",
      "features": ["Grafik Batang Nilai Estetik", "Diagnosis Materi Terlemah", "Rekomendasi Otomatis Asisten"]
    },
  ];

  @override
  Widget build(BuildContext context) {
    double lebarLayar = MediaQuery.of(context).size.width;
    bool isDesktop = lebarLayar > 800;

    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND GRADASI DINAMIS MENGIKUTI TEMA SLIDE
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")).withOpacity(0.35),
                  Colors.white,
                  Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")).withOpacity(0.05),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 650), 
                child: Column(
                  children: [
                    // TOMBOL LEWATI (SKIP)
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                        child: TextButton(
                          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainMenu())),
                          child: const Text(
                            "Lewati ⏭️", 
                            style: TextStyle(color: Colors.blueGrey, fontWeight: FontWeight.bold, fontSize: 14, fontFamily: 'Quicksand')
                          ),
                        ),
                      ),
                    ),

                    // AREA KONTEN UTAMA SLIDE SLIDER
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (v) => setState(() => _currentPage = v),
                        itemCount: dataOnboarding.length,
                        itemBuilder: (context, i) {
                          Color warnaTema = Color(int.parse("0xFF${dataOnboarding[i]['color']}"));

                          return SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center, 
                              children: [
                                const SizedBox(height: 10),
                                // VISUALISASI ANIMASI LOTTIE
                                Lottie.asset(
                                  dataOnboarding[i]['anim']!, 
                                  width: isDesktop ? 280 : lebarLayar * 0.65,
                                  height: 220,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    // Antisipasi jika file Lottie ke-4 belum di-copy ke assets agar tidak crash
                                    return Icon(Icons.analytics_rounded, size: 150, color: warnaTema);
                                  },
                                ),

                                const SizedBox(height: 25),

                                // BOKS BLOK KONTEN ESTETIK
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 25),
                                  child: Container(
                                    padding: const EdgeInsets.all(22),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.93),
                                      borderRadius: BorderRadius.circular(35),
                                      border: Border.all(color: warnaTema.withOpacity(0.3), width: 3),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.06),
                                          blurRadius: 25,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Text(
                                          dataOnboarding[i]['title']!, 
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: warnaTema, fontFamily: 'Quicksand')
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          dataOnboarding[i]['subtitle']!.toUpperCase(), 
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey.shade600, letterSpacing: 1.2, fontFamily: 'Quicksand')
                                        ),
                                        const Divider(height: 25, thickness: 1),
                                        Text(
                                          dataOnboarding[i]['desc']!, 
                                          textAlign: TextAlign.center, 
                                          style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5, fontWeight: FontWeight.w600, fontFamily: 'Quicksand'),
                                        ),
                                        const SizedBox(height: 15),
                                        
                                        // INTEGRASI VISUAL TAMBAHAN: CHIPS HIGHLIGHT FITUR KUNCI
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 8,
                                          alignment: WrapAlignment.center,
                                          children: (dataOnboarding[i]['features'] as List<String>).map((fitur) {
                                            return Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: warnaTema.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(15),
                                                border: Border.all(color: warnaTema.withOpacity(0.2)),
                                              ),
                                              child: Text(
                                                fitur,
                                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: warnaTema, fontFamily: 'Quicksand'),
                                              ),
                                            );
                                          }).toList(),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    // NAVBAR BAWAH (INDIKATOR TITIK & TOMBOL BULAT KENYAL)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 10, 30, 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // TIGA/EMPAT TITIK INDIKATOR HALAMAN
                          Row(
                            children: List.generate(dataOnboarding.length, (index) => 
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: _currentPage == index ? 26 : 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: _currentPage == index 
                                      ? Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")) 
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5)
                                ),
                              )),
                          ),

                          // TOMBOL BULAT SELESAI / LANJUT
                          SizedBox(
                            width: 65,
                            height: 65,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")),
                                shape: const CircleBorder(),
                                elevation: 6,
                                padding: EdgeInsets.zero,
                              ),
                              onPressed: () {
                                if (_currentPage == dataOnboarding.length - 1) {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainMenu()));
                                } else {
                                  _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
                                }
                              },
                              child: Icon(
                                _currentPage == dataOnboarding.length - 1 ? Icons.done_all_rounded : Icons.arrow_forward_ios_rounded, 
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}