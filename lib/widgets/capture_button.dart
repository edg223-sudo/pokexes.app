import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CaptureButton extends StatelessWidget {
  final double size;
  final VoidCallback? onTap;

  const CaptureButton({
    super.key,
    this.size = 120,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.withOpacity(0.5),
          border: Border.all(
            color: Colors.black,
            width: 4,
          ),
        ),
        child: const Center(
          child: Text(
            "!",
            style: TextStyle(
              fontSize: 70,
              fontWeight: FontWeight.bold,
              color: AppColors.rojo,
            ),
          ),
        ),
      ),
    );
  }
}
