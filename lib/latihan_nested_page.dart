import 'package:flutter/material.dart';
import 'latihan_column_page.dart';
import 'latihan_row_page.dart';

class LatihanNestedPage extends StatelessWidget {
  const LatihanNestedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Nested'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      // Level 1: Container luar
      body: Container(
        color: Colors.grey[200],
        padding: const EdgeInsets.all(16),
        // Level 2: Column
        child: Column(
          children: [
            // Header: Container berisi Row
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              // Level 3: Row
              child: Row(
                children: [
                  const Icon(Icons.person, size: 40, color: Colors.white),
                  const SizedBox(width: 12),
                  // Level 4: Column di dalam Row
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nama Saya',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Mahasiswa Flutter',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tengah: Row berisi 2 Container, masing-masing punya Column
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, size: 40, color: Colors.white),
                          SizedBox(height: 8),
                          Text('Favorit',
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.settings, size: 40, color: Colors.white),
                          SizedBox(height: 8),
                          Text('Pengaturan',
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Bawah: Container berisi Row dengan 3 Container kecil
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.yellow,
                    child: const Icon(Icons.home),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.purple,
                    child: const Icon(Icons.search, color: Colors.white),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.orange,
                    child: const Icon(Icons.mail),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Tombol routing ke halaman sebelumnya
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LatihanColumnPage(),
                        ),
                      );
                    },
                    child: const Text('Ke Column Page'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LatihanRowPage(),
                        ),
                      );
                    },
                    child: const Text('Ke Row Page'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}