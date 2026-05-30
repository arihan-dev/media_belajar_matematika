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

  final List<Map<String, String>> dataOnboarding = [
    {
      "title": "Halo, Sahabat Pecahan!",
      "desc": "Selamat datang di Dunia Pecahan! Di sini, matematika tidak lagi membosankan. Kita akan belajar konsep pecahan lewat bantuan visual kue, cokelat, dan benda seru lainnya yang mudah dipahami.",
      "anim": "assets/lottie/onboarding_1.json",
      "color": "FF9800" 
    },
    {
      "title": "Belajar Sambil Bermain",
      "desc": "Jelajahi berbagai materi interaktif dan uji ketangkasanmu di Arena Bermain! Ada game Pizza Slicer, Balancer, hingga Runner yang dirancang khusus untuk melatih logikamu dengan cara yang asyik.",
      "anim": "assets/lottie/onboarding_2.json",
      "color": "2196F3" 
    },
    {
      "title": "Pantau Prestasimu",
      "desc": "Setiap kuis yang kamu kerjakan akan tercatat otomatis! Kamu bisa melihat perkembangan nilaimu, tanggal pengerjaan, hingga mengumpulkan lencana keren di menu Profil untuk ditunjukkan kepada Guru atau Orang Tua.",
      "anim": "assets/lottie/onboarding_3.json",
      "color": "9C27B0" 
    },
  ];

  @override
  Widget build(BuildContext context) {
    double lebarLayar = MediaQuery.of(context).size.width;
    bool isDesktop = lebarLayar > 800;

    return Scaffold(
      body: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")).withOpacity(0.4),
                  Colors.white,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 600), 
                child: Column(
                  children: [
                    // SKIP BUTTON TETAP DI ATAS
                    Align(
                      alignment: Alignment.topRight,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: TextButton(
                          onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainMenu())),
                          child: const Text("Lewati", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),

                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (v) => setState(() => _currentPage = v),
                        itemCount: dataOnboarding.length,
                        itemBuilder: (context, i) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center, 
                            children: [
                              const Spacer(flex: 2), 

                              Lottie.asset(
                                dataOnboarding[i]['anim']!, 
                                width: isDesktop ? 300 : lebarLayar * 0.7,
                                fit: BoxFit.contain,
                              ),

                              const SizedBox(height: 40),

                              // --- BLOK KONTEN TEKS ---
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 30),
                                child: Container(
                                  padding: const EdgeInsets.all(25),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.85), // Blok putih transparan
                                    borderRadius: BorderRadius.circular(30),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.5),
                                      width: 2,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        dataOnboarding[i]['title']!, 
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: isDesktop ? 30 : 26, 
                                          fontWeight: FontWeight.w900, 
                                          color: Color(int.parse("0xFF${dataOnboarding[i]['color']}")),
                                        )
                                      ),
                                      const SizedBox(height: 15),
                                      Text(
                                        dataOnboarding[i]['desc']!, 
                                        textAlign: TextAlign.center, 
                                        style: TextStyle(
                                          fontSize: isDesktop ? 17 : 15, 
                                          color: Colors.black87, 
                                          height: 1.5,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              const Spacer(flex: 3), 
                            ],
                          );
                        },
                      ),
                    ),

                    // NAVBAR BAWAH (INDIKATOR & TOMBOL)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 0, 30, 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: List.generate(dataOnboarding.length, (index) => 
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                width: _currentPage == index ? 24 : 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: _currentPage == index 
                                      ? Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")) 
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(5)
                                ),
                              )),
                          ),

                          SizedBox(
                            width: 65,
                            height: 65,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(int.parse("0xFF${dataOnboarding[_currentPage]['color']}")),
                                shape: const CircleBorder(),
                                elevation: 5,
                              ),
                              onPressed: () {
                                if (_currentPage == dataOnboarding.length - 1) {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainMenu()));
                                } else {
                                  _pageController.nextPage(duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
                                }
                              },
                              child: Icon(
                                _currentPage == dataOnboarding.length - 1 ? Icons.check : Icons.arrow_forward_ios, 
                                color: Colors.white,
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