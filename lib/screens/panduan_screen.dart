import 'package:flutter/material.dart';
import '../helpers/user_data.dart';
import '../helpers/audio_helper.dart';

class PanduanScreen extends StatelessWidget {
  const PanduanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "BUKU PANDUAN DIGITAL",
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2, fontFamily: 'Quicksand'),
          ),
          centerTitle: true,
          backgroundColor: Colors.indigo.shade400,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () {
              AudioHelper.playSFX('sfx_klik.mp3');
              Navigator.pop(context);
            },
          ),
          bottom: const TabBar(
            isScrollable: true,
            indicatorColor: Colors.amber,
            indicatorWeight: 4,
            labelColor: Colors.amber,
            unselectedLabelColor: Colors.white70,
            labelStyle: TextStyle(fontWeight: FontWeight.w900, fontFamily: 'Quicksand', fontSize: 13),
            tabs: [
              Tab(icon: Icon(Icons.menu_book_rounded), text: "1. Kurikulum"),
              Tab(icon: Icon(Icons.explore_rounded), text: "2. Eksplorasi Materi"),
              Tab(icon: Icon(Icons.extension_rounded), text: "3. Wahana Game"),
              Tab(icon: Icon(Icons.analytics_rounded), text: "4. Sistem Dashboard"),
            ],
          ),
        ),
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo.shade50, Colors.white, Colors.cyan.shade50],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            TabBarView(
              physics: const BouncingScrollPhysics(),
              children: [
                _buildTabSasaran(),
                _buildTabMateri(),
                _buildTabEvaluasi(),
                _buildTabRapor(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // TAB 1: LANDASAN KURIKULUM & TARGET
  // ==========================================
  Widget _buildTabSasaran() {
    return _buildContainerScroll(
      children: [
        _buildBoksJudul("Landasan Teoretis & Target Sasaran 🎯", Colors.indigo),
        const SizedBox(height: 15),
        _buildKartuPanduan(
          warnaPolesan: Colors.indigo,
          icon: Icons.school_rounded,
          judul: "Target Pengguna Proyek Aplikasi",
          deskripsi: "Ditujukan bagi siswa Sekolah Dasar (SD) Kelas 5 pada fase C. Aplikasi disesuaikan dengan karakteristik kognitif anak usia 10-12 tahun yang menurut Piaget berada pada masa transisi dari operasional konkret menuju operasional formal.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.indigo,
          icon: Icons.psychology_rounded,
          judul: "Tujuan Pembelajaran Berdasarkan Taksonomi Bloom",
          deskripsi: "• Kognitif (C1-C3): Siswa mampu mengingat, memahami, dan menghitung operasi pecahan biasa maupun bilangan desimal.\n"
                     "• Afektif (A1-A2): Menumbuhkan minat dan ketekunan belajar mandiri melalui media gamifikasi.\n"
                     "• Psikomotorik (P1-P2): Melatih koordinasi motorik visual anak melalui antarmuka Drag & Drop.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.indigo,
          icon: Icons.menu_book_rounded,
          judul: "Integrasi Kurikulum Merdeka",
          deskripsi: "Fokus pada capaian pembelajaran domain Bilangan, khususnya memvisualisasikan makna pecahan kesetaraan, menjumlahkan/mengurangi pecahan berpenyebut berbeda, serta konversi nilai menuju bentuk desimal bertanda koma.",
        ),
      ],
    );
  }

  // ==========================================
  // TAB 2: DETEL EKSPLORASI 7 MATERI UTAMA
  // ==========================================
  Widget _buildTabMateri() {
    return _buildContainerScroll(
      children: [
        _buildBoksJudul("Panduan Eksplorasi & Mekanisme 7 Materi Belajar 🗺️", Colors.orange),
        const SizedBox(height: 15),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.hourglass_top_rounded,
          judul: "Sistem Pengunci Gembok Waktu (Silent Detector)",
          deskripsi: "Untuk memastikan anak benar-benar membaca dan tidak sekadar menekan tombol lewati, halaman materi dilengkapi pelacak waktu pasif 60 detik. Tombol kembali akan bertindak sebagai kunci pembuka materi selanjutnya hanya setelah durasi terpenuhi.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.pie_chart_rounded,
          judul: "Gerbang 1: Mengenal Konsep Pecahan",
          deskripsi: "Aktivitas Siswa: Memahami struktur pembilang (bagian yang diambil) dan penyebut (total potongan keseluruhan) menggunakan visualisasi lingkaran potongan Kue Ulang Tahun berwarna merah muda jeli.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.layers_rounded,
          judul: "Gerbang 2: Lab Banding & Urut Pecahan",
          deskripsi: "Aktivitas Siswa: Melakukan komparasi ukuran secara langsung. Membandingkan dua atau tiga bentuk arsiran balok Biskuit Cokelat jeli untuk menentukan mana pecahan yang bernilai lebih besar atau lebih kecil.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.add_circle_outline_rounded,
          judul: "Gerbang 3: Dapur Penjumlahan Pecahan",
          deskripsi: "Aktivitas Siswa: Mempelajari algoritma penjumlahan pecahan berpenyebut berbeda. Siswa diajarkan menyamakan penyebut terlebih dahulu menggunakan KPK (Kelipatan Persekutuan Terkecil) melalui perantara resep kue jeli.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.remove_circle_outline_rounded,
          judul: "Gerbang 4: Toko Pengurangan Pecahan",
          deskripsi: "Aktivitas Siswa: Menghitung sisa porsi bahan makanan yang diambil atau dikurangi menggunakan custom painter arsir balok adonan cokelat yang interaktif.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.science_rounded,
          judul: "Gerbang 5: Lab Perkalian Pecahan",
          deskripsi: "Aktivitas Siswa: Bereksperimen melipatgandakan nilai pecahan. Menggunakan representasi visual cairan kimia berwarna di dalam wadah Gelas Takar Literan untuk mengalikan pembilang dengan pembilang serta penyebut dengan penyebut.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.groups_rounded,
          judul: "Gerbang 6: Lab Pembagian Pecahan",
          deskripsi: "Aktivitas Siswa: Membagi porsi makanan jeli secara merata kepada kumpulan robot pemandu. Memahami konsep pembagian pecahan sebagai operasi perkalian yang dibalik nilai pembilang dan penyebutnya.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.orange,
          icon: Icons.blur_on_rounded,
          judul: "Gerbang 7: Taman Koma (Bilangan Desimal)",
          deskripsi: "Aktivitas Siswa: Puncak materi pembelajaran. Mengubah pecahan biasa menjadi bilangan desimal berbasis koma menggunakan visualisasi kotak grid persepuluhan (10) dan perseratusan (100) yang imut dan sejuk.",
        ),
      ],
    );
  }

  // ==========================================
  // TAB 3: PANDUAN EVALUASI & 5 MODEL GAME
  // ==========================================
  Widget _buildTabEvaluasi() {
    return _buildContainerScroll(
      children: [
        _buildBoksJudul("Wahana Evaluasi Kuis & 5 Model Mini Game 🎮", Colors.green),
        const SizedBox(height: 15),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.fact_check_rounded,
          judul: "Modul Kuis Adaptif Berwaktu",
          deskripsi: "Berisi 20 butir soal pilihan ganda acak dengan batasan durasi jam pasir 90 detik. Kuis ini memiliki penyaring pintar: Soal materi tingkat lanjut (seperti desimal) tidak akan menyelinap keluar jika gerbang materinya belum dibuka oleh siswa.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.back_hand_rounded,
          judul: "Model Game 1: Drag & Drop Pecahan Senilai",
          deskripsi: "Mekanisme Uji: Siswa menggeser (drag) kartu pecahan jeli dari dermaga bawah dan melepaskannya (drop) tepat ke dalam target lingkaran atas yang memiliki kesetaraan luas visual objek (kue/cokelat/gelas).",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.local_pizza_rounded,
          judul: "Model Game 2: Pizza Slicer (Pemotong Pizza)",
          deskripsi: "Mekanisme Uji: Siswa ditantang memotong loyang pizza secara presisi dengan menentukan jumlah ketukan sesuai dengan angka pecahan penyebut yang diminta oleh robot pemandu kuis.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.balance_rounded,
          judul: "Model Game 3: Balancer Weight (Timbangan Adil)",
          deskripsi: "Mekanisme Uji: Menaruh dua buah pecahan visual yang berbeda ukuran di atas timbangan jembatan kiri dan kanan, lalu memasang simbol perbandingan (< , > , atau =) agar timbangan berdiri seimbang.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.directions_run_rounded,
          judul: "Model Game 4: Runner Fraction (Pelari Angka)",
          deskripsi: "Mekanisme Uji: Mengendalikan karakter anak melompati rintangan di lintasan balap, di mana anak harus memilih jalur koordinat yang memiliki pecahan dengan nilai paling besar untuk memenangkan mahkota.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.green,
          icon: Icons.cookie_rounded,
          judul: "Model Game 5: Pembuat Adonan (Baker Match)",
          deskripsi: "Mekanisme Uji: Menggabungkan beberapa pecahan bahan adonan kue di dapur secara cepat hingga mencapai akumulasi nilai utuh angka 1 (satu loyang matang sempurna) sebelum waktu habis.",
        ),
      ],
    );
  }

  // ==========================================
  // TAB 4: DASHBOARD & DIAGNOSIS PINTAR
  // ==========================================
  Widget _buildTabRapor() {
    // Membaca hasil diagnosis materi terlemah secara dinamis
    String babTerlemah = UserData.getMateriPalingLemah();
    
    return _buildContainerScroll(
      children: [
        _buildBoksJudul("Analisis Dashboard Pendidik & Orang Tua 📊", Colors.purple),
        const SizedBox(height: 15),
        _buildKartuPanduan(
          warnaPolesan: Colors.purple,
          icon: Icons.insights_rounded,
          judul: "Visualisasi Grafik Batang Kuantitatif",
          deskripsi: "Data riwayat nilai kuis yang tersimpan di SharedPreferences diekstrak menjadi grafik balok berwarna dinamis (Hijau >= 80, Oranye >= 60, Merah < 60) lengkap dengan *timestamp* waktu pengerjaan presisi.",
        ),
        _buildKartuPanduan(
          warnaPolesan: Colors.purple,
          icon: Icons.auto_awesome_motion_rounded,
          judul: "Sistem Rekomendasi Kualitatif Otomatis",
          deskripsi: "Sistem mendiagnosis input salah jawab siswa secara real-time saat kuis. Berdasarkan kalkulasi tersebut, asisten robot di lembar laporan secara cerdas akan langsung memunculkan saran perbaikan materi secara spesifik.\n\n"
                     "📌 Status Diagnosis Saat Ini: Kategori terlemah terdeteksi pada kode indeks -> [$babTerlemah]",
        ),
      ],
    );
  }

  // --- WIDGET HELPER MAKER PANDUAN ---

  Widget _buildContainerScroll({required List<Widget> children}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      physics: const BouncingScrollPhysics(),
      child: Column(children: children),
    );
  }

  Widget _buildBoksJudul(String teks, Color col) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 15),
      decoration: BoxDecoration(
        color: col.withOpacity(0.12),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: col.withOpacity(0.3), width: 2),
      ),
      child: Text(
        teks,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: col.withOpacity(0.85), fontFamily: 'Quicksand'),
      ),
    );
  }

  Widget _buildKartuPanduan({
    required Color warnaPolesan,
    required IconData icon,
    required String judul,
    required String deskripsi,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: warnaPolesan.withOpacity(0.15), width: 2),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: warnaPolesan.withOpacity(0.1),
            radius: 22,
            child: Icon(icon, color: warnaPolesan, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  judul,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w900, color: Colors.black87, fontFamily: 'Quicksand'),
                ),
                const SizedBox(height: 6),
                Text(
                  deskripsi,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700, height: 1.5, fontFamily: 'Quicksand'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}