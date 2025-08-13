import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/filter_sort_bar.dart';
import '../widgets/scroll_list.dart';
import '../widgets/search_app_bar.dart';
import '../pages/notifications_page.dart';
import '../services/local_auth_service.dart';

enum ViewMode { tile, list }

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  ViewMode _viewMode = ViewMode.list;

  String? _searchKeyword;
  String? _sortBy;
  bool _sortAscending = true;

  void _onItemTapped(int index) {
    switch (index) {
      case 0: // Home
        setState(() => _selectedIndex = 0);
        break;
      case 1: // Promo
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Promo page coming soon!')),
        );
        break;
      case 2: // Trending
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Trending page coming soon!')),
        );
        break;
      case 3: // Notifications
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotificationsPage()),
        );
        break;
      case 4: // Profile
        Navigator.pushNamed(context, '/user_profile');
        break;
    }
  }
  
  void _onSearch(String keyword) {
    setState(() {
      _searchKeyword = keyword.isEmpty ? null : keyword;
    });
    // Search will be handled by ScrollList widget
  }

  void _onFilterPressed() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Filter Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favorites Only'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implement favorites filter
              },
            ),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Reset Filters'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _searchKeyword = null;
                  _sortBy = null;
                });
                // Reset filters
              },
            ),
          ],
        ),
      ),
    );
  }

  void _onSortPressed() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Sort Options', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Sort by Title (A-Z)'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _sortBy = 'title';
                  _sortAscending = true;
                });
                // Sort by title A-Z
              },
            ),
            ListTile(
              leading: const Icon(Icons.sort_by_alpha),
              title: const Text('Sort by Title (Z-A)'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _sortBy = 'title';
                  _sortAscending = false;
                });
                // Sort by title Z-A
              },
            ),
            ListTile(
              leading: const Icon(Icons.numbers),
              title: const Text('Sort by ID (Newest)'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _sortBy = 'id';
                  _sortAscending = false;
                });
                // Sort by ID newest
              },
            ),
            ListTile(
              leading: const Icon(Icons.numbers),
              title: const Text('Sort by ID (Oldest)'),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _sortBy = 'id';
                  _sortAscending = true;
                });
                // Sort by ID oldest
              },
            ),
          ],
        ),
      ),
    );
  }

  void _onTileViewPressed() {
    setState(() {
      _viewMode = ViewMode.tile;
    });
  }

  void _onListViewPressed() {
    setState(() {
      _viewMode = ViewMode.list;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchAppBar(onSearch: _onSearch),
      body: Column(
        children: [
          FilterSortBar(
            onFilterPressed: _onFilterPressed,
            onSortPressed: _onSortPressed,
            onTileViewPressed: _onTileViewPressed,
            onListViewPressed: _onListViewPressed,
          ),
          Expanded(child: ScrollList(viewMode: _viewMode)),
        ],
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
