import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/app_image.dart';

class ProductGallery extends StatefulWidget {
  final List<String> images;
  const ProductGallery({super.key, required this.images});

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    const height = 460.0;
    final circle = MediaQuery.of(context).size.width * 0.68; // ~2/3 din ecran

    return Container(
      height: height,
      color: const Color(0xFFFDF8F6), // fundalul bej deschis din design
      child: Stack(
        children: [
          // cercul bej, centrat pe mijlocul galeriei
          Center(
            child: Container(
              width: circle,
              height: circle,
              decoration: const BoxDecoration(
                  color: Color(0xFFF6ECE5), shape: BoxShape.circle),
            ),
          ),
          PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _page = i),
            // poza e mai înaltă decât galeria, lipită sus și tăiată jos (ca în design)
            itemBuilder: (_, i) => ClipRect(
              child: OverflowBox(
                alignment: Alignment.topCenter,
                maxHeight: height * 1.3,
                child: AppImage(widget.images[i],
                    fit: BoxFit.fitHeight, placeholder: Colors.transparent),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _RoundButton(
                    icon: Icons.chevron_left_rounded,
                    color: AppColors.dark,
                    onTap: () => Navigator.pop(context),
                  ),
                  _RoundButton(
                    icon: Icons.favorite_rounded,
                    color: AppColors.red,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(widget.images.length, (i) {
                final active = i == _page;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: active ? 10 : 7,
                  height: active ? 10 : 7,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active ? Colors.white : const Color(0xFFCFCFCF),
                    border: active ? Border.all(color: AppColors.dark, width: 1.5) : null,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _RoundButton({required this.icon, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
          ],
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}