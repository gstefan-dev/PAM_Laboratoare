import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class AddToCartBar extends StatelessWidget {
  final String label;
  final bool enabled;
  final String productName;

  const AddToCartBar({
    super.key,
    required this.label,
    required this.enabled,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled
          ? () => ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$productName added to cart')))
          : null,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: enabled ? AppColors.dark : AppColors.grey,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Text(label,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
