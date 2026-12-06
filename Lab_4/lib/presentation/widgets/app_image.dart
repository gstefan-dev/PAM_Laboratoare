import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Imagine din internet (URL din JSON) sau din assets/images.
/// Cât se încarcă sau dacă dă eroare, arată un placeholder gri.
class AppImage extends StatelessWidget {
  final String source;
  final BoxFit fit;
  final Alignment alignment;

  const AppImage(
    this.source, {
    super.key,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  bool get _isNetwork => source.startsWith('http');

  @override
  Widget build(BuildContext context) {
    if (source.isEmpty) return _placeholder();

    if (_isNetwork) {
      return Image.network(
        source,
        fit: fit,
        alignment: alignment,
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : _placeholder(loading: true),
        errorBuilder: (_, _, _) => _placeholder(),
      );
    }

    return Image.asset(
      'assets/images/$source',
      fit: fit,
      alignment: alignment,
      errorBuilder: (_, _, _) => _placeholder(),
    );
  }

  Widget _placeholder({bool loading = false}) => Container(
        color: const Color(0xFFE6E6E6),
        alignment: Alignment.center,
        child: loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.grey),
              )
            : const Icon(Icons.image_outlined, color: AppColors.grey),
      );
}
