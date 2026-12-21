import 'package:flutter/material.dart';
import 'data/repositories/menu_repository.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/menu/widgets/add_menu_dialog.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() {
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key});

  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  late final MenuViewModel _viewModel;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _viewModel = MenuViewModel(MenuRepository());
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _bukaDialogTambahMenu(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AddMenuDialog(
        onSubmit: ({
          required nama,
          required kategori,
          required harga,
          required deskripsi,
          imageBytes,
        }) {
          _viewModel.addMenuItem(
            nama: nama,
            kategori: kategori,
            harga: harga,
            deskripsi: deskripsi,
            imageBytes: imageBytes,
          );
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$nama berhasil ditambahkan')),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) {
          final sizeClass = getWindowSizeClass(context);
          final isCompact = sizeClass == WindowSizeClass.compact;

          final pages = [
            MenuScreen(viewModel: _viewModel),
            PesananScreen(viewModel: _viewModel),
          ];

          return Scaffold(
            appBar: AppBar(
              title: const Text('NusaKantin'),
              centerTitle: false,
            ),
            body: SafeArea(
              child: isCompact
                  ? pages[_selectedIndex]
                  : Row(
                      children: [
                        NavigationRail(
                          selectedIndex: _selectedIndex,
                          onDestinationSelected: (index) {
                            setState(() => _selectedIndex = index);
                          },
                          labelType: NavigationRailLabelType.all,
                          destinations: [
                            const NavigationRailDestination(
                              icon: Icon(Icons.restaurant_menu_outlined),
                              selectedIcon: Icon(Icons.restaurant_menu),
                              label: Text('Menu'),
                            ),
                            NavigationRailDestination(
                              icon: ListenableBuilder(
                                listenable: _viewModel,
                                builder: (_, _) => Badge(
                                  isLabelVisible: _viewModel.totalItems > 0,
                                  label: Text('${_viewModel.totalItems}'),
                                  child: const Icon(Icons.receipt_long_outlined),
                                ),
                              ),
                              selectedIcon: const Icon(Icons.receipt_long),
                              label: const Text('Pesanan'),
                            ),
                          ],
                        ),
                        const VerticalDivider(width: 1),
                        Expanded(child: pages[_selectedIndex]),
                      ],
                    ),
            ),
            floatingActionButton: _selectedIndex == 0
                ? FloatingActionButton.extended(
                    onPressed: () => _bukaDialogTambahMenu(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Tambah Menu'),
                  )
                : null,
            bottomNavigationBar: isCompact
                ? NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) {
                      setState(() => _selectedIndex = index);
                    },
                    destinations: [
                      const NavigationDestination(
                        icon: Icon(Icons.restaurant_menu_outlined),
                        selectedIcon: Icon(Icons.restaurant_menu),
                        label: 'Menu',
                      ),
                      NavigationDestination(
                        icon: ListenableBuilder(
                          listenable: _viewModel,
                          builder: (_, _) => Badge(
                            isLabelVisible: _viewModel.totalItems > 0,
                            label: Text('${_viewModel.totalItems}'),
                            child: const Icon(Icons.receipt_long_outlined),
                          ),
                        ),
                        selectedIcon: const Icon(Icons.receipt_long),
                        label: 'Pesanan',
                      ),
                    ],
                  )
                : null,
          );
        },
      ),
    );
  }
}
