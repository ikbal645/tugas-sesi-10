import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';

class MenuImage extends StatelessWidget {
  final MenuItem item;
  final double? width;
  final double? height;
  final double iconSize;

  const MenuImage({
    super.key,
    required this.item,
    this.width,
    this.height,
    this.iconSize = 36,
  });

  @override
  Widget build(BuildContext context) {
    Widget fallback() => Container(
          width: width,
          height: height,
          color: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.fastfood,
            size: iconSize,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        );

    if (item.imageBytes != null) {
      return Image.memory(
        item.imageBytes!,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      );
    }

    if (item.imageAsset != null && item.imageAsset!.isNotEmpty) {
      return Image.asset(
        item.imageAsset!,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback(),
      );
    }

    return fallback();
  }
}
