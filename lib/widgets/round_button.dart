import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class RoundButton extends StatelessWidget {
  final String text;
  final double size;
  final VoidCallback onTap;

  const RoundButton({
    super.key,
    required this.text,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double innerSize = size * 0.75;
    final double centerSize = size * 0.4;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blanco,
                border: Border.all(
                  color: AppColors.negro,
                  width: 8,
                ),
              ),
            ),
            Container(
              width: innerSize,
              height: innerSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.rojo,
              ),
            ),
            Container(
              width: innerSize * 0.78,
              height: innerSize * 0.78,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.blanco,
              ),
            ),
            Container(
              width: centerSize,
              height: centerSize,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.rojo,
              ),
              child: Center(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.negro,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
