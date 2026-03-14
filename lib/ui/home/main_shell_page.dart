import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_app/core/widgets/app_bottom_nav.dart';
import 'package:pokedex_app/provider/main_tab_provider.dart';
import 'package:pokedex_app/ui/coming_soon/coming_soon_page.dart';
import 'package:pokedex_app/ui/favorites/favorites_page.dart';
import 'package:pokedex_app/ui/home/pokedex_tab_content.dart';

class MainShellPage extends ConsumerWidget {
  const MainShellPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(mainSelectedTabProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const AppBottomNav(),
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: selectedIndex,
          children: const [
            PokedexTabContent(),
            ComingSoonPage(section: 'regions'),
            FavoritesPage(),
            ComingSoonPage(section: 'profile'),
          ],
        ),
      ),
    );
  }
}
