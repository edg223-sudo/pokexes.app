import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/round_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blanco,
      body: Column(
        children: [
          SizedBox(
            height: 220,
            width: double.infinity,
            child: Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    color: AppColors.rojo,
                  ),
                ),
                Positioned(
                  top: 180,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 12,
                    color: AppColors.negro,
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.only(top: 150),
                    width: 100,
                    height: 100,
                    decoration: const BoxDecoration(
                      color: AppColors.negro,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 100),
          RoundButton(
            text: "START",
            size: 180,
            onTap: () => Navigator.pushNamed(context, "/login"),
          ),
        ],
      ),
    );
  }
}
