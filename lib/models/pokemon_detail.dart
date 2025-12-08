class PokemonDetail {
  final int id;
  final String name;
  final String? image;
  final int height;
  final int weight;
  final List<String> types;
  final List<int> stats;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.image,
    required this.height,
    required this.weight,
    required this.types,
    required this.stats,
  });

  factory PokemonDetail.fromJson(Map<String, dynamic> json) {
    return PokemonDetail(
      id: json["id"] as int,
      name: json["name"] as String,
      image: (json["sprites"]?["front_default"]) as String?,
      height: json["height"] as int,
      weight: json["weight"] as int,
      types: (json["types"] as List)
          .map((t) => t["type"]["name"].toString())
          .toList(),
      stats: (json["stats"] as List)
          .map((s) => (s["base_stat"] as num).toInt())
          .toList(),
    );
  }
}
