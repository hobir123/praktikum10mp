import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailItemView extends StatelessWidget {
  const DetailItemView({super.key});

  @override
  Widget build(BuildContext context) {
    // Menerima data yang dikirim dari List Item lewat arguments.
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    final nama = args['nama'] ?? 'Tidak ada data';
    final deskripsi = args['deskripsi'] ?? '-';

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Item'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 48,
                child: Text(
                  nama.toString().isNotEmpty ? nama.toString()[0] : '?',
                  style: const TextStyle(fontSize: 40),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Nama', style: Theme.of(context).textTheme.labelLarge),
            Text(nama.toString(), style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            Text('Deskripsi', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(deskripsi.toString(), style: Theme.of(context).textTheme.bodyLarge),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Get.back(),
                child: const Text('Kembali'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}