import 'package:get/get.dart';

import '../modules/detail_item/detail_item_view.dart';
import '../modules/home/home_view.dart';
import '../modules/list_item/list_item_binding.dart';
import '../modules/list_item/list_item_view.dart';
import '../modules/settings/settings_binding.dart';
import '../modules/settings/settings_view.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final pages = <GetPage>[
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      transition: Transition.fadeIn, // transisi #1
      transitionDuration: const Duration(milliseconds: 400),
    ),
    GetPage(
      name: Routes.listItem,
      page: () => const ListItemView(),
      binding: ListItemBinding(), // controller dipasang otomatis via Binding
      transition: Transition.rightToLeft, // transisi #2
    ),
    GetPage(
      name: Routes.detailItem,
      page: () => const DetailItemView(),
      transition: Transition.zoom, // transisi #3
    ),
    GetPage(
      name: Routes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
      transition: Transition.downToUp, // transisi #4
    ),
  ];
}