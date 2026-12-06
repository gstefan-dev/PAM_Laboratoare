import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Titlu de secțiune + „Show all” (sau alt widget) în dreapta.
class SectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final VoidCallback? onShowAll;

  const SectionHeader(this.title, {super.key, this.trailing, this.onShowAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.dark)),
          trailing ??
              GestureDetector(
                onTap: onShowAll,
                child: const Text('Show all',
                    style: TextStyle(fontSize: 12, color: AppColors.grey)),
              ),
        ],
      ),
    );
  }
}
