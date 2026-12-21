import 'dart:typed_data';

class MenuItem {
  final String id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
  final String? imageAsset;
  final Uint8List? imageBytes;

  const MenuItem({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
    this.imageAsset,
    this.imageBytes,
  });

  String get hargaFormatted {
    final str = harga.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posFromEnd = str.length - i;
      buffer.write(str[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buffer.write('.');
      }
    }
    return 'Rp $buffer';
  }
}
