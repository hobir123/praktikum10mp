import 'package:get/get.dart';

import 'item_model.dart';
import '../../routes/app_routes.dart';

class ListItemController extends GetxController {
  final items = <ItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    items.assignAll(const [
      ItemModel(
        nama: 'Flutter',
        deskripsi: 'Framework UI dari Google untuk membuat aplikasi mobile, web, dan desktop dari satu basis kode.',
      ),
      ItemModel(
        nama: 'GetX',
        deskripsi: 'Package state management, dependency injection, dan route management yang ringan untuk Flutter.',
      ),
      ItemModel(
        nama: 'GetStorage',
        deskripsi: 'Penyimpanan key-value lokal yang cepat dan sederhana, cocok untuk preferensi pengguna.',
      ),
      ItemModel(
        nama: 'Dart',
        deskripsi: 'Bahasa pemrograman berorientasi objek yang digunakan oleh Flutter.',
      ),
      ItemModel(
        nama: 'Binding',
        deskripsi: 'Mekanisme GetX untuk mendaftarkan dependency (controller) secara otomatis saat route dibuka.',
      ),
    ]);
  }

  /// Pindah ke Detail Item sambil mengirim nama & deskripsi lewat arguments.
  void openDetail(ItemModel item) {
    Get.toNamed(Routes.detailItem, arguments: item.toMap());
  }
}