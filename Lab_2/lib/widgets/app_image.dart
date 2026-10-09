import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Imagine din assets/images; dacă lipsește, arată un placeholder gri.
class AppImage extends StatelessWidget {
  final String name;
  final BoxFit fit;
  final Alignment alignment;
  final Color placeholder;

  const AppImage(
    this.name, {
    super.key,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.placeholder = const Color(0xFFE6E6E6),
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/$name',
      fit: fit,
      alignment: alignment,
      errorBuilder: (_, __, ___) => Container(
        color: placeholder,
        alignment: Alignment.center,
        child: const Icon(Icons.image_outlined, color: AppColors.grey),
      ),
    );
  }
}
