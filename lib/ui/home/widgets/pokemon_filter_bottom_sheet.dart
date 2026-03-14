import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pokedex_app/l10n/app_localizations.dart';
import 'package:pokedex_app/ui/home/providers/pokemon_list_provider.dart';
import 'package:pokedex_app/ui/home/widgets/pokemon_type_filter.dart';
import 'package:pokedex_app/ui/widgets/widgets.dart';

Future<void> showPokemonFilterBottomSheet(BuildContext context) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _PokemonFilterBottomSheet(),
  );
}

class _PokemonFilterBottomSheet extends ConsumerStatefulWidget {
  const _PokemonFilterBottomSheet();

  @override
  ConsumerState<_PokemonFilterBottomSheet> createState() =>
      _PokemonFilterBottomSheetState();
}

class _PokemonFilterBottomSheetState
    extends ConsumerState<_PokemonFilterBottomSheet> {
  late Set<String> _pendingTypes;
  late final ValueNotifier<bool> _typeFilterExpanded;

  @override
  void initState() {
    super.initState();
    _pendingTypes = Set.from(ref.read(selectedTypesProvider));
    _typeFilterExpanded = ValueNotifier(true);
  }

  @override
  void dispose() {
    _typeFilterExpanded.dispose();
    super.dispose();
  }

  void _apply() {
    ref.read(selectedTypesProvider.notifier)
      ..clear()
      ..addTypes(_pendingTypes.toList());
    Navigator.of(context).pop();
  }

  void _cancel() => Navigator.of(context).pop();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.78,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _FilterSheetHeader(l10n: l10n, onClose: _cancel),
            Divider(height: 1, color: Colors.grey.shade200),
            Expanded(
              child: PokemonTypeFilter(
                selectedTypes: _pendingTypes,
                expandedNotifier: _typeFilterExpanded,
                onSelectionChanged: (next) =>
                    setState(() => _pendingTypes = next),
              ),
            ),
            Divider(height: 1, color: Colors.grey.shade200),
            _FilterSheetActions(
              l10n: l10n,
              onApply: _apply,
              onCancel: _cancel,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSheetHeader extends StatelessWidget {
  const _FilterSheetHeader({required this.l10n, required this.onClose});

  final AppLocalizations l10n;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 16, 12),
      child: Row(
        children: [
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close),
            color: Colors.black87,
          ),
          Expanded(
            child: Text(
              l10n.homeFilterTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}

class _FilterSheetActions extends StatelessWidget {
  const _FilterSheetActions({
    required this.l10n,
    required this.onApply,
    required this.onCancel,
  });

  final AppLocalizations l10n;
  final VoidCallback onApply;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(text: l10n.homeFilterApply, onPressed: onApply),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: onCancel,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: Colors.grey.shade300),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              l10n.homeFilterCancel,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
