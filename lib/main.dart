import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_register_screen.dart';
import 'screens/pokedex_screen.dart';
import 'screens/pokemon_detail_screen.dart';
import 'screens/capture_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: "/welcome",

      routes: {
        "/welcome": (_) => const WelcomeScreen(),
        "/login": (_) => const LoginRegisterScreen(),
        "/pokedex": (_) => const PokedexScreen(),
        "/pokemon-detail": (_) => const PokemonDetailScreen(),
        "/captura": (_) => const CaptureScreen(),
      },
    );
  }
}
// usuario universal
// admin/12345
