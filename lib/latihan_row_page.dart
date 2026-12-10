import 'package:flutter/material.dart';

class LatihanRowPage extends StatelessWidget {
  const LatihanRowPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Row Page'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.red,
              child: const Center(child: Text('Baris 1')),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.green,
              child: const Center(child: Text('Baris 2')),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.yellow,
              child: const Center(child: Text('Baris 3')),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.blue,
              child: const Center(child: Text('Baris 4')),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.purple,
              child: const Center(child: Text('Baris 5')),
            ),
          ),
        ],
      ),
    );
  }
}