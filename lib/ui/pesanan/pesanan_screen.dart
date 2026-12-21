import 'package:flutter/material.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  final MenuViewModel viewModel;

  const PesananScreen({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final orders = viewModel.orderedItems.entries.toList();

        if (orders.isEmpty) {
          return const Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 12),
                  Text(
                    'Belum ada pesanan',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Silakan pilih menu terlebih dahulu di halaman Menu.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final isLandscapeWide = constraints.maxWidth >= 600;

            final orderListWidget = ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final item = orders[index].key;
                final qty = orders[index].value;

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              item.nama,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text('${item.hargaFormatted} x $qty'),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => viewModel.removeFromOrder(item),
                              icon: const Icon(Icons.remove_circle_outline),
                              tooltip: 'Kurangi',
                            ),
                            Text(
                              '$qty',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            IconButton(
                              onPressed: () => viewModel.addToOrder(item),
                              icon: const Icon(Icons.add_circle_outline),
                              tooltip: 'Tambah',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );

            final summaryCard = Card(
              margin: const EdgeInsets.all(12),
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Text(
                          'Total (${viewModel.totalItems} item)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          viewModel.totalHargaFormatted,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () {
                        viewModel.clearOrder();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Pesanan berhasil dikonfirmasi!'),
                          ),
                        );
                      },
                      child: const Text('Konfirmasi Pesanan'),
                    ),
                  ],
                ),
              ),
            );

            if (isLandscapeWide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: orderListWidget),
                  Expanded(flex: 2, child: summaryCard),
                ],
              );
            }

            return Column(
              children: [
                Expanded(child: orderListWidget),
                summaryCard,
              ],
            );
          },
        );
      },
    );
  }
}
