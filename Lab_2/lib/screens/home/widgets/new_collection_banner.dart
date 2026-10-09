import 'package:flutter/material.dart';
import '../../../widgets/app_image.dart';

/// Bannerul vine ca o singură imagine (text + poză) din design.
class NewCollectionBanner extends StatelessWidget {
  const NewCollectionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return const AspectRatio(
      aspectRatio: 375 / 158,
      child: AppImage('Frame_33164.png', fit: BoxFit.fill),
    );
  }
}
