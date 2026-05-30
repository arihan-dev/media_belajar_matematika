import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioHelper {
  static final AudioPlayer _bgmPlayer = AudioPlayer();
  static String? _currentBgm; 

  static Future<void> playBGM(String fileName) async {
    try {
      // Jika lagu yang sama sedang diputar, abaikan
      if (_currentBgm == fileName && _bgmPlayer.state == PlayerState.playing) {
        return;
      }

      // Hentikan secara total sebelum ganti lagu
      await _bgmPlayer.stop();
      _currentBgm = fileName;
      
      // Setting ulang source dan mode
      await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
      
      // Gunakan resume/play dengan memastikan source sudah diatur
      await _bgmPlayer.play(AssetSource('audio/$fileName'), volume: 0.3);
      
      if (kDebugMode) print("Playing BGM: $fileName");
    } catch (e) {
      if (kDebugMode) print("Error playing BGM: $e");
    }
  }

  static Future<void> stopBGM() async {
    await _bgmPlayer.stop();
    _currentBgm = null;
  }

  static Future<void> playSFX(String fileName) async {
    try {
      // Untuk SFX, kita buat instance sekali pakai agar tidak menumpuk memori
      final AudioPlayer sfxPlayer = AudioPlayer();
      await sfxPlayer.play(AssetSource('audio/$fileName'));
      
      // Hapus instance setelah selesai bunyi agar tidak membebani RAM
      sfxPlayer.onPlayerComplete.listen((_) => sfxPlayer.dispose());
    } catch (e) {
      if (kDebugMode) print("Error playing SFX: $e");
    }
  }
}