import 'package:flutter/material.dart';
import '../../../../domain/entities/home_feed.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/app_image.dart';

class NewCollectionBanner extends StatelessWidget {
  final PromoData data;
  const NewCollectionBanner({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      color: const Color(0xFFF8F8F8),
      padding: const EdgeInsets.only(left: 30, right: 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(width: 1, height: 14, color: AppColors.grey),
                  const SizedBox(width: 8),
                  Text(data.label,
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.grey, letterSpacing: 1)),
                ]),
                const SizedBox(height: 8),
                Text(
                  data.title.replaceAll(' & ', '\n& '), // "HANG OUT\n& PARTY"
                  style: const TextStyle(
                      fontSize: 18,
                      height: 1.3,
                      color: AppColors.textGrey,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
          Container(
            width: 118,
            height: 118,
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
                color: Color(0xFFE8E8E8), shape: BoxShape.circle),
            child: ClipOval(child: AppImage(data.imageUrl)),
          ),
        ],
      ),
    );
  }
}
