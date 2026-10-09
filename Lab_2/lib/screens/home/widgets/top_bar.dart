import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
          const Text('GemStore',
              style: TextStyle(
                  fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.dark)),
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
