import 'package:decimal/decimal.dart';

class KalkulatorController {
  String hitung(String angka1Text, String angka2Text, String operasi) {
    try {
      // Menggunakan Decimal.tryParse agar presisi angka panjang tidak hilang
      Decimal angka1 = Decimal.tryParse(angka1Text) ?? Decimal.zero;
      Decimal angka2 = Decimal.tryParse(angka2Text) ?? Decimal.zero;
      Decimal hasilHitung = Decimal.zero;

      if (operasi == '+') {
        hasilHitung = angka1 + angka2;
      } else if (operasi == '-') {
        hasilHitung = angka1 - angka2;
      } else if (operasi == '*' || operasi == '×') {
        hasilHitung = angka1 * angka2;
      } else if (operasi == '/' || operasi == '÷') {
        if (angka2 != Decimal.zero) {
          // khusus pembagian, diatur batas desimalnya untuk mencegah error tak terhingga
          hasilHitung = (angka1 / angka2).toDecimal(scaleOnInfinitePrecision: 10);
        } else {
          return "Error: Pembagi 0";
        }
      }

      return hasilHitung.toString();
    } catch (e) {
      return "Error";
    }
  }
}