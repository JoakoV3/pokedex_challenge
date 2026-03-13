String capitalize(String text) =>
    text.isNotEmpty ? '${text[0].toUpperCase()}${text.substring(1)}' : text;

String formatPokemonNumber(int id) => id.toString().padLeft(3, '0');
