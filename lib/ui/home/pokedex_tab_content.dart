import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/ui/favorites/providers/favorites_provider.dart';
import 'package:pokedex_app/router/routes.dart';
import 'package:pokedex_app/ui/home/providers/pokemon_list_provider.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_card.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_filter_bottom_sheet.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_search_bar.dart';
import 'package:pokedex_app/ui/widgets/pokemon_loading_widget.dart';

class PokedexTabContent extends ConsumerStatefulWidget {
  const PokedexTabContent({super.key});

  @override
  ConsumerState<PokedexTabContent> createState() => _PokedexTabContentState();
}

class _PokedexTabContentState extends ConsumerState<PokedexTabContent> {
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels < position.maxScrollExtent - 200) return;

    unawaited(ref.read(pokemonListProvider.notifier).loadMore());
  }

  void _clearFilters() {
    ref.read(searchQueryProvider.notifier).clear();
    ref.read(selectedTypesProvider.notifier).clear();
    _searchController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final pokemonAsync = ref.watch(pokemonListProvider);
    final favoritesAsync = ref.watch(favoritesProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final selectedTypes = ref.watch(selectedTypesProvider);
    final hasActiveFilters =
        searchQuery.trim().isNotEmpty || selectedTypes.isNotEmpty;
    final favoriteIds =
        favoritesAsync.value?.map((p) => p.id).toSet() ?? <int>{};
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PokemonSearchBar(
          controller: _searchController,
          onChanged: (value) =>
              ref.read(searchQueryProvider.notifier).setQuery(value),
          onFilterTap: () => showPokemonFilterBottomSheet(context),
        ),
        if (hasActiveFilters)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 8,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.homeResultsFound(
                    pokemonAsync.value?.length ?? 0,
                  ),
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 13,
                  ),
                ),
                GestureDetector(
                  onTap: _clearFilters,
                  child: Text(
                    l10n.homeClearFilter,
                    style: TextStyle(
                      color: Colors.blue.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: pokemonAsync.when(
            data: (pokemonList) => ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: pokemonList.length,
              itemBuilder: (context, index) {
                final pokemon = pokemonList[index];
                final isFavorite = favoriteIds.contains(pokemon.id);

                if (index == pokemonList.length - 1) {
                  return const Center(
                    child: PokemonLoadingWidget(),
                  );
                }
                return PokemonCard(
                  pokemon: pokemon,
                  isFavorite: isFavorite,
                  onFavoriteTap: () {
                    final notifier = ref.read(favoritesProvider.notifier);
                    if (isFavorite) {
                      unawaited(notifier.removeFavorite(pokemon.id));
                    } else {
                      unawaited(notifier.addFavorite(pokemon));
                    }
                  },
                  onTap: () {
                    unawaited(
                      context.push(
                        AppRoutes.pokemonDetailPath(id: pokemon.id),
                        extra: pokemon,
                      ),
                    );
                  },
                );
              },
            ),
            loading: () => const Center(
              child: PokemonLoadingWidget(),
            ),
            error: (error, stack) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      error.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
