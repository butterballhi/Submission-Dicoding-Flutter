import 'package:flutter/material.dart';

class HasilEvaluasi extends StatelessWidget {
  final Map<String, String> hasilKategori;

  const HasilEvaluasi({Key? key, required this.hasilKategori}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 54, 208),
        title: const Text('Hasil Evaluasi Fisik', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nama: ${hasilKategori['nama']}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildResultCard('BMI', hasilKategori['bmi'] ?? 'N/A'),
              const SizedBox(height: 10),
              _buildResultCard('Push Up', hasilKategori['pushUp'] ?? 'N/A'),
              _buildResultCard('Sit Up', hasilKategori['sitUp'] ?? 'N/A'),
              _buildResultCard('Back Up', hasilKategori['backUp'] ?? 'N/A'),
              _buildResultCard('Leg Up', hasilKategori['legUp'] ?? 'N/A'),
              _buildResultCard('Jump Rope', hasilKategori['jumpRope'] ?? 'N/A'),
              _buildResultCard('Sprint', hasilKategori['sprint'] ?? 'N/A'),
              _buildResultCard('Sit and Reach', hasilKategori['sitAndReach'] ?? 'N/A'),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 7, 54, 208),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Kembali ke Form'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(String label, String kategori) {
    Color cardColor;
    switch (kategori) {
      case 'Sangat Baik':
        cardColor = Colors.green.shade100;
        break;
      case 'Baik':
        cardColor = Colors.blue.shade100;
        break;
      case 'Cukup':
        cardColor = Colors.yellow.shade100;
        break;
      case 'Kurang':
        cardColor = Colors.red.shade100;
        break;
      case 'Normal':
        cardColor = Colors.green.shade100;
        break;
      case 'Kurus':
        cardColor = Colors.blue.shade100;
        break;
      case 'Gemuk':
        cardColor = Colors.yellow.shade100;
        break;
      case 'Obesitas':
        cardColor = Colors.red.shade100;
        break;
      default:
        cardColor = Colors.grey.shade100;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Text(
            kategori,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}