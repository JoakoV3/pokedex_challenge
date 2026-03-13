import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pokedex_app/core/utils/formatters.dart';
import 'package:pokedex_app/core/widgets/app_bottom_nav.dart';
import 'package:pokedex_app/domain/models/pokemon.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_type_badge.dart';
import 'package:pokedex_app/ui/pokemon_detail/widgets/pokemon_detail_abilities.dart';
import 'package:pokedex_app/ui/pokemon_detail/widgets/pokemon_detail_header.dart';
import 'package:pokedex_app/ui/pokemon_detail/widgets/pokemon_detail_metric_card.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({
    required this.pokemon,
    super.key,
  });

  final Pokemon pokemon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final formattedNumber = formatPokemonNumber(pokemon.id);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 40,
            children: [
              PokemonDetailHeader(pokemon: pokemon),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      capitalize(pokemon.name),
                      style: const TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.pokemonDetailNumber(formattedNumber),
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: pokemon.types
                          .map((type) => PokemonTypeBadge(type: type))
                          .toList(),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: PokemonDetailMetricCard(
                            label: l10n.pokemonDetailWeightLabel,
                            value: _formatWeight(pokemon, l10n, locale),
                            icon: Icons.scale_outlined,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: PokemonDetailMetricCard(
                            label: l10n.pokemonDetailHeightLabel,
                            value: _formatHeight(pokemon, l10n, locale),
                            icon: Icons.height_rounded,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    PokemonDetailMetricCard(
                      label: l10n.pokemonDetailBaseExperienceLabel,
                      value: _formatBaseExperience(pokemon, l10n),
                      icon: Icons.exposure_plus_1,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.pokemonDetailAbilitiesLabel,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (pokemon.abilities.isEmpty)
                      Text(
                        l10n.pokemonDetailNoData,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else
                      PokemonDetailAbilities(abilities: pokemon.abilities),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(),
    );
  }
}

String _formatWeight(Pokemon pokemon, AppLocalizations l10n, Locale locale) {
  final weight = pokemon.weight;
  if (weight == null) return l10n.pokemonDetailNoData;
  final formatter = NumberFormat.decimalPattern(locale.toLanguageTag());
  final value = formatter.format(weight / 10);
  return l10n.pokemonDetailWeightValue(value);
}

String _formatHeight(Pokemon pokemon, AppLocalizations l10n, Locale locale) {
  final height = pokemon.height;
  if (height == null) return l10n.pokemonDetailNoData;
  final formatter = NumberFormat.decimalPattern(locale.toLanguageTag());
  final value = formatter.format(height / 10);
  return l10n.pokemonDetailHeightValue(value);
}

String _formatBaseExperience(Pokemon pokemon, AppLocalizations l10n) {
  final baseExperience = pokemon.baseExperience;
  if (baseExperience == null) return l10n.pokemonDetailNoData;
  return '$baseExperience';
}
