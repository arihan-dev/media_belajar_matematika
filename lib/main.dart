import 'package:flutter/material.dart';
import 'helpers/user_data.dart';
import 'screens/splash_screen.dart'; 

void main() async {
  // Memastikan jembatan native Flutter sudah siap sebelum inisialisasi database
  WidgetsFlutterBinding.ensureInitialized();
  
  // Mengunci inisialisasi SharedPreferences lokal
  await UserData.init(); 

  runApp(const MediaBelajarPecahan());
}

class MediaBelajarPecahan extends StatelessWidget {
  const MediaBelajarPecahan({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Petualangan Pecahan',
      
      // KUNCI UTAMA: Penjaga Ukuran Teks Tetap Aktif Tanpa Beban DevicePreview
      builder: (context, child) {
        return MediaQuery(
          // Mengunci skala teks agar tidak membesar/mengecil mengikuti pengaturan font di OS Windows/HP
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
          child: child!,
        );
      },
      
      theme: ThemeData(
        useMaterial3: true,
        // KUNCI FONT KE FILE LOKAL ASSETS
        fontFamily: 'Quicksand', 
        primarySwatch: Colors.purple,
      ),
      home: const SplashScreen(), 
    );
  }
}