import 'package:flutter/material.dart';

class LatihanStatefulPage extends StatefulWidget {
  const LatihanStatefulPage({super.key});

  @override
  State<LatihanStatefulPage> createState() => _LatihanStatefulPageState();
}

class _LatihanStatefulPageState extends State<LatihanStatefulPage> {
  // State (data yang bisa berubah)
  int _counter = 0;
  bool _isFavorit = false;
  bool _isDark = false;
  final TextEditingController _namaController = TextEditingController();
  String _nama = '';

  // Controller harus dibuang saat halaman ditutup
  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  void _tambah() {
    setState(() {
      _counter++;
    });
  }

  void _kurang() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Stateful'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: _isDark ? Colors.grey[900] : Colors.grey[200],
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. COUNTER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Counter',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      '$_counter',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: _kurang,
                          child: const Icon(Icons.remove),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _reset,
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _tambah,
                          child: const Icon(Icons.add),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 2. FAVORIT (toggle icon)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _isFavorit = !_isFavorit;
                        });
                      },
                      icon: Icon(
                        _isFavorit ? Icons.favorite : Icons.favorite_border,
                        color: Colors.red,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isFavorit ? 'Sudah difavoritkan' : 'Belum difavoritkan',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 3. SWITCH (mode gelap)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Latar belakang gelap'),
                    Switch(
                      value: _isDark,
                      onChanged: (value) {
                        setState(() {
                          _isDark = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // 4. TEXTFIELD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _nama = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _nama.isEmpty ? 'Halo, siapa namamu?' : 'Halo, $_nama!',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}