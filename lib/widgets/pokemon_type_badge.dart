import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PokemonTypeBadge extends StatelessWidget {
  final String type;

  const PokemonTypeBadge({super.key, required this.type});

  Color _getTypeColor(String t) {
    switch (t.toLowerCase()) {
      case "fire":
        return Colors.orange;
      case "water":
        return Colors.blue;
      case "grass":
        return Colors.green;
      case "electric":
        return Colors.yellow;
      case "psychic":
        return Colors.pink;
      case "ice":
        return Colors.lightBlueAccent;
      case "dragon":
        return Colors.deepPurple;
      case "dark":
        return Colors.black87;
      case "fairy":
        return Colors.pinkAccent;
      case "poison":
        return Colors.purple;
      case "normal":
        return Colors.brown.shade300;
      case "bug":
        return Colors.lightGreen;
      case "ground":
        return Colors.brown;
      case "rock":
        return Colors.grey;
      case "steel":
        return Colors.blueGrey;
      case "ghost":
        return Colors.deepPurpleAccent;
      case "fighting":
        return Colors.redAccent;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: _getTypeColor(type),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 2, color: AppColors.negro),
      ),
      child: Text(
        type.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
