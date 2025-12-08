import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CaptureBack extends StatelessWidget {
  final VoidCallback? onTap;

  const CaptureBack({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        height: 90,
        decoration: const BoxDecoration(
          color: AppColors.negro,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: const Center(
          child: Icon(
            Icons.check,
            color: Colors.white,
            size: 38,
          ),
        ),
      ),
    );
  }
}
