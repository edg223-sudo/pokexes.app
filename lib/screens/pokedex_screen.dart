import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/pokemon_card.dart';
import '../services/poke_api.dart';
import '../models/pokemon_basic.dart';
import '../database/app_database.dart';

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();
}

class _PokedexScreenState extends State<PokedexScreen> {
  List<PokemonBasic> allPokemon = [];
  List<PokemonBasic> filteredPokemon = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _initAll();
  }

  Future<void> _initAll() async {
    await AppDatabase.instance.init();
    await loadPokemons();
  }

  Future<void> loadPokemons() async {
    setState(() => loading = true);
    final data = await PokeAPI.getPokemons();
    setState(() {
      allPokemon = data;
      filteredPokemon = data;
      loading = false;
    });
  }

  void search(String text) {
    setState(() {
      filteredPokemon = allPokemon.where((p) {
        return p.name.toLowerCase().contains(text.toLowerCase()) ||
            p.id.toString() == text;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.rojo,
      body: Column(
        children: [
          const SizedBox(height: 40),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: search,
                    decoration: InputDecoration(
                      hintText: "Buscar Pokémon...",
                      filled: true,
                      fillColor: AppColors.blanco,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide:
                            const BorderSide(color: Colors.black, width: 2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: AppColors.blanco,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: const Center(
                    child: Icon(Icons.more_vert, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.blanco,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(25)),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : FutureBuilder<List<Map<String, dynamic>>>(
                      future: Future.wait(
                        filteredPokemon.map((p) async {
                          final captured = await AppDatabase.instance.isCaptured(p.id);
                          final favorite = await AppDatabase.instance.isFavorite(p.id);
                          return {
                            "pokemon": p,
                            "captured": captured,
                            "favorite": favorite,
                          };
                        }).toList(),
                      ),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        final items = snapshot.data!;

                        return GridView.builder(
                          padding: const EdgeInsets.all(20),
                          itemCount: items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.8,
                          ),
                          itemBuilder: (context, index) {
                            final p = items[index]["pokemon"] as PokemonBasic;
                            final captured = items[index]["captured"] as bool;
                            final favorite = items[index]["favorite"] as bool;

                            return PokemonCard(
                              name: captured ? p.name : "????",
                              number: captured
                                  ? "#${p.id.toString().padLeft(3, '0')}"
                                  : "???",
                              image: captured ? p.image : null,
                              isHidden: !captured,
                              id: p.id,
                              isFavorite: favorite,
                              onTap: captured
                                  ? () {
                                      Navigator.pushNamed(
                                        context,
                                        "/pokemon-detail",
                                        arguments: p.id,
                                      );
                                    }
                                  : null,
                            );
                          },
                        );
                      },
                    ),
            ),
          ),

          const SizedBox(height: 15),

          GestureDetector(
            onTap: () async {
              final captured = await Navigator.pushNamed(context, "/captura");
              if (captured == true) {
                await loadPokemons();
                setState(() {});
              }
            },
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black, width: 5),
                color: AppColors.blanco,
              ),
              child: Center(
                child: Text(
                  "GO",
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                    letterSpacing: 5,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
