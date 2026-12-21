import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import 'menu_image.dart';

class MenuList extends StatelessWidget {
  final List<MenuItem> items;
  final void Function(MenuItem item) onTapItem;
  final void Function(MenuItem item) onAddOrder;

  const MenuList({
    super.key,
    required this.items,
    required this.onTapItem,
    required this.onAddOrder,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 80),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onTapItem(item),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: MenuImage(item: item, width: 88, height: 88),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.hargaFormatted,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            Chip(
                              label: Text(item.kategori),
                              visualDensity: VisualDensity.compact,
                            ),
                            FilledButton.tonalIcon(
                              onPressed: () => onAddOrder(item),
                              icon: const Icon(Icons.add_shopping_cart, size: 16),
                              label: const Text('Pesan'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
