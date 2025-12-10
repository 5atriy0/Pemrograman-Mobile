import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    // --- Langkah 4: Implementasi title row ---
    Widget titleSection = Container(
      // Soal 3: Padding di sepanjang setiap tepi sebesar 32 piksel
      padding: const EdgeInsets.all(32), 
      child: Row(
        children: [
          Expanded(
            // Soal 1: Kolom di dalam Expanded
            child: Column(
              // Soal 1: Posisi kolom berada di awal baris (rata kiri)
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Soal 2: Container untuk padding bawah 8
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Wisata di Kota Batu',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Soal 2: Teks dengan warna abu-abu
                Text(
                  'Batu, Malang, Indonesia',
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          // Soal 3: Ikon bintang warna merah dan teks 41
          Icon(
            Icons.star,
            color: Colors.red[500],
          ),
          const Text('41'),
        ],
      ),
    );

    Color color = Theme.of(context).primaryColor;

    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );

    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Batu Night Spectacular (BNS) adalah taman rekreasi malam yang terletak di Kota Batu, Malang. '
        'Tempat wisata ini menawarkan berbagai wahana permainan, pertunjukan air mancur menari, '
        'lampion warna-warni, dan pemandangan kota Batu yang indah di malam hari. '
        'BNS menjadi destinasi favorit wisatawan untuk menghabiskan waktu bersama keluarga dengan '
        'suasana yang sejuk dan pemandangan lampu kota yang memukau. ',
        softWrap: true,
      ),
    );

    return MaterialApp(
      title: 'Flutter layout: Satriyo Bagus Susianto dan 2341720249',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Satriyo Bagus Susianto - 2341720249'),
        ),
        // Soal 3: Mengganti body dengan variabel titleSection
        body: ListView(
          children: [
            Image.asset(
              'images/bns.png',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSection,
            buttonSection,
            textSection,
          ],
        ),
      ),
    );
  }

  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}