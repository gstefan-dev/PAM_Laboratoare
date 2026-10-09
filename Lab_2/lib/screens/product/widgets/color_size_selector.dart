import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

class ColorSizeSelector extends StatefulWidget {
  const ColorSizeSelector({super.key});

  @override
  State<ColorSizeSelector> createState() => _ColorSizeSelectorState();
}

class _ColorSizeSelectorState extends State<ColorSizeSelector> {
  static const _colors = [Color(0xFFE7C1A6), Color(0xFF151515), Color(0xFFE55B5B)];
  static const _sizes = ['S', 'M', 'L'];

  int _color = 0;
  int _size = 2;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Color', style: TextStyle(fontSize: 12, color: AppColors.grey)),
              const SizedBox(height: 10),
              Row(
                children: List.generate(_colors.length, (i) {
                  final sel = i == _color;
                  return GestureDetector(
                    onTap: () => setState(() => _color = i),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: sel ? const Color(0xFFDDDDDD) : Colors.transparent,
                            width: 1.5),
                      ),
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration:
                            BoxDecoration(color: _colors[i], shape: BoxShape.circle),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Size', style: TextStyle(fontSize: 12, color: AppColors.grey)),
            const SizedBox(height: 10),
            Row(
              children: List.generate(_sizes.length, (i) {
                final sel = i == _size;
                return GestureDetector(
                  onTap: () => setState(() => _size = i),
                  child: Container(
                    margin: const EdgeInsets.only(left: 8),
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: sel ? AppColors.dark : AppColors.light,
                      shape: BoxShape.circle,
                    ),
                    child: Text(_sizes[i],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: sel ? Colors.white : AppColors.grey,
                        )),
                  ),
                );
              }),
            ),
          ],
        ),
      ],
    );
  }
}
