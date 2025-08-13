import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: locale.home),
        BottomNavigationBarItem(
          icon: Icon(Icons.trending_up),
          label: locale.trending,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer),
          label: locale.promo,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: locale.notifications,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: locale.profile,
        ),
      ],
    );
  }
}
