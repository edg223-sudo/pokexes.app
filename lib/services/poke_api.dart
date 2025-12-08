import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_basic.dart';
import '../models/pokemon_detail.dart';

class PokeAPI {
  static const String baseUrl = "https://pokeapi.co/api/v2";

  static Future<List<PokemonBasic>> getPokemons({int limit = 905}) async {
    final url = Uri.parse("$baseUrl/pokemon?limit=$limit");
    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception('Error al obtener lista: ${res.statusCode}');
    }

    final data = jsonDecode(res.body);
    List results = data["results"];

    List<PokemonBasic> list = [];

    for (int i = 0; i < results.length; i++) {
      final detailUrl = Uri.parse(results[i]["url"]);
      final detailRes = await http.get(detailUrl);
      if (detailRes.statusCode != 200) continue;
      final detailData = jsonDecode(detailRes.body);
      list.add(PokemonBasic.fromJson(detailData));
    }

    return list;
  }

  static Future<PokemonDetail> getPokemonDetail(int id) async {
    final url = Uri.parse("$baseUrl/pokemon/$id");
    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception('Error al obtener detalle: ${res.statusCode}');
    }

    final data = jsonDecode(res.body);
    return PokemonDetail.fromJson(data);
  }
}
