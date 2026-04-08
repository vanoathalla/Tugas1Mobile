import 'package:flutter/material.dart';
import '../controllers/saka_controller.dart';

class SakaPage extends StatefulWidget {
  const SakaPage({super.key});

  @override
  State<SakaPage> createState() => _SakaPageState();
}

class _SakaPageState extends State<SakaPage> {
  DateTime? _selectedDate;
  Map<String, dynamic>? _hasilKonversi;
  final SakaController _controller = SakaController();

  void _pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1000), // Batas tahun bawah
      lastDate: DateTime(3000), // Batas tahun atas
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _hasilKonversi = _controller.konversiKeSaka(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Konversi Kalender Saka',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                size: 64,
                color: Colors.black87,
              ),
              const SizedBox(height: 24),
              const Text(
                "Pilih tanggal pada Kalender Masehi untuk mengetahui Tahun Saka yang setara.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 24),

              // Tombol Pilih Tanggal
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _pilihTanggal,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    _selectedDate == null
                        ? "PILIH TANGGAL MASEHI"
                        : "${_selectedDate!.day}-${_selectedDate!.month}-${_selectedDate!.year}",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Card Hasil Konversi
              if (_hasilKonversi != null) _buildResultCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'HASIL KONVERSI SAKA BALI',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade500,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _detailRow("Masehi", _hasilKonversi!['tanggal_masehi'], isHighlight: true),
          const Divider(height: 24, thickness: 1),
          
          // List Wewaran 1-10
          _detailRow("Ekawara", _hasilKonversi!['ekawara']),
          const SizedBox(height: 8),
          _detailRow("Dwiwara", _hasilKonversi!['dwiwara']),
          const SizedBox(height: 8),
          _detailRow("Triwara", _hasilKonversi!['triwara']),
          const SizedBox(height: 8),
          _detailRow("Caturwara", _hasilKonversi!['caturwara']),
          const SizedBox(height: 8),
          _detailRow("Pancawara", _hasilKonversi!['pancawara']),
          const SizedBox(height: 8),
          _detailRow("Sadwara", _hasilKonversi!['sadwara']),
          const SizedBox(height: 8),
          _detailRow("Saptawara", _hasilKonversi!['saptawara']),
          const SizedBox(height: 8),
          _detailRow("Astawara", _hasilKonversi!['astawara']),
          const SizedBox(height: 8),
          _detailRow("Sangawara", _hasilKonversi!['sangawara']),
          const SizedBox(height: 8),
          _detailRow("Dasawara", _hasilKonversi!['dasawara']),
          
          const Divider(height: 24, thickness: 1),
          
          // Wuku, Sasih, & Tahun
          _detailRow("Wuku", _hasilKonversi!['wuku']),
          const SizedBox(height: 8),
          _detailRow("Sasih", _hasilKonversi!['sasih']),
          const SizedBox(height: 16),
          _detailRow("Tahun Saka", _hasilKonversi!['tahun_saka'].toString(), isHighlight: true),
        ],
      ),
    );
  }
  
  Widget _detailRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: isHighlight ? Colors.black87 : Colors.black54,
            fontWeight: isHighlight ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isHighlight ? 24 : 18,
            fontWeight: FontWeight.bold,
            color: isHighlight ? Colors.black : Colors.black87,
          ),
        ),
      ],
    );
  }
}
