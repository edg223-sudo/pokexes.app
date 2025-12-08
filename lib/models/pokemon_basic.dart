class PokemonBasic {
  final int id;
  final String name;
  final String? image;

  bool isCaptured;
  bool isFavorite;

  PokemonBasic({
    required this.id,
    required this.name,
    required this.image,
    this.isCaptured = false,
    this.isFavorite = false,
  });

  factory PokemonBasic.fromJson(Map<String, dynamic> json) {
    return PokemonBasic(
      id: json["id"] as int,
      name: json["name"] as String,
      image: (json["sprites"]?["front_default"]) as String?,
    );
  }
}
