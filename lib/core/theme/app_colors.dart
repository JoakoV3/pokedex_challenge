import 'package:flutter/material.dart';

/// Colores de la aplicación Pokédex
class AppColors {
  // Colores principales - Rojo Pokemon
  static const Color primaryColor = Color(0xFF1E88E5);
  static const Color pokemonRed = Color(0xFFE53935);
  static const Color pokemonRedDark = Color(0xFFB71C1C);

  // Colores secundarios - Azul Pokemon
  static const Color pokemonBlue = Color(0xFF1976D2);
  static const Color pokemonBlueDark = Color(0xFF0D47A1);
  static const Color pokemonBlueLight = Color(0xFFE3F2FD);

  static const Color textPrimary = Color(0xFF121212);
  static const Color textColor = Color(0xFF424242);
  static const Color greyBg = Color(0x75757599);

  // Gradientes
  static LinearGradient redGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [pokemonRed, pokemonRedDark],
    stops: [0.5, 0.5],
  );

  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [pokemonBlue, pokemonBlueDark],
    stops: [0.5, 0.5],
  );

  // Colores de tipos de Pokemon según la imagen
  static const Map<String, Color> typeColors = {
    'water': Color(0xFF2196F3), // Agua
    'dragon': Color(0xFF00ACC1), // Dragón
    'electric': Color(0xFFFDD835), // Eléctrico
    'fairy': Color(0xFFE91E63), // Hada
    'ghost': Color(0xFF8E24AA), // Fantasma
    'fire': Color(0xFFFF9800), // Fuego
    'ice': Color(0xFF00BCD4), // Hielo
    'grass': Color(0xFF8BC34A), // Planta
    'bug': Color(0xFF43A047), // Bicho
    'fighting': Color(0xFFE53935), // Lucha
    'normal': Color(0xFF546E7A), // Normal
    'dark': Color(0xFF121212), // Siniestro
    'steel': Color(0xFF546E7A), // Acero
    'rock': Color(0xFF795548), // Roca
    'psychic': Color(0xFF9C27B0), // Psíquico
    'ground': Color(0xFFFFB300), // Tierra
    'poison': Color(0xFF673AB7), // Veneno
    'flying': Color(0xFF3D8BFF), // Volador
  };

  // Colores de estadísticas
  static const Color statHigh = Colors.green;
  static const Color statMedium = Colors.orange;
  static const Color statLow = Colors.red;
}
