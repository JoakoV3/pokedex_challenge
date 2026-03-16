import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/core/theme/app_colors.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/ui/favorites/providers/favorites_provider.dart';
import 'package:pokedex_app/provider/main_tab_provider.dart';
import 'package:pokedex_app/router/routes.dart';
import 'package:pokedex_app/ui/favorites/widgets/favorites_empty_state.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_card.dart';

/// Screen showing the user's favorite Pokémon with swipe-to-remove.
class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final favoritesAsync = ref.watch(favoritesProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          color: Colors.black,
          onPressed: () =>
              ref.read(mainSelectedTabProvider.notifier).selectIndex(0),
        ),
        centerTitle: true,
        title: Text(
          l10n.favoritesTitle,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: favoritesAsync.when(
        data: (favorites) {
          if (favorites.isEmpty) {
            return const FavoritesEmptyState();
          }
          return ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final pokemon = favorites[index];
              return Dismissible(
                key: ValueKey<int>(pokemon.id),
                direction: DismissDirection.endToStart,
                onDismissed: (_) => ref
                    .read(favoritesProvider.notifier)
                    .removeFavorite(pokemon.id),
                background: const SizedBox.shrink(),
                secondaryBackground: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                child: PokemonCard(
                  pokemon: pokemon,
                  isFavorite: true,
                  onFavoriteTap: () => unawaited(
                    ref
                        .read(favoritesProvider.notifier)
                        .removeFavorite(
                          pokemon.id,
                        ),
                  ),
                  onTap: () {
                    unawaited(
                      context.push(
                        AppRoutes.pokemonDetailPath(id: pokemon.id),
                        extra: pokemon,
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Text(
            error.toString(),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
