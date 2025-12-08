import 'package:flutter/material.dart';
import 'package:app_pokedex/theme/app_colors.dart';
import '../services/poke_api.dart';
import '../models/pokemon_detail.dart';
import '../database/app_database.dart';
import '../widgets/pokemon_type_badge.dart';

class PokemonDetailScreen extends StatefulWidget {
  const PokemonDetailScreen({super.key});

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  PokemonDetail? data;
  bool isFavorite = false;
  int pokemonId = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    pokemonId = ModalRoute.of(context)!.settings.arguments as int;
    loadDetail(pokemonId);
    loadFavorite(pokemonId);
  }

  Future<void> loadDetail(int id) async {
    final res = await PokeAPI.getPokemonDetail(id);
    setState(() => data = res);
  }

  Future<void> loadFavorite(int id) async {
    final fav = await AppDatabase.instance.isFavorite(id);
    setState(() => isFavorite = fav);
  }

  Future<void> toggleFav() async {
    await AppDatabase.instance.toggleFavorite(pokemonId, !isFavorite);
    setState(() => isFavorite = !isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.rojo,
      body: data == null
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Column(
              children: [
                const SizedBox(height: 40),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.negro, width: 2),
                          borderRadius: BorderRadius.circular(12),
                          color: AppColors.blanco,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                          color: AppColors.negro,
                        ),
                      ),

                      GestureDetector(
                        onTap: toggleFav,
                        child: Icon(
                          isFavorite ? Icons.star : Icons.star_border,
                          size: 32,
                          color:
                              isFavorite ? Colors.yellow[700] : AppColors.negro,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                Image.network(
                  data!.image ?? "",
                  height: 260,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 10),

              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: data!.types
                      .map((t) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: PokemonTypeBadge(type: t),
                          ))
                      .toList(),
                ),

                const SizedBox(height: 15),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.blanco,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(30),
                      ),
                      border: Border.all(color: AppColors.negro, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                const Text(
                                  "PESO",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text("${data!.weight / 10} kg"),
                              ],
                            ),
                            Column(
                              children: [
                                const Text(
                                  "ALTURA",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text("${data!.height / 10} m"),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        buildStat("HP", data!.stats[0]),
                        buildStat("ATAQUE", data!.stats[1]),
                        buildStat("DEFENSA", data!.stats[2]),
                        buildStat("ATAQUE ESP.", data!.stats[3]),
                        buildStat("DEFENSA ESP.", data!.stats[4]),
                        buildStat("VELOCIDAD", data!.stats[5]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget buildStat(String label, int value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 4),
        Container(
          height: 10,
          decoration: BoxDecoration(
            color: AppColors.grisClaro,
            borderRadius: BorderRadius.circular(12),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: (value / 150).clamp(0, 1),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.verdeMenta,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
