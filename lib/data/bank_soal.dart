import '../models/soal_model.dart';

List<Soal> bankSoalLengkap = [
  // =======================================================
  // KATEGORI 1: MENGENAL PECAHAN (18 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Ibu memotong kue pizza menjadi 4 bagian sama besar. Satu potong kue bernilai...",
    tipe: TipeSoal.teks,
    pilihan: ["1/2", "1/4", "4/1", "2/4"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat gambar coklat di atas! Berapakah nilai pecahan untuk bagian kotak coklat yang diwarnai?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 3},
    pilihan: ["1/2", "2/3", "1/3", "3/1"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Ibu memotong sebuah kue bolu menjadi 8 bagian sama besar. Adik mengambil 3 bagian. Berapa bagian kue yang diambil adik?",
    tipe: TipeSoal.cerita,
    pilihan: ["3/8", "5/8", "8/3", "1/8"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Pada lambang pecahan 2/5, angka 5 yang di bawah disebut sebagai...",
    tipe: TipeSoal.teks,
    pilihan: ["Pembilang", "Sisa", "Hasil", "Penyebut"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat gambar lingkaran kue di atas! Berapa pecahan untuk bagian kue yang sudah hilang atau dimakan?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 4},
    pilihan: ["1/4", "3/4", "2/4", "4/4"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Budi memotong sebatang coklat menjadi 6 bagian sama rata. Dia memberikan 2 bagian kepada Kakak. Berapa bagian coklat yang diterima Kakak?",
    tipe: TipeSoal.cerita,
    pilihan: ["1/6", "4/6", "2/6", "6/2"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lambang pecahan untuk kata 'tiga per sepuluh' ditulis dengan...",
    tipe: TipeSoal.teks,
    pilihan: ["3/10", "10/3", "3/100", "1/3"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat visual takaran gelas di atas! Berapa bagian air sirup yang mengisi volume dalam gelas tersebut?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 2, 'y': 5},
    pilihan: ["3/5", "2/5", "1/5", "5/2"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Susi membagi sebatang coklat panjang menjadi 7 bagian sama besar. 4 bagian diberikan kepada temannya. Berapa bagian pecahan coklat yang diberikan?",
    tipe: TipeSoal.cerita,
    pilihan: ["3/7", "7/4", "1/7", "4/7"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Pecahan yang memiliki nilai pembilang angka 5 dan penyebut angka 12 ditulis...",
    tipe: TipeSoal.teks,
    pilihan: ["12/5", "5/12", "5/7", "7/5"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat coklat batang di atas! Jika coklat belum dimakan sama sekali, nilai pecahan keseluruhannya adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 8, 'y': 8},
    pilihan: ["0/8", "4/8", "8/8", "1/8"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Deni membawa sebuah kue bolu dan memotongnya menjadi 9 bagian sama besar. Jika 4 bagian dipindahkan ke piring, berapa pecahan kue di piring?",
    tipe: TipeSoal.cerita,
    pilihan: ["4/9", "5/9", "9/4", "1/9"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lambang pecahan dua per lima yang tepat di bawah ini adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["5/2", "1/2", "2/15", "2/5"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat visual kue di atas! Berapakah bagian nilai pecahan kue yang belum dimakan (masih ada)?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 4, 'y': 9}, 
    pilihan: ["9/4", "5/9", "4/9", "1/9"],
    jawabanBenar: 1, 
  ),
  Soal(
    pertanyaan: "Ayah memotong kue gulung menjadi 5 bagian sama rata. 1 bagian dimakan oleh Adik. Berapa pecahan bagian kue yang dimakan Adik?",
    tipe: TipeSoal.cerita,
    pilihan: ["1/5", "4/5", "5/1", "2/5"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Kue utuh yang dipotong menjadi 4 bagian dan masih ada 4 bagian (4/4) nilainya sama dengan kue sebanyak...",
    tipe: TipeSoal.teks,
    pilihan: ["0", "4", "1 buah", "2 buah"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat takaran air gelas di atas! Jika diisi air sampai menyentuh garis batas paling penuh, pecahan nilainya adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 6, 'y': 6},
    pilihan: ["1/6", "6/1", "0/6", "6/6"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Rani membeli kue lapis lalu membaginya menjadi 10 potong sama besar. Jika 3 potong diberikan ke kakek, berapa pecahan kue yang diberikan?",
    tipe: TipeSoal.cerita,
    pilihan: ["7/10", "3/10", "10/3", "1/3"],
    jawabanBenar: 1,
  ),

  // =======================================================
  // KATEGORI 2: MEMBANDINGKAN PECAHAN (18 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Tanda perbandingan yang tepat untuk mengisi 3/5 ... 2/5 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["<", "=", ">", "Semua salah"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Bandingkan dua takaran air sirup di gelas di atas! Manakah tanda yang benar untuk gelas kiri ... gelas kanan?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 2, 'p2': 1, 'y2': 4},
    pilihan: ["<", ">", "=", "Salah semua"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Toni memotong kue rasa keju menjadi 4 bagian. Sisi memotong kue rasa coklat menjadi 6 bagian. Jika ukuran kue awalnya sama besar, satu potong kue siapakah yang lebih LEBAR?",
    tipe: TipeSoal.cerita,
    pilihan: ["Potongan Sisi", "Sama lebar", "Tidak tahu", "Potongan Toni"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Manakah pecahan di bawah ini yang nilainya paling KECIL?",
    tipe: TipeSoal.teks,
    pilihan: ["1/2", "1/5", "1/3", "1/10"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Bandingkan dua visual coklat batang di atas! Tanda perbandingan yang cocok adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 2, 'y': 6, 'p2': 4, 'y2': 6},
    pilihan: ["<", ">", "=", "Semua salah"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Deni membawa air minum sebanyak 4/7 liter, sedangkan Eko membawa air sirup sebanyak 6/7 liter. Air milik siapa yang volume takarannya lebih SEDIKIT?",
    tipe: TipeSoal.cerita,
    pilihan: ["Eko", "Deni", "Sama banyak", "Tidak ada"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Tanda hubung matematika yang benar untuk 1/3 ... 1/2 adalah...",
    tipe: TipeSoal.teks,
    pilihan: [">", "=", "Salah semua", "<"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat lingkaran kue pizza di atas! Manakah pecahan pilihan yang nilainya LEBIH KECIL dari gambar tersebut?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 2, 'y': 4},
    pilihan: ["3/4", "1/4", "4/4", "2/2"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Ibu memotong manisnya kue bolu. Ali memakan 3/8 bagian, sedangkan Budi memakan 2/8 bagian. Siapa anak yang makan bagian kue lebih SEDIKIT?",
    tipe: TipeSoal.cerita,
    pilihan: ["Budi", "Ali", "Sama banyak", "Tidak tahu"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Manakah pernyataan tentang pecahan berikut ini yang bernilai BENAR?",
    tipe: TipeSoal.teks,
    pilihan: ["1/4 > 1/2", "3/5 < 1/5", "2/6 = 1/3", "1/10 = 1/2"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat visual sisa kue di atas piring! Manakah pecahan pilihan di bawah yang nilainya SAMA BESAR dengan gambar kue tersebut?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 2},
    pilihan: ["2/4", "1/3", "1/4", "3/8"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "coklat milik Citra panjangnya 5/9 bagian, sedangkan coklat milik Dina sepanjang 2/9 bagian. coklat siapa yang lebih PANJANG?",
    tipe: TipeSoal.cerita,
    pilihan: ["Dina", "Citra", "Sama panjang", "Semua pendek"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Pecahan 4/10 ... 7/10. Tanda perbandingan yang tepat untuk mengisi titik-titik tersebut adalah...",
    tipe: TipeSoal.teks,
    pilihan: [">", "<", "=", "Semua salah"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Bandingkan coklat kotak kiri dengan coklat kanan di atas! Manakah tanda yang cocok?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 4, 'p2': 1, 'y2': 4},
    pilihan: ["<", "=", ">", "Salah semua"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Kucing Roni minum 2/5 liter susu, sedangkan kucing Soni menghabiskan 3/5 liter susu. Susu di dalam gelas milik siapa yang sisanya tersisa lebih BANYAK?",
    tipe: TipeSoal.cerita,
    pilihan: ["Gelas Kucing Roni", "Gelas Kucing Soni", "Sama habis", "Salah semua"],
    jawabanBenar: 0, 
  ),
  Soal(
    pertanyaan: "Pecahan yang nilainya BERBEDA (tidak senilai) dengan pecahan 1/2 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["2/4", "3/6", "5/10", "2/5"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat takaran air sirup pada gelas kiri dengan gelas kanan di atas! Tanda hubung yang benar adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 4, 'y': 8, 'p2': 1, 'y2': 2},
    pilihan: ["=", ">", "<", "Semua salah"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Gelas X berisi 3/4 liter sirup jeruk. Gelas Y berisi 1/4 liter sirup jeruk. Gelas mana yang isinya paling sedikit (mendekati KOSONG)?",
    tipe: TipeSoal.cerita,
    pilihan: ["Gelas X", "Sama penuh", "Gelas Y", "Tidak ada"],
    jawabanBenar: 2,
  ),

  // =======================================================
  // KATEGORI 3: MENGURUTKAN PECAHAN (18 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Urutkan kelompok pecahan berikut dari urutan yang paling TERKECIL: 4/7, 1/7, 5/7",
    tipe: TipeSoal.teks,
    pilihan: ["4/7, 1/7, 5/7", "1/7, 4/7, 5/7", "5/7, 4/7, 1/7", "1/7, 5/7, 4/7"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat 3 potong kue pizza di atas! Urutkan pecahan pizza tersebut dari ukuran yang PALING BESAR!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 4, 'p2': 1, 'y2': 2, 'p3': 1, 'y3': 3},
    pilihan: ["1/2, 1/3, 1/4", "1/4, 1/3, 1/2", "1/3, 1/2, 1/4", "Sama ukuran"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Rani membeli air sirup sepanjang 1/4 liter, Siti sepanjang 3/4 liter, dan Ayu sepanjang 2/4 liter. Urutan nama anak dari yang membawa air sirup paling BANYAK adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["Rani, Ayu, Siti", "Siti, Rani, Ayu", "Siti, Ayu, Rani", "Ayu, Rani, Siti"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Susunlah pecahan berikut ke dalam urutan dari yang TERBESAR: 2/9, 7/9, 5/9",
    tipe: TipeSoal.teks,
    pilihan: ["7/9, 5/9, 2/9", "2/9, 5/9, 7/9", "5/9, 7/9, 2/9", "7/9, 2/9, 5/9"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat takaran air manis sirup pada 3 gelas di atas! Urutkan isi gelas dari yang sirupnya paling SEDIKIT!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 4, 'y': 5, 'p2': 1, 'y2': 5, 'p3': 2, 'y3': 5},
    pilihan: ["4/5, 2/5, 1/5", "1/5, 2/5, 4/5", "2/5, 1/5, 4/5", "Sama rata"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "coklat Merah panjangnya 2/10 meter, coklat Kuning 8/10 meter, dan coklat Hijau 5/10 meter. Urutan warna coklat dari yang ukurannya paling PENDEK adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["Kuning, Hijau, Merah", "Merah, Kuning, Hijau", "Merah, Hijau, Kuning", "Hijau, Merah, Kuning"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Kelompok pecahan manakah di bawah ini yang sudah tersusun urut rapi dari yang TERKECIL?",
    tipe: TipeSoal.teks,
    pilihan: ["3/6, 2/6, 5/6", "1/6, 2/6, 5/6", "5/6, 2/6, 1/6", "1/6, 5/6, 2/6"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat barisan potongan coklat batang di atas! Urutkan pecahan coklat dari yang ukurannya PALING BESAR bagian sisanya!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 6, 'p2': 5, 'y2': 6, 'p3': 3, 'y3': 6},
    pilihan: ["5/6, 3/6, 1/6", "1/6, 3/6, 5/6", "3/6, 5/6, 1/6", "Sama habis"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Tiga loyang kue dipotong sama besar. Kue A dimakan sebanyak 2/5 bagian, kue B dimakan 4/5 bagian, kue C dimakan 1/5 bagian. Urutan kue dari yang dimakan paling BANYAK?",
    tipe: TipeSoal.cerita,
    pilihan: ["Kue B, Kue A, Kue C", "Kue A, Kue B, Kue C", "Kue C, Kue A, Kue B", "Semua sama"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Urutan deretan pecahan dari yang TERBESAR ke TERKECIL berikut ini yang tepat adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["1/2, 1/3, 1/4", "1/4, 1/3, 1/2", "1/3, 1/4, 1/2", "1/2, 1/4, 1/3"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat 3 buah piring sisa kue di atas! Urutkan piring dari yang isinya paling SEDIKIT sisa kuenya!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 8, 'p2': 7, 'y2': 8, 'p3': 1, 'y3': 8},
    pilihan: ["7/8, 3/8, 1/8", "3/8, 1/8, 7/8", "1/8, 3/8, 7/8", "Sama rata"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Budi memiliki coklat sepanjang 1/2 meter, Tono sepanjang 1/5 meter, dan Dedi sepanjang 1/3 meter. Urutan nama anak dari yang memiliki coklat paling PENDEK adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["Tono, Dedi, Budi", "Budi, Dedi, Tono", "Tono, Budi, Dedi", "Dedi, Tono, Budi"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Pilihlah urutan barisan bilangan pecahan di bawah ini yang tersusun maju dari yang PALING KECIL!",
    tipe: TipeSoal.teks,
    pilihan: ["4/12, 7/12, 2/12", "2/12, 4/12, 7/12", "7/12, 4/12, 2/12", "2/12, 7/12, 4/12"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat 3 gelas berisi sirup manis di atas! Susunlah sirup gelas dari urutan yang isinya PALING BANYAK!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 2, 'y': 6, 'p2': 5, 'y2': 6, 'p3': 4, 'y3': 6},
    pilihan: ["2/6, 4/6, 5/6", "5/6, 4/6, 2/6", "4/6, 5/6, 2/6", "Sama kosong"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Sebuah kue dipotong menjadi 12 bagian. Susi memakan 2 potong, Andi memakan 5 potong, dan Rudi memakan 3 potong. Urutan nama anak dari yang memakan kue paling SEDIKIT adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["Susi, Rudi, Andi", "Andi, Rudi, Susi", "Susi, Andi, Rudi", "Rudi, Susi, Andi"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Urutan deretan susunan pecahan berikut dari yang TERKECIL ke TERBESAR yang paling benar adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["1/10, 1/5, 1/2", "1/2, 1/5, 1/10", "1/5, 1/10, 1/2", "1/10, 1/2, 1/5"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat gambar 3 batang coklat di atas! Urutkan nilai pecahan arsir coklat dari yang bagian arsirnya PALING LUAS (banyak)!",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 10, 'p2': 8, 'y2': 10, 'p3': 6, 'y3': 10},
    pilihan: ["3/10, 6/10, 8/10", "8/10, 6/10, 3/10", "6/10, 8/10, 3/10", "Sama luas"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Gelas A berisi 2/3 liter air, gelas B berisi 1/3 liter air, dan gelas C berisi 3/3 liter air. Urutan gelas dari yang isinya PALING PENUH airnya adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["Gelas C, Gelas A, Gelas B", "Gelas B, Gelas A, Gelas C", "Gelas C, Gelas B, Gelas A", "Gelas A, Gelas B, Gelas C"],
    jawabanBenar: 0,
  ),

  // =======================================================
  // KATEGORI 4: PENJUMLAHAN PECAHAN (18 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Berapakah hasil nilai akhir dari penjumlahan matematika 1/5 + 2/5?",
    tipe: TipeSoal.teks,
    pilihan: ["3/10", "2/5", "3/5", "5/5"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Berapakah total nilai pecahan jika visual coklat di atas digabungkan bersama 2/8 pecahan bagian coklat lagi?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 8},
    pilihan: ["5/8", "5/16", "1/8", "6/8"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Kakak membawa kue yang dipotong jadi 10 bagian. Ibu mengambil 3/10 bagian, dan adik mengambil 4/10 bagian. Berapa total pecahan kue yang diambil oleh mereka berdua?",
    tipe: TipeSoal.cerita,
    pilihan: ["7/20", "7/10", "1/10", "6/10"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Hitunglah hasil operasi hitung penjumlahan dari pecahan 4/9 + 3/9 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["7/18", "1/9", "8/9", "7/9"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat kedua piring berisi sisa kue di atas! Jika piring kiri dan piring kanan digabungkan menjadi satu, jumlah sisa kue seluruhnya adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 4, 'p2': 2, 'y2': 4},
    pilihan: ["3/4", "3/8", "1/4", "4/4"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Budi membeli kue keju seberat 1/2 kg, lalu membeli kue tambahan lagi seberat 1/2 kg karena kurang. Berapa kg berat total kue seluruhnya yang dibeli oleh Budi?",
    tipe: TipeSoal.cerita,
    pilihan: ["2/4 kg", "1/2 kg", "1 kg", "2 kg"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Berapakah hasil akhir dari hitungan 2/7 + 3/7 + 1/7?",
    tipe: TipeSoal.teks,
    pilihan: ["6/7", "6/21", "5/7", "7/7"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat volume isi air gelas di atas! Jika air dalam gelas ditambahkan air sirup sebanyak 2/6 takaran liter lagi, maka wadah gelas akan terisi pecahan...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 6},
    pilihan: ["5/12", "1/6", "4/6", "5/6"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Siti memiliki coklat sepanjang 2/5 meter. Lani memberikan tambahan coklat sepanjang 1/5 meter kepada Siti. Berapa panjang total coklat milik Siti sekarang?",
    tipe: TipeSoal.cerita,
    pilihan: ["3/10 meter", "1/5 meter", "3/5 meter", "4/5 meter"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Hasil perhitungan penjumlahan dari 5/12 + 4/12 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["9/24", "9/12", "1/12", "12/12"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat gambar kue pizza di atas! Jika kita menaruh 2 potong irisan pizza (2/6) baru ke atas nampan tersebut, berapa nilai pecahan pizza sekarang?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 6},
    pilihan: ["3/6", "3/12", "1/6", "4/6"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Andi memakan 2/8 bagian coklat di pagi hari, dan melanjutkan makan 5/8 bagian coklat di siang hari. Total bagian coklat yang sudah dimakan oleh Andi adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["7/16", "1/8", "7/8", "1"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Berapakah nilai dari hasil tambah 3/8 + 4/8?",
    tipe: TipeSoal.teks,
    pilihan: ["7/16", "7/8", "1/8", "8/8"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat gambar coklat batang di atas! Berapakah bagian nilai hasil jumlah gambar tersebut jika kita tambahkan dengan pecahan 4/10 lagi?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 2, 'y': 10},
    pilihan: ["6/10", "6/20", "2/10", "8/10"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Ibu membuat minuman sirup menggunakan 1/4 liter air manis, lalu menambahkannya lagi sebanyak 2/4 liter air matang biasa karena kurang. Berapa liter volume air sirup totalnya?",
    tipe: TipeSoal.cerita,
    pilihan: ["3/4 liter", "3/8 liter", "1/4 liter", "1 liter"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Hasil nilai operasi hitung penjumlahan dari 7/15 + 6/15 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["13/30", "1/15", "13/15", "15/15"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat gambar sisa kue di nampan di atas! Berapakah hasilnya jika digabungkan dengan sisa kue di nampan lain yang bernilai pecahan 3/5 potong?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 5},
    pilihan: ["4/10", "2/5", "5/5", "4/5"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Nenek mencampurkan pecahan bahan sirup jamu sebanyak 2/7 gelas cairan madu murni dan 4/7 gelas seduhan air hangat. Berapa gelas total takaran ramuan sirup jamu tersebut?",
    tipe: TipeSoal.cerita,
    pilihan: ["6/7 gelas", "6/14 gelas", "2/7 gelas", "1 gelas"],
    jawabanBenar: 0,
  ),

  // =======================================================
  // KATEGORI 5: PENGURANGAN PECAHAN (18 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Berapakah hasil akhir hitungan operasi pengurangan dari pecahan 4/5 - 1/5?",
    tipe: TipeSoal.teks,
    pilihan: ["3/0", "3/5", "5/5", "2/5"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat gambar sisa kue di atas piring! Jika sisa kue tersebut dipotong lalu diambil dimakan lagi sebanyak 1/4 bagian, sisa kuenya adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 4},
    pilihan: ["2/4", "1/4", "3/4", "0/4"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Susi membawa sebotol air sirup berisi penuh 7/8 liter. Dia menuangkan sebanyak 3/8 liter air sirup ke dalam gelas adiknya. Sisa air sirup di dalam wadah botol Susi sekarang adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["10/8 liter", "4/16 liter", "3/8 liter", "4/8 liter"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Hitunglah berapakah hasil akhir nilai pengurangan dari 9/10 - 4/10 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["5/10", "5/0", "13/10", "1/10"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat visual coklat batang di atas! Jika bagian kotak coklat yang berwarna dikurangi atau dimakan sebanyak 2 kotak (2/6), berapa sisa pecahan bagian coklat sekarang?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 5, 'y': 6},
    pilihan: ["3/6", "2/6", "1/6", "4/6"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Paman membawa kue bolu sebanyak 5/6 bagian. Diberikan kepada adik sebanyak 2/6 bagian. Berapa bagian sisa kue bolu paman sekarang?",
    tipe: TipeSoal.cerita,
    pilihan: ["7/6 keranjang", "1/6 keranjang", "3/6 keranjang", "2/6 keranjang"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Berapakah hasil dari nilai hitung pengurangan satu dikurangi sepertiga (1 - 1/3)?",
    tipe: TipeSoal.teks,
    pilihan: ["1/3", "2/3", "3/3", "0"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Lihat tinggi takaran air dalam gelas di atas! Jika air sirup dalam gelas tersebut diminum sebanyak 2/10 bagian takaran liter, sisa air sirup dalam gelas adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 6, 'y': 10},
    pilihan: ["4/10", "8/10", "2/10", "6/10"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Roni memiliki coklat sepanjang 8/9 meter. coklat tersebut kemudian dipotong sepanjang 5/9 meter untuk diberikan kepada temannya. Sisa panjang coklat milik Roni adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["3/9 meter", "13/9 meter", "3/0 meter", "5/9 meter"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Hasil nilai hitung operasi pengurangan pecahan dari 11/12 - 4/12 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["7/0", "15/12", "1/12", "7/12"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat sisa kue pizza di atas! Jika kue pizza tersebut diambil atau dimakan kembali 1 potong irisan (1/6) oleh adik, berapakah sisa bagian pizza sekarang?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 4, 'y': 6},
    pilihan: ["2/6", "1/6", "3/6", "5/6"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Sebuah gelas takaran terisi air sirup sebanyak 4/5 bagian. Setelah diminum oleh adik, air sirup berkurang sebanyak 2/5 bagian. Sisa pecahan air sirup di dalam gelas adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["6/5 bagian", "2/5 bagian", "1/5 bagian", "3/5 bagian"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Berapakah hasil akhir dari pengurangan pecahan utuh sama penyebut 7/7 - 3/7?",
    tipe: TipeSoal.teks,
    pilihan: ["4/0", "10/7", "4/7", "1/7"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat gambar coklat batang di atas! Berapakah sisa nilai pecahannya jika kita makan bagian coklatnya senilai 1/5 bagian lagi?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 4, 'y': 5},
    pilihan: ["2/5", "3/5", "1/5", "4/5"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Siti memiliki kue sepanjang 5/7 meter. Kue tersebut dipotong sepanjang 3/7 meter untuk dimakan bersama teman. Sisa panjang kue milik Siti sekarang adalah...",
    tipe: TipeSoal.cerita,
    pilihan: ["2/7 meter", "8/7 meter", "1/7 meter", "3/7 meter"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Berapakah nilai hasil dari operasi pengurangan pecahan beda penyebut 1/2 - 1/4?",
    tipe: TipeSoal.teks,
    pilihan: ["1/2", "0", "2/4", "1/4"],
    jawabanBenar: 3,
  ),
  Soal(
    pertanyaan: "Lihat takaran isi air manis sirup di dalam gelas di atas! Jika diminum oleh kakak sebanyak setengahnya atau senilai 2/4 takaran liter, sisa air sirup dalam gelas adalah...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 4},
    pilihan: ["1/4", "2/4", "3/4", "0/4"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Ibu memotong kue melon menjadi 8 bagian sama besar. Tono memakan langsung 2 potong, lalu memberikan kue ke ayah sebanyak 3 potong. Sisa pecahan kue milik ibu sekarang tersisa...",
    tipe: TipeSoal.cerita,
    pilihan: ["3/8 bagian", "2/8 bagian", "5/8 bagian", "1/8 bagian"],
    jawabanBenar: 0,
  ),

  // =======================================================
  // KATEGORI 6: PERKALIAN PECAHAN (4 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Berapakah hasil perkalian pecahan dari 2 x 1/4?",
    tipe: TipeSoal.teks,
    pilihan: ["1/4", "2/8", "2/4", "4/2"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat gambar coklat kotak di atas! Jika coklat tersebut dikalikan nilainya sebanyak 2 kali lipat, luas pecahan coklat barunya bernilai...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 6},
    pilihan: ["2/6", "1/6", "2/12", "3/6"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Ali memiliki 3 botol susu air. Setiap botol hanya terisi sebanyak 1/5 bagian liter air. Jika digabungkan dengan cara dikali, berapa liter total volume air milik Ali?",
    tipe: TipeSoal.cerita,
    pilihan: ["3/15 liter", "3/5 liter", "1/5 liter", "2/5 liter"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Hasil perhitungan operasi perkalian pecahan dari 2/3 x 3/4 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["6/12", "5/7", "6/7", "5/12"],
    jawabanBenar: 0,
  ),

  // =======================================================
  // KATEGORI 7: PEMBAGIAN PECAHAN (4 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Berapakah hasil pembagian pecahan dari 1/2 : 2?",
    tipe: TipeSoal.teks,
    pilihan: ["1/4", "2/2", "1/1", "4/1"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Lihat takaran kue pizza di atas! Jika pizza pecahan tersebut dibagi rata sama besar untuk diberikan kepada 2 anak, satu anak mendapatkan...",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 1, 'y': 2}, 
    pilihan: ["1/2 bagian", "1/4 bagian", "2/4 bagian", "1/8 bagian"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Siti memiliki coklat sepanjang 3/4 meter. coklat tersebut dipotong menjadi 3 bagian sama panjang. Berapa panjang pecahan tiap potong coklat tersebut?",
    tipe: TipeSoal.cerita,
    pilihan: ["9/4 meter", "1/4 meter", "3/4 meter", "2/4 meter"],
    jawabanBenar: 1,
  ),
  Soal(
    pertanyaan: "Berapakah hasil dari pengerjaan pembagian pecahan 2/5 : 1/2 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["2/10", "4/5", "5/4", "1/5"],
    jawabanBenar: 1,
  ),

  // =======================================================
  // KATEGORI 8: DESIMAL (4 SOAL)
  // =======================================================
  Soal(
    pertanyaan: "Bentuk pecahan desimal yang senilai dari pecahan biasa 1/2 adalah...",
    tipe: TipeSoal.teks,
    pilihan: ["0,2", "0,05", "0,5", "1,2"],
    jawabanBenar: 2,
  ),
  Soal(
    pertanyaan: "Lihat visual gambar coklat di atas! Berapakah nilai pecahan desimal dari gambar coklat tersebut?",
    tipe: TipeSoal.gambar,
    dataVisual: {'p': 3, 'y': 10},
    pilihan: ["0,3", "3,0", "0,03", "0,13"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Andi membeli air sirup dalam gelas sebanyak 0,4 liter. Soni membeli sebanyak 0,2 liter. Berapa liter total air sirup yang dibeli oleh mereka berdua jika dijumlahkan?",
    tipe: TipeSoal.cerita,
    pilihan: ["0,6 liter", "0,06 liter", "6,0 liter", "0,2 liter"],
    jawabanBenar: 0,
  ),
  Soal(
    pertanyaan: "Berapakah hasil akhir hitungan operasi pengurangan desimal dari bilangan 0,8 - 0,3?",
    tipe: TipeSoal.teks,
    pilihan: ["0,11", "0,05", "5,0", "0,5"],
    jawabanBenar: 3,
  ),
];