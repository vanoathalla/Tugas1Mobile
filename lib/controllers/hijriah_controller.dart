import 'package:hijri/hijri_calendar.dart';

class HijriahController {
  String konversiKeHijriah(DateTime tanggal) {
    try {
      var hDate = HijriCalendar.fromDate(tanggal);
      return "${hDate.hDay} ${hDate.longMonthName} ${hDate.hYear} H";
    } catch (e) {
      return "Format Error";
    }
  }
}

// String konversiKeHijriah(DateTime tanggal) {
//   try {
//     // untuk timezone Indonesia (-1 hari)
//     var tanggalAdjusted = tanggal.subtract(const Duration(days: 1));
//     var hDate = HijriCalendar.fromDate(tanggalAdjusted);
//     return "${hDate.hDay} ${hDate.longMonthName} ${hDate.hYear} H";
//   } catch (e) {
//     return "Format Error";
//   }
// }