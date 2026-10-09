import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';
import '../../../widgets/app_image.dart';

class TopCollection extends StatelessWidget {
  const TopCollection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CollectionCard(
            height: 142,
            image: 'Mask_Group_3.png',
            imageWidth: 140,
            small: 'Sale up to 40%',
            title: 'FOR SLIM\n& BEAUTY',
            titleStyle: TextStyle(
                fontSize: 18,
                height: 1.3,
                color: AppColors.textGrey,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w300),
          ),
          SizedBox(height: 14),
          CollectionCard(
            height: 229,
            image: 'image_69.png',
            imageWidth: 152,
            small: 'Summer Collection 2021',
            title: 'Most sexy\n& fabulous\ndesign',
            titleStyle: TextStyle(
                fontSize: 20, height: 1.3, color: AppColors.dark, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: CollectionCard(
                  height: 194,
                  image: 'Mask_Group_5.png',
                  imageWidth: 79,
                  imageLeft: true,
                  bar: false,
                  small: 'T-Shirts',
                  title: 'The Office\nLife',
                  titleStyle: TextStyle(fontSize: 15, height: 1.3, color: AppColors.dark),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: CollectionCard(
                  height: 194,
                  image: 'Mask_Group_4.png',
                  imageWidth: 78,
                  bar: false,
                  small: 'Dresses',
                  title: 'Elegant\nDesign',
                  titleStyle: TextStyle(fontSize: 15, height: 1.3, color: AppColors.dark),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CollectionCard extends StatelessWidget {
  final double height, imageWidth;
  final String image, small, title;
  final TextStyle titleStyle;
  final bool imageLeft, bar;

  const CollectionCard({
    super.key,
    required this.height,
    required this.image,
    required this.imageWidth,
    required this.small,
    required this.title,
    required this.titleStyle,
    this.imageLeft = false,
    this.bar = true,
  });

  @override
  Widget build(BuildContext context) {
    final img = SizedBox(
      width: imageWidth,
      height: height,
      child: AppImage(
        image,
        fit: BoxFit.fitHeight,
        alignment: imageLeft ? Alignment.centerLeft : Alignment.centerRight,
        placeholder: Colors.transparent,
      ),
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
                child: Text(small,
                    style: const TextStyle(fontSize: 10, color: AppColors.grey)),
              ),
            ]),
            const SizedBox(height: 8),
            Text(title, style: titleStyle),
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
