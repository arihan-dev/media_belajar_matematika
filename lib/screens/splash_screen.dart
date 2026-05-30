import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'onboarding_screen.dart'; 

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // PINDAH OTOMATIS KE ONBOARDING SETELAH 4 DETIK
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Dekorasi Lingkaran Latar Belakang
          Positioned(
            top: -50,
            right: -50,
            child: CircleAvatar(radius: 100, backgroundColor: Colors.purple.shade50),
          ),
          Positioned(
            bottom: -30,
            left: -30,
            child: CircleAvatar(radius: 80, backgroundColor: Colors.blue.shade50),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. JUDUL APLIKASI (MENGGUNAKAN GIF)
                // Dipindah ke atas agar pandangan pertama langsung tertuju ke judul
                Image.asset(
                  'assets/images/judul_animasi.gif', 
                  width: 300, // Ukuran disesuaikan agar proporsional
                  fit: BoxFit.contain,
                ),
                
                const SizedBox(height: 10),

                // 2. LOTTIE ANIMASI UTAMA
                Lottie.asset(
                  'assets/lottie/animasi_awal.json', 
                  width: 250,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 40),

                // 3. LOADING INDICATOR CERIA
                Column(
                  children: [
                    const CircularProgressIndicator(
                      color: Colors.purple,
                      strokeWidth: 6,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      "MENYIAPKAN PETUALANGAN...",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Colors.purple.shade300,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}