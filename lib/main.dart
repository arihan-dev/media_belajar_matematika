import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'helpers/user_data.dart';
import 'screens/splash_screen.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UserData.init(); 

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MediaBelajarPecahan(),
    ),
  );
}

class MediaBelajarPecahan extends StatelessWidget {
  const MediaBelajarPecahan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      
      // UPGRADE: Menggabungkan DevicePreview.appBuilder dengan Penjaga Ukuran Teks (Anti-Melar)
      builder: (context, child) {
        // 1. Jalankan pembentuk UI dari DevicePreview dulu
        Widget customChild = DevicePreview.appBuilder(context, child);
        
        // 2. Bungkus dengan MediaQuery untuk mengunci skala teks agar tidak membesar/mengecil mengikuti OS HP
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
          child: customChild,
        );
      },
      
      debugShowCheckedModeBanner: false,
      title: 'Petualangan Pecahan',
      theme: ThemeData(
        useMaterial3: true,
        // --- UPGRADE UTAMA: KUNCI FONT KE FILE LOKAL ASSETS ---
        fontFamily: 'Quicksand', 
        primarySwatch: Colors.purple,
      ),
      home: const SplashScreen(), 
    );
  }
}