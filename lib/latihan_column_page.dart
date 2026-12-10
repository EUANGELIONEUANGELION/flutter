import 'package:flutter/material.dart';

class LatihanColumnPage extends StatelessWidget {
  const LatihanColumnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan 5 Kolom'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.red,
              child: const Center(child: Text('1')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.green,
              child: const Center(child: Text('2')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.yellow,
              child: const Center(child: Text('3')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.blue,
              child: const Center(child: Text('4')),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.purple,
              child: const Center(child: Text('5')),
            ),
          ),
        ],
      ),
    );
  }
}