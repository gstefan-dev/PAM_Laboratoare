import 'package:flutter/material.dart';
import '../../../../domain/entities/home_feed.dart';
import '../../../widgets/app_image.dart';

class HeroBanner extends StatelessWidget {
  final HeroBannerData data;
  const HeroBanner({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 312 / 168,
          child: Stack(
            children: [
              Positioned.fill(child: AppImage(data.imageUrl)),
              // întunecă puțin poza ca textul alb să se citească
              Positioned.fill(
                child: Container(color: Colors.black.withValues(alpha: 0.2)),
              ),
              Positioned(
                right: 22,
                top: 0,
                bottom: 0,
                child: Center(
                  child: SizedBox(
                    width: 130,
                    child: Text(
                      data.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        height: 1.25,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(data.slides, (i) {
                    final active = i == data.activeSlide;
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: active ? Colors.white : Colors.white54,
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
