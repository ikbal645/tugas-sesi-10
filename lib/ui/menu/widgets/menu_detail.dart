import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import 'menu_image.dart';

class MenuDetail extends StatelessWidget {
  final MenuItem? item;
  final void Function(MenuItem item) onAddOrder;

  const MenuDetail({
    super.key,
    required this.item,
    required this.onAddOrder,
  });

  @override
  Widget build(BuildContext context) {
    if (item == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Pilih menu untuk melihat detail.'),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWidePanel = constraints.maxWidth >= 380;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: MenuImage(
                  item: item!,
                  width: double.infinity,
                  height: isWidePanel ? 220 : 170,
                  iconSize: 56,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Chip(label: Text(item!.kategori)),
                  Text(
                    item!.hargaFormatted,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item!.nama,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 10),
              Text(
                item!.deskripsi,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: isWidePanel ? 240 : double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onAddOrder(item!),
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Tambah ke Pesanan'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
