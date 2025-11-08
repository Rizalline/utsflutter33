import 'package:flutter/material.dart';

class DataPage extends StatelessWidget {
  const DataPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            Card(child: ListTile(title: const Text('Nama: Rizal Efendi'))),
            Card(child: ListTile(title: const Text('NIM: 12345678'))),
            Card(child: ListTile(title: const Text('Jurusan: Informatika'))),
            // Tambah data lainnya sesuai HTML-mu
          ],
        ),
      ),
    );
  }
}
