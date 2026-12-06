import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Obx(
                  () => SwitchListTile(
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Mode Gelap'),
                subtitle: Text(controller.isDarkMode.value ? 'Aktif' : 'Nonaktif'),
                value: controller.isDarkMode.value,
                onChanged: controller.toggleDarkMode,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Preferensi disimpan dengan GetStorage, sehingga tetap berlaku '
                  'setelah aplikasi ditutup dan dibuka kembali.',
            ),
          ),
        ],
      ),
    );
  }
}