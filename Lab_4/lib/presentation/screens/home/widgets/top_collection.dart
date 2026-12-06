import 'package:flutter/material.dart';
import '../../../../domain/entities/home_feed.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/app_image.dart';

/// Stilurile din design: primul card are text subțire gri, al doilea text bold.
const _lightTitle = TextStyle(
    fontSize: 18,
    height: 1.3,
    color: AppColors.textGrey,
    letterSpacing: 1.5,
    fontWeight: FontWeight.w300);
const _boldTitle =
    TextStyle(fontSize: 20, height: 1.3, color: AppColors.dark, fontWeight: FontWeight.w600);
const _smallTitle = TextStyle(fontSize: 15, height: 1.3, color: AppColors.dark);

class TopCollection extends StatelessWidget {
  final List<PromoData> collections; // carduri mari
  final List<PromoData> promos; // cele 2 carduri mici de jos

  const TopCollection({super.key, required this.collections, required this.promos});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          for (var i = 0; i < collections.length; i++) ...[
            CollectionCard(
              data: collections[i],
              height: i == 0 ? 142 : 229,
              imageWidth: i == 0 ? 140 : 152,
              titleStyle: i == 0 ? _lightTitle : _boldTitle,
            ),
            const SizedBox(height: 14),
          ],
          if (promos.isNotEmpty)
            Row(
              children: [
                for (var i = 0; i < promos.length; i++) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(
                    child: CollectionCard(
                      data: promos[i],
                      height: 194,
                      imageWidth: 78,
                      imageLeft: i.isEven,
                      bar: false,
                      titleStyle: _smallTitle,
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class CollectionCard extends StatelessWidget {
  final PromoData data;
  final double height, imageWidth;
  final TextStyle titleStyle;
  final bool imageLeft, bar;

  const CollectionCard({
    super.key,
    required this.data,
    required this.height,
    required this.imageWidth,
    required this.titleStyle,
    this.imageLeft = false,
    this.bar = true,
  });

  @override
  Widget build(BuildContext context) {
    final img = SizedBox(
      width: imageWidth,
      height: height,
      child: AppImage(data.imageUrl, alignment: Alignment.topCenter),
    );

    final text = Expanded(
      child: Padding(
        padding: EdgeInsets.only(left: imageLeft ? 8 : 22, right: 6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              if (bar) ...[
                Container(width: 1, height: 14, color: AppColors.grey),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(data.label,
                    style: const TextStyle(fontSize: 10, color: AppColors.grey)),
              ),
            ]),
            const SizedBox(height: 8),
            Text(data.title, style: titleStyle),
          ],
        ),
      ),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: height,
        color: AppColors.light,
        child: Row(children: imageLeft ? [img, text] : [text, img]),
      ),
    );
  }
}
