import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static const String _boxName = 'pokedex_box';
  Box<dynamic>? _box;

  AppDatabase._init();

  Future<void> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
      if (kIsWeb) {
        await Hive.initFlutter();
      } else {
        await Hive.initFlutter();
      }
    }
    _box = await Hive.openBox(_boxName);
  }

  Future<void> capturePokemon(int pokemonId) async {
    await init();
    final List<dynamic> current = _box!.get('captured', defaultValue: <int>[]);
    final Set<int> set = current.cast<int>().toSet();
    set.add(pokemonId);
    await _box!.put('captured', set.toList());
    await _box!.put('fav_$pokemonId', false);
  }

  Future<void> toggleFavorite(int pokemonId, bool value) async {
    await init();
    await _box!.put('fav_$pokemonId', value);
  }

  Future<bool> isCaptured(int pokemonId) async {
    await init();
    final List<dynamic> current = _box!.get('captured', defaultValue: <int>[]);
    return current.cast<int>().contains(pokemonId);
  }

  Future<bool> isFavorite(int pokemonId) async {
    await init();
    return _box!.get('fav_$pokemonId', defaultValue: false) as bool;
  }

  Future<List<int>> allCaptured() async {
    await init();
    final List<dynamic> current = _box!.get('captured', defaultValue: <int>[]);
    return current.cast<int>();
  }
}
