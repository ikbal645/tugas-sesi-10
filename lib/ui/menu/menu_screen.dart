import 'package:flutter/material.dart';
import '../../domain/models/menu_item.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  final MenuViewModel viewModel;

  const MenuScreen({super.key, required this.viewModel});

  void _showDetailSheet(BuildContext context, MenuItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.75,
        child: MenuDetail(
          item: item,
          onAddOrder: (menu) {
            viewModel.addToOrder(menu);
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${menu.nama} ditambahkan ke pesanan')),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizeClass = getWindowSizeClass(context);
    final isCompact = sizeClass == WindowSizeClass.compact;

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final items = viewModel.filteredItems;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: viewModel.categories.map((cat) {
                  final selected = viewModel.selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    onSelected: (_) => viewModel.selectCategory(cat),
                  );
                }).toList(),
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: isCompact
                  ? MenuList(
                      items: items,
                      onTapItem: (item) => _showDetailSheet(context, item),
                      onAddOrder: (item) {
                        viewModel.addToOrder(item);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.nama} ditambahkan ke pesanan'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    )
                  : Row(
                      children: [
                        Expanded(
                          flex: sizeClass == WindowSizeClass.expanded ? 3 : 2,
                          child: MenuGrid(
                            items: items,
                            selectedItem: viewModel.selectedItem,
                            onSelectItem: viewModel.selectItem,
                            onAddOrder: (item) {
                              viewModel.addToOrder(item);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${item.nama} ditambahkan'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                        const VerticalDivider(width: 1),
                        Expanded(
                          flex: 2,
                          child: MenuDetail(
                            item: viewModel.selectedItem,
                            onAddOrder: (item) {
                              viewModel.addToOrder(item);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${item.nama} ditambahkan'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}
