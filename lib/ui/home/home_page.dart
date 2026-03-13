import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pokedex_app/core/widgets/app_bottom_nav.dart';
import 'package:pokedex_app/router/routes.dart';
import 'package:pokedex_app/ui/home/providers/pokemon_list_provider.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_card.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_search_bar.dart';
import 'package:pokedex_app/ui/widgets/pokemon_loading_widget.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonAsync = ref.watch(pokemonListProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const PokemonSearchBar(),
            Expanded(
              child: pokemonAsync.when(
                data: (pokemonList) => ListView.builder(
                  padding: const EdgeInsets.only(top: 8, bottom: 16),
                  itemCount: pokemonList.length,
                  itemBuilder: (context, index) {
                    return PokemonCard(
                      pokemon: pokemonList[index],
                      onFavoriteTap: () {},
                      onTap: () {
                        unawaited(
                          context.push(
                            AppRoutes.pokemonDetailPath(
                              id: pokemonList[index].id,
                            ),
                            extra: pokemonList[index],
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
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}
