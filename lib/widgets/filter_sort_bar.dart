import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class FilterSortBar extends StatelessWidget {
  final VoidCallback? onFilterPressed;
  final VoidCallback? onSortPressed;
  final VoidCallback? onTileViewPressed;
  final VoidCallback? onListViewPressed;

  const FilterSortBar({
    super.key,
    this.onFilterPressed,
    this.onSortPressed,
    this.onTileViewPressed,
    this.onListViewPressed,
  });

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            tooltip: locale.filter,
            onPressed:
                onFilterPressed ??
                () => ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Filter tapped'))),
          ),
          IconButton(
            icon: const Icon(Icons.sort),
            tooltip: locale.sort,
            onPressed:
                onSortPressed ??
                () => ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Sort tapped'))),
          ),
          IconButton(
            icon: const Icon(Icons.grid_view),
            tooltip: locale.tileView,
            onPressed:
                onTileViewPressed ??
                () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Tile view tapped')),
                ),
          ),
          IconButton(
            icon: const Icon(Icons.view_list),
            tooltip: locale.listView,
            onPressed:
                onListViewPressed ??
                () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('List view tapped')),
                ),
          ),
        ],
      ),
    );
  }
}
