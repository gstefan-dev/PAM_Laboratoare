import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class TopBar extends StatelessWidget {
  final String title;
  final VoidCallback onSearch;

  const TopBar({super.key, required this.title, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        children: [
          // meniu cu linii inegale
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _line(20),
              const SizedBox(height: 5),
              _line(14),
              const SizedBox(height: 5),
              _line(20),
            ],
          ),
          Expanded(
            child: Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.dark)),
          ),
          GestureDetector(
            onTap: onSearch,
            child: const Icon(Icons.search_rounded, color: AppColors.dark, size: 26),
          ),
          const SizedBox(width: 12),
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Icon(Icons.notifications_none_rounded,
                  color: AppColors.dark, size: 26),
              Positioned(
                right: 2,
                top: 2,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                      color: AppColors.red, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line(double w) => Container(
        width: w,
        height: 2,
        decoration: BoxDecoration(
            color: AppColors.dark, borderRadius: BorderRadius.circular(2)),
      );
}
