import 'package:flutter/material.dart';
import 'package:taekwondo_submission/hasil_evaluasi.dart';

class EvaluasiFisik extends StatefulWidget {
  const EvaluasiFisik({Key? key}) : super(key: key);

  @override
  State<EvaluasiFisik> createState() => _EvaluasiFisikState();
}

class _EvaluasiFisikState extends State<EvaluasiFisik> {
  String nama = '';
  int geup = 0;
  int beratBadan = 0;
  int tinggiBadan = 0;
  double sprint = 100.0;
  int pushUp = 0;
  int sitUp = 0;
  int backUp = 0;
  int legUp = 0;
  int jumpRope = 0;
  double sitAndReach = 0.0;

  // FUNGSI LOGIKA PERHITUNGAN
  String _getKategori(num skor, String jenis) {
    switch (jenis) {
      case 'pushUp':
        if (skor >= 40) return 'Sangat Baik';
        if (skor >= 30) return 'Baik';
        if (skor >= 20) return 'Cukup';
        return 'Kurang';
      case 'sitUp':
        if (skor >= 45) return 'Sangat Baik';
        if (skor >= 38) return 'Baik';
        if (skor >= 32) return 'Cukup';
        return 'Kurang';
      case 'backUp':
        if (skor >= 50) return 'Sangat Baik';
        if (skor >= 40) return 'Baik';
        if (skor >= 30) return 'Cukup';
        return 'Kurang';
      case 'legUp':
        if (skor >= 35) return 'Sangat Baik';
        if (skor >= 28) return 'Baik';
        if (skor >= 20) return 'Cukup';
        return 'Kurang';
      case 'jumpRope':
        if (skor >= 140) return 'Sangat Baik';
        if (skor >= 120) return 'Baik';
        if (skor >= 100) return 'Cukup';
        return 'Kurang';
      case 'sprint': // Semakin kecil semakin baik
        if (skor < 3.10) return 'Sangat Baik';
        if (skor <= 3.40) return 'Baik';
        if (skor <= 3.70) return 'Cukup';
        return 'Kurang';
      case 'sitAndReach':
        if (skor > 30) return 'Sangat Baik';
        if (skor >= 20) return 'Baik';
        if (skor >= 10) return 'Cukup';
        return 'Kurang';
      default:
        return 'N/A';
    }
  }

  // FUNGSI PERHITUNGAN BMI
  Map<String, dynamic> _hitungBMI(int beratKg, int tinggiCm) {
    if (beratKg <= 0 || tinggiCm <= 0) {
      return {'bmi': 0.0, 'kategori': 'N/A'};
    }
    
    double tinggiM = tinggiCm / 100;
    double bmi = beratKg / (tinggiM * tinggiM);
    
    String kategori;
    if (bmi < 18.5) {
      kategori = 'Kurus';
    } else if (bmi >= 18.5 && bmi < 25) {
      kategori = 'Normal';
    } else if (bmi >= 25 && bmi < 30) {
      kategori = 'Gemuk';
    } else {
      kategori = 'Obesitas';
    }
    
    return {'bmi': double.parse(bmi.toStringAsFixed(2)), 'kategori': kategori};
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 54, 208),
        title: const Text('Evaluasi Fisik', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Contoh: Ahmad Wijaya',
                  labelText: 'Nama',
                ),
                onChanged: (value) => setState(() => nama = value),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Geup'),
                onChanged: (value) => setState(() => geup = int.tryParse(value) ?? 0),
              ),
              const SizedBox(height: 10),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Berat Badan (kg)'),
                onChanged: (value) => setState(() => beratBadan = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Tinggi Badan (cm)'),
                onChanged: (value) => setState(() => tinggiBadan = int.tryParse(value) ?? 0),
              ),
              const SizedBox(height: 10),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Waktu Sprint (detik)'),
                onChanged: (value) => setState(() => sprint = double.tryParse(value) ?? 100.0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Push Up (1 menit)'),
                onChanged: (value) => setState(() => pushUp = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Sit Up (1 menit)'),
                onChanged: (value) => setState(() => sitUp = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Back Up (1 menit)'),
                onChanged: (value) => setState(() => backUp = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Leg Up (1 menit)'),
                onChanged: (value) => setState(() => legUp = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jump Rope (1 menit)'),
                onChanged: (value) => setState(() => jumpRope = int.tryParse(value) ?? 0),
              ),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Sit and Reach (cm)'),
                onChanged: (value) => setState(() => sitAndReach = double.tryParse(value) ?? 0.0),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 7, 54, 208),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  ),
                  onPressed: () {
                    // Menghitung BMI
                    Map<String, dynamic> bmiResult = _hitungBMI(beratBadan, tinggiBadan);

                    // Menghitung hasil sebelum pindah halaman
                    Map<String, String> hasilKategori = {
                      'nama': nama,
                    'bmi': '${bmiResult['bmi']} - ${bmiResult['kategori']}',
                    'pushUp': _getKategori(pushUp, 'pushUp'),
                    'sitUp': _getKategori(sitUp, 'sitUp'),
                    'backUp': _getKategori(backUp, 'backUp'),
                    'legUp': _getKategori(legUp, 'legUp'),
                    'jumpRope': _getKategori(jumpRope, 'jumpRope'),
                    'sprint': _getKategori(sprint, 'sprint'),
                    'sitAndReach': _getKategori(sitAndReach, 'sitAndReach'),
                  };

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HasilEvaluasi(
                        hasilKategori: hasilKategori,
                      ),
                    ),
                  );
                },
                child: const Text('Submit'),
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}