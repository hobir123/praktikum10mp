import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'list_item_controller.dart';

class ListItemView extends GetView<ListItemController> {
  const ListItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Item'), centerTitle: true),
      body: Obx(
            () => ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final item = controller.items[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text(item.nama[0])),
                title: Text(item.nama),
                subtitle: Text(
                  item.deskripsi,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => controller.openDetail(item),
              ),
            );
          },
        ),
      ),
    );
  }
}