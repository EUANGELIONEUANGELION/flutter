import 'package:flutter/material.dart';

class ScrollPage extends StatelessWidget {
  const ScrollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Scroll'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 30,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text('Item ke-${index + 1}'),
              subtitle:
                  const Text('Ini adalah contoh isi item yang bisa di-scroll'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Item ${index + 1} dihapus'),
    duration: const Duration(seconds: 2),   // lama tampil
    behavior: SnackBarBehavior.floating,    // melayang, tidak menempel di bawah
    backgroundColor: Colors.green,
    action: SnackBarAction(
      label: 'BATAL',
      onPressed: () {
        // aksi saat tombol ditekan
      },
    ),
  ),
);
              },
            ),
          );
        },
      ),
    );
  }
}
