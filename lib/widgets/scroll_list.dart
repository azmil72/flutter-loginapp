import 'package:flutter/material.dart';
import '../pages/dashboard_page.dart';
import '../pages/item_detail_page.dart';
import '../model/item_model.dart';
import '../services/local_data_service.dart';
import 'package:latlong2/latlong.dart';

class ScrollList extends StatefulWidget {
  final ViewMode viewMode;
  const ScrollList({super.key, required this.viewMode});
  @override
  State<ScrollList> createState() => _ScrollListState();
}

class _ScrollListState extends State<ScrollList> {
  final List<Item> _items = [];
  final ScrollController _controller = ScrollController();
  final Set<int> _favoriteIds = {};
  bool _isLoading = false;
  bool _showBackToTop = false;
  int _currentPage = 1;
  bool _hasMoreData = true;
  String? _searchKeyword;
  String? _sortBy;
  bool _sortAscending = true;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_scrollListener);
    _loadItems();
    _loadFavorites();
  }

  Future<void> _loadItems({bool refresh = false}) async {
    if (_isLoading) return;
    
    setState(() => _isLoading = true);
    
    try {
      if (refresh) {
        _currentPage = 1;
        _items.clear();
        _hasMoreData = true;
      }
      
      final newItems = await LocalDataService.getItems(
        page: _currentPage,
        keyword: _searchKeyword,
        sortBy: _sortBy,
        ascending: _sortAscending,
      );
      
      setState(() {
        if (refresh) {
          _items.clear();
        }
        _items.addAll(newItems);
        _hasMoreData = newItems.length == 20;
        _currentPage++;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading items: $e')),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }
  
  Future<void> _loadFavorites() async {
    final favorites = await LocalDataService.getFavoriteIds();
    setState(() {
      _favoriteIds.clear();
      _favoriteIds.addAll(favorites);
    });
  }
  


  void _scrollListener() {
    final offset = _controller.offset;
    final show = offset > 300;
    if (show != _showBackToTop) {
      setState(() {
        _showBackToTop = show;
      });
    }

    if (_controller.position.pixels >=
            _controller.position.maxScrollExtent - 200 &&
        !_isLoading) {
      _loadMoreItems();
    }
  }

  Future<void> _loadMoreItems() async {
    if (_hasMoreData && !_isLoading) {
      await _loadItems();
    }
  }

  void _scrollToTop() {
    _controller.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  void _openItemDetail(BuildContext context, Item item) {
    final pickup = LatLng(item.pickupLat, item.pickupLng);
    final delivery = LatLng(item.deliveryLat, item.deliveryLng);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ItemDetailPage(
          title: item.title,
          pickupLocation: pickup,
          deliveryLocation: delivery,
        ),
      ),
    );
  }
  
  Future<void> _toggleFavorite(Item item) async {
    await LocalDataService.toggleFavorite(item.id);
    setState(() {
      if (_favoriteIds.contains(item.id)) {
        _favoriteIds.remove(item.id);
      } else {
        _favoriteIds.add(item.id);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildOverlayButton() {
    return Positioned(
      bottom: 16,
      right: 16,
      child: AnimatedOpacity(
        opacity: _showBackToTop ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: FloatingActionButton(
          mini: true,
          backgroundColor: Colors.blue,
          onPressed: _scrollToTop,
          child: const Icon(Icons.arrow_upward),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget listView;

    if (widget.viewMode == ViewMode.tile) {
      listView = GridView.builder(
        controller: _controller,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 4 / 3,
        ),
        itemCount: _items.length + 1,
        itemBuilder: (context, index) {
          if (index == _items.length) {
            return _isLoading
                ? const Center(child: CircularProgressIndicator())
                : const SizedBox.shrink();
          }
          return GestureDetector(
            onTap: () => _openItemDetail(context, _items[index]),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            _items[index].title,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            _favoriteIds.contains(_items[index].id)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: Colors.red,
                            size: 20,
                          ),
                          onPressed: () => _toggleFavorite(_items[index]),
                        ),
                      ],
                    ),
                    Expanded(
                      child: Text(
                        _items[index].description,
                        style: const TextStyle(fontSize: 12),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    } else {
      listView = ListView.separated(
        controller: _controller,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _items.length + 1,
        separatorBuilder: (_, __) => const Divider(height: 8),
        itemBuilder: (context, index) {
          if (index == _items.length) {
            return _isLoading
                ? const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : const SizedBox.shrink();
          }
          return Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              onTap: () => _openItemDetail(context, _items[index]),
              leading: CircleAvatar(child: Text('${_items[index].id}')),
              title: Text(_items[index].title),
              subtitle: Text(_items[index].description),
              trailing: IconButton(
                icon: Icon(
                  _favoriteIds.contains(_items[index].id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
                onPressed: () => _toggleFavorite(_items[index]),
              ),
            ),
          );
        },
      );
    }

    return Stack(
      children: [listView, if (_showBackToTop) _buildOverlayButton()],
    );
  }
}
