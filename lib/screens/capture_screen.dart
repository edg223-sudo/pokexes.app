import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/capture_button.dart';
import '../widgets/capture_back.dart';
import '../theme/app_colors.dart';
import '../services/poke_api.dart';
import '../database/app_database.dart';
import '../models/pokemon_detail.dart';

class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  bool _pokemonVisible = false;
  bool _buttonVisible = false;
  PokemonDetail? _pokemonDetail;
  bool _loadingDetail = false;

  @override
  void initState() {
    super.initState();

    final randomDelay = Random().nextInt(3) + 1;

    Future.delayed(Duration(seconds: randomDelay), () {
      if (mounted) setState(() => _buttonVisible = true);
    });

    AppDatabase.instance.init();
  }

  Future<void> _capturePokemon() async {
    setState(() {
      _buttonVisible = false;
      _loadingDetail = true;
    });

    final id = Random().nextInt(898) + 1;

    try {
      final detail = await PokeAPI.getPokemonDetail(id);
      if (!mounted) return;

      setState(() {
        _pokemonDetail = detail;
        _pokemonVisible = true;
        _loadingDetail = false;
      });
    } catch (e) {
      setState(() => _loadingDetail = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error al obtener Pokémon: $e')));
    }
  }

  Future<void> _confirmCapture() async {
    if (_pokemonDetail == null) return;

    await AppDatabase.instance.capturePokemon(_pokemonDetail!.id);

    Navigator.pop(context, true);
  }

  String _getSpriteUrl() {
    final sprite = _pokemonDetail?.image;
    if (sprite != null && sprite.isNotEmpty) return sprite;

    final id = _pokemonDetail?.id ?? 0;
    return "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png";
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    const double diameter = 90.0;
    final double radius = diameter / 2;

    return Scaffold(
      body: Column(
        children: [

          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 160,
                width: double.infinity,
                color: AppColors.rojo,
              ),
              Positioned(
                bottom: -radius,
                left: (w / 2) - radius,
                child: Container(
                  width: diameter,
                  height: diameter,
                  decoration: const BoxDecoration(
                    color: AppColors.negro,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  height: 20,
                  width: w,
                  color: AppColors.negro,
                ),
              ),
            ],
          ),

          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage("lib/theme/images/grass.png"),
                    ),
                  ),
                ),

                if (_loadingDetail) const CircularProgressIndicator(),

                if (_pokemonVisible && _pokemonDetail != null)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.network(
                        _getSpriteUrl(),
                        width: 220,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 3),
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white.withOpacity(0.15),
                        ),
                        child: Text(
                          _pokemonDetail!.name.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      CaptureBack(
                        onTap: _confirmCapture,
                      ),
                    ],
                  ),

                if (!_pokemonVisible && _buttonVisible)
                  Positioned(
                    top: 200,
                    child: CaptureButton(
                      onTap: _capturePokemon,
                    ),
                  ),
              ],
            ),
          ),

          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 160,
                width: double.infinity,
                color: AppColors.blanco,
              ),
              Positioned(
                top: 0,
                left: (w / 2) - radius,
                child: ClipRect(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    heightFactor: 0.5,
                    child: Container(
                      width: diameter,
                      height: diameter,
                      decoration: const BoxDecoration(
                        color: AppColors.negro,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                child: Container(
                  height: 20,
                  width: w,
                  color: AppColors.negro,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
