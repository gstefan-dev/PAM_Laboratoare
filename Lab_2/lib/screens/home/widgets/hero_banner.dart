import 'package:flutter/material.dart';
import '../../../widgets/app_image.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 312 / 168,
          child: Stack(
            children: const [
              Positioned.fill(child: AppImage('Mask_Group.png')),
              Positioned(
                right: 22,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    'Autumn\nCollection\n2021',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
