class SakaController {
  Map<String, dynamic> konversiKeSaka(DateTime masehi) {
    // 1. Tahun Saka dan Sasih (Aproksimasi)
    int tahunSaka = masehi.year - 78;
    if (masehi.month < 3) {
      tahunSaka -= 1;
    }

    List<String> sasihValues = [
      'Kapitu',
      'Kawolu',
      'Kasanga',
      'Kadasa',
      'Destha',
      'Sadha',
      'Kasa',
      'Karo',
      'Katiga',
      'Kapat',
      'Kalima',
      'Kanem'
    ];
    String sasih = sasihValues[masehi.month - 1];

    // ==========================================
    // LOGIC ASLI DARI pawukon_service.dart
    // ==========================================

    // Normalize to midnight
    final normalizedDate = DateTime(masehi.year, masehi.month, masehi.day);

    // Pivot Constants
    const int dayPawukon = 210;
    final DateTime pivotDate2000 = DateTime(2000, 1, 1);
    const int pivotPawukonDay2000 = 70;
    final DateTime pivotDate1970 = DateTime(1970, 1, 1);
    const int pivotPawukonDay1970 = 33;

    // Choose best pivot
    final isAfter2000 = normalizedDate.compareTo(pivotDate2000) >= 0;
    final pivot = isAfter2000 ? pivotDate2000 : pivotDate1970;
    final pivotDay = isAfter2000 ? pivotPawukonDay2000 : pivotPawukonDay1970;

    // Day difference
    final dayDiff = normalizedDate.difference(pivot).inDays;

    // Position in cycle (1-210)
    int angkaWuku;
    if (dayDiff >= 0) {
      angkaWuku = (pivotDay + dayDiff) % dayPawukon;
    } else {
      angkaWuku = dayPawukon - (-(pivotDay + dayDiff) % dayPawukon);
    }
    if (angkaWuku == 0) angkaWuku = dayPawukon;

    // ------------------------------------------
    // PERHITUNGAN WUKU & WEWARAN
    // ------------------------------------------

    // WUKU (0-29)
    int noWuku = (angkaWuku / 7.0).ceil();
    if (noWuku > 30) noWuku %= 30;
    if (noWuku == 0) noWuku = 30;

    List<String> wukuValues = [
      'Sinta',
      'Landep',
      'Ukir',
      'Kulantir',
      'Tolu',
      'Gumbreg',
      'Wariga',
      'Warigadean',
      'Julungwangi',
      'Sungsang',
      'Dungulan',
      'Kuningan',
      'Langkir',
      'Medangsia',
      'Pujut',
      'Pahang',
      'Krulut',
      'Merakih',
      'Tambir',
      'Medangkungan',
      'Matal',
      'Uye',
      'Menail',
      'Prangbakat',
      'Bala',
      'Ugu',
      'Wayang',
      'Klawu',
      'Dukut',
      'Watugunung'
    ];
    String wuku = wukuValues[noWuku - 1];

    // SAPTAWARA
    List<String> saptaWaraNames = [
      'Redite',
      'Soma',
      'Anggara',
      'Buda',
      'Wraspati',
      'Sukra',
      'Saniscara'
    ];
    List<int> saptaWaraUrip = [5, 4, 3, 7, 8, 6, 9];
    int saptawaraId = normalizedDate.weekday % 7; // Sunday = 0
    String saptawara = saptaWaraNames[saptawaraId];
    int uripSapta = saptaWaraUrip[saptawaraId];

    // PANCAWARA
    List<String> pancaWaraNames = ['Umanis', 'Paing', 'Pon', 'Wage', 'Kliwon'];
    List<int> pancaWaraUrip = [5, 9, 7, 4, 8];
    int noPancawara = (angkaWuku % 5) + 1;
    String pancawara = pancaWaraNames[noPancawara - 1];
    int uripPanca = pancaWaraUrip[noPancawara - 1];

    // TRIWARA
    int noTriwara = angkaWuku % 3;
    if (noTriwara == 0) noTriwara = 3;
    List<String> triWaraNames = ['Pasah', 'Beteng', 'Kajeng'];
    String triwara = triWaraNames[noTriwara - 1];

    // EKAWARA & DWIWARA
    int uripSum = uripPanca + uripSapta;
    String ekawara = uripSum % 2 != 0 ? 'Luang' : '-';
    String dwiwara = uripSum % 2 == 0 ? 'Menga' : 'Pepet';

    // CATURWARA
    int noCaturwara;
    if (angkaWuku == 71 || angkaWuku == 72 || angkaWuku == 73) {
      noCaturwara = 3;
    } else if (angkaWuku <= 70) {
      noCaturwara = angkaWuku % 4;
    } else {
      noCaturwara = (angkaWuku + 2) % 4;
    }
    if (noCaturwara == 0) noCaturwara = 4;
    List<String> caturWaraNames = ['Sri', 'Laba', 'Jaya', 'Menala'];
    String caturwara = caturWaraNames[noCaturwara - 1];

    // SADWARA
    int noSadwara = angkaWuku % 6;
    if (noSadwara == 0) noSadwara = 6;
    List<String> sadWaraNames = [
      'Tungleh',
      'Aryang',
      'Urukung',
      'Paniron',
      'Was',
      'Maulu'
    ];
    String sadwara = sadWaraNames[noSadwara - 1];

    // ASTAWARA
    int noAstawara;
    if (angkaWuku == 71 || angkaWuku == 72 || angkaWuku == 73) {
      noAstawara = 7;
    } else if (angkaWuku <= 70) {
      noAstawara = angkaWuku % 8;
    } else {
      noAstawara = (angkaWuku + 6) % 8;
    }
    if (noAstawara == 0) noAstawara = 8;
    List<String> astaWaraNames = [
      'Sri',
      'Indra',
      'Guru',
      'Yama',
      'Ludra',
      'Brahma',
      'Kala',
      'Uma'
    ];
    String astawara = astaWaraNames[noAstawara - 1];

    // SANGAWARA
    int noSangawara;
    if (angkaWuku <= 4) {
      noSangawara = 1;
    } else {
      noSangawara = (angkaWuku + 6) % 9;
    }
    if (noSangawara == 0) noSangawara = 9;
    List<String> sangaWaraNames = [
      'Dangu',
      'Jangur',
      'Gigis',
      'Nohan',
      'Ogan',
      'Erangan',
      'Urungan',
      'Tulus',
      'Dadi'
    ];
    String sangawara = sangaWaraNames[noSangawara - 1];

    // DASAWARA
    final noDasawara = (uripSum % 10) + 1;
    List<String> dasaWaraNames = [
      'Pandita',
      'Pati',
      'Suka',
      'Duka',
      'Sri',
      'Manuh',
      'Manusa',
      'Raja',
      'Dewa',
      'Raksasa'
    ];
    String dasawara = dasaWaraNames[noDasawara - 1];

    return {
      "tanggal_masehi":
          "${normalizedDate.day.toString().padLeft(2, '0')}-${normalizedDate.month.toString().padLeft(2, '0')}-${normalizedDate.year}",
      "ekawara": ekawara,
      "dwiwara": dwiwara,
      "triwara": triwara,
      "caturwara": caturwara,
      "pancawara": pancawara,
      "sadwara": sadwara,
      "saptawara": saptawara,
      "astawara": astawara,
      "sangawara": sangawara,
      "dasawara": dasawara,
      "wuku": wuku,
      "sasih": sasih,
      "tahun_saka": tahunSaka,
    };
  }
}
