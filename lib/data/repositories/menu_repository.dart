import '../../domain/models/menu_item.dart';

class MenuRepository {
  List<MenuItem> getMenuItems() {
    return const [
      MenuItem(
        id: 'm1',
        nama: 'Nasi Goreng Kampus',
        kategori: 'Makanan',
        harga: 15000,
        deskripsi:
            'Nasi goreng spesial dengan telur dadar, suwiran ayam, acar, dan kerupuk.',
        imageAsset: 'assets/images/nasi_goreng.png',
      ),
      MenuItem(
        id: 'm2',
        nama: 'Ayam Geprek Sambal Matah',
        kategori: 'Makanan',
        harga: 18000,
        deskripsi:
            'Ayam krispi geprek disajikan dengan nasi hangat, lalapan, dan sambal matah segar.',
        imageAsset: 'assets/images/ayam_geprek.png',
      ),
      MenuItem(
        id: 'm3',
        nama: 'Mie Ayam Bakso',
        kategori: 'Makanan',
        harga: 16000,
        deskripsi:
            'Mie kenyal dengan topping ayam kecap manis, sawi hijau, dan dua butir bakso sapi.',
        imageAsset: 'assets/images/mie_ayam.png',
      ),
      MenuItem(
        id: 'm4',
        nama: 'Es Teh Manis Jumbo',
        kategori: 'Minuman',
        harga: 5000,
        deskripsi:
            'Teh melati seduh segar dengan gula asli dan es batu melimpah.',
        imageAsset: 'assets/images/es_teh.png',
      ),
      MenuItem(
        id: 'm5',
        nama: 'Kopi Susu Gula Aren',
        kategori: 'Minuman',
        harga: 12000,
        deskripsi:
            'Perpaduan espresso robusta, susu segar, dan manisnya gula aren murni.',
        imageAsset: 'assets/images/kopi_susu.png',
      ),
      MenuItem(
        id: 'm6',
        nama: 'Kentang Goreng Crispy',
        kategori: 'Cemilan',
        harga: 10000,
        deskripsi:
            'Kentang goreng renyah disajikan dengan saus sambal dan mayones.',
        imageAsset: 'assets/images/kentang_goreng.png',
      ),
    ];
  }
}
