import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';





class SelectionCityScreen extends StatelessWidget {
  const SelectionCityScreen({
    super.key,
    this.onSelected,
  });

  final ValueChanged<String>? onSelected;

  static const List<String> _citys = [
    'Popayán',
    'Cali',
    'Bogota',
    'Medellín',
    'Barranquilla',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Autocomplete<String>(
      optionsBuilder: (TextEditingValue value) {
        final query = value.text.trim().toLowerCase();

        if (query.isEmpty) {
          return const Iterable<String>.empty();
        }

        return _citys.where(
          (city) => city.toLowerCase().contains(query),
        );
      },
      onSelected: onSelected,
      fieldViewBuilder: (
        context,
        textEditingController,
        focusNode,
        onFieldSubmitted,
      ) {
        return TextField(
          controller: textEditingController,
          focusNode: focusNode,
          decoration: InputDecoration(
            labelText: l10n.searchPlace,
            prefixIcon: const Icon(Icons.search),
            border: const OutlineInputBorder(),
          ),
        );
      },
    );
  }
}