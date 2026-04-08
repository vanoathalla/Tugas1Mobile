class UmurController {
  Map<String, dynamic> hitungDetail(DateTime lahir) {
    DateTime sekarang = DateTime.now();

    int tahun = sekarang.year - lahir.year;
    int bulan = sekarang.month - lahir.month;
    int hari = sekarang.day - lahir.day;
    int jam = sekarang.hour - lahir.hour;
    int menit = sekarang.minute - lahir.minute;

    // Logika peminjaman berjenjang
    if (menit < 0) {
      jam--;
      menit += 60;
    }
    if (jam < 0) {
      hari--;
      jam += 24;
    }
    if (hari < 0) {
      bulan--;
      hari += DateTime(sekarang.year, sekarang.month, 0).day;
    }
    if (bulan < 0) {
      tahun--;
      bulan += 12;
    }

    // --- LOGIKA WETON (HARI & PASARAN JAWA) ---
    List<String> hariList = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    String namaHari = hariList[lahir.weekday - 1];

    // Patokan: 1 Januari 1970 adalah Kamis Wage (Index 0 = Wage)
    DateTime epoch = DateTime(1970, 1, 1);
    int selisihHari =
        DateTime(lahir.year, lahir.month, lahir.day).difference(epoch).inDays;

    List<String> pasaranList = ['Wage', 'Kliwon', 'Legi', 'Pahing', 'Pon'];
    int indexPasaran = ((selisihHari % 5) + 5) % 5;
    String namaPasaran = pasaranList[indexPasaran];

    return {
      "tahun": tahun,
      "bulan": bulan,
      "hari": hari,
      "jam": jam,
      "menit": menit,
      "weton": "$namaHari $namaPasaran", // Tambahan Weton
    };
  }
}
