import 'package:flutter/material.dart';
import 'dart:async';
import '../controllers/umur_controller.dart';

class UmurPage extends StatefulWidget {
  const UmurPage({super.key});

  @override
  State<UmurPage> createState() => _UmurPageState();
}

class _UmurPageState extends State<UmurPage> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  // Ubah Map<String, int> jadi dynamic agar bisa nampung text Weton
  Map<String, dynamic>? _hasil;
  final UmurController _controller = UmurController();
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  DateTime? _getCombinedDateTime() {
    if (_selectedDate == null || _selectedTime == null) return null;
    return DateTime(
      _selectedDate!.year,
      _selectedDate!.month,
      _selectedDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );
  }

  void _startRealtimeUpdate() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      DateTime? combinedDateTime = _getCombinedDateTime();
      // Pastikan umurnya gak berubah jadi minus di tengah jalan kalau tiba-tiba kelewatan
      if (combinedDateTime != null &&
          mounted &&
          combinedDateTime.isBefore(DateTime.now())) {
        setState(() {
          _hasil = _controller.hitungDetail(combinedDateTime);
        });
      }
    });
  }

  void _pilihTanggalDanJam() async {
    // 1. Munculkan Pemilih Tanggal
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(
          2100), // Kita allow future date di kalender, tapi diblokir di logic bawah
    );

    if (pickedDate != null) {
      // 2. Langsung otomatis munculkan Pemilih Jam
      TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: _selectedTime ?? TimeOfDay.now(),
      );

      if (pickedTime != null) {
        DateTime combined = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        // 3. ERROR HANDLING: Cegah input masa depan
        if (combined.isAfter(DateTime.now())) {
          _timer?.cancel();
          setState(() {
            _hasil = null; // Reset hasil kalau error
          });

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Peringatan: Waktu kelahiran tidak boleh melebihi waktu saat ini!',
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.redAccent,
                duration: Duration(seconds: 3),
              ),
            );
          }
          return; // Hentikan proses
        }

        // 4. Jika Valid, langsung eksekusi hasil
        setState(() {
          _selectedDate = pickedDate;
          _selectedTime = pickedTime;
          _hasil = _controller.hitungDetail(combined);
        });

        _startRealtimeUpdate();
      }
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
          'Hitung Umur Detail',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(
                Icons.hourglass_empty_outlined,
                size: 64,
                color: Colors.black87,
              ),
              const SizedBox(height: 24),

              // Tombol Tunggal untuk Tanggal & Jam
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _pilihTanggalDanJam,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    _selectedDate == null || _selectedTime == null
                        ? "PILIH TANGGAL & JAM LAHIR"
                        : "${_selectedDate!.day}-${_selectedDate!.month}-${_selectedDate!.year}  |  ${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}",
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 32),
              if (_hasil != null) _buildResultCard(),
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
        children: [
          Text(
            'DETAIL UMUR ANDA',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade500,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _detailRow("Tahun", _hasil!['tahun'].toString()),
          _detailRow("Bulan", _hasil!['bulan'].toString()),
          _detailRow("Hari", _hasil!['hari'].toString()),
          _detailRow("Jam", _hasil!['jam'].toString()),
          _detailRow("Menit", _hasil!['menit'].toString()),
          const Divider(height: 32, thickness: 1),
          // Nampilin Weton di Paling Bawah
          _detailRow("Weton", _hasil!['weton'].toString(), isHighlight: true),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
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
              fontSize: isHighlight ? 18 : 20,
              fontWeight: FontWeight.bold,
              color: isHighlight ? Colors.black : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
