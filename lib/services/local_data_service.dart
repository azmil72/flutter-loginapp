import 'dart:convert';
import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/item_model.dart';

class LocalDataService {
  static const String _itemsKey = 'cached_items';
  static const String _favoritesKey = 'favorite_items';
  
  static final Random _random = Random();
  
  // Generate sample data
  static List<Item> _generateSampleItems(int count) {
    final List<String> titles = [
      'Paket Elektronik', 'Dokumen Penting', 'Makanan Segar', 'Pakaian',
      'Buku & Majalah', 'Obat-obatan', 'Peralatan Rumah', 'Aksesoris',
      'Barang Antik', 'Produk Digital', 'Alat Tulis', 'Mainan Anak'
    ];
    
    final List<String> descriptions = [
      'Pengiriman cepat dan aman', 'Barang fragile, hati-hati', 
      'Perlu penanganan khusus', 'Standar pengiriman',
      'Dokumen rahasia', 'Urgent delivery', 'Barang berat',
      'Kemasan premium', 'Antique item', 'Digital product'
    ];

    return List.generate(count, (index) {
      return Item(
        id: index + 1,
        title: '${titles[_random.nextInt(titles.length)]} #${index + 1}',
        description: descriptions[_random.nextInt(descriptions.length)],
        pickupLat: -6.2 + (_random.nextDouble() * 0.4),
        pickupLng: 106.8 + (_random.nextDouble() * 0.4),
        deliveryLat: -6.2 + (_random.nextDouble() * 0.4),
        deliveryLng: 106.8 + (_random.nextDouble() * 0.4),
      );
    });
  }

  static Future<List<Item>> getItems({
    int page = 1,
    int limit = 20,
    String? keyword,
    String? sortBy,
    bool ascending = true,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
    
    final prefs = await SharedPreferences.getInstance();
    List<Item> items;
    
    // Get cached items or generate new ones
    final cachedData = prefs.getString(_itemsKey);
    if (cachedData != null) {
      final List<dynamic> jsonList = jsonDecode(cachedData);
      items = jsonList.map((json) => Item.fromJson(json)).toList();
    } else {
      items = _generateSampleItems(100);
      await _cacheItems(items);
    }
    
    // Apply search filter
    if (keyword != null && keyword.isNotEmpty) {
      items = items.where((item) =>
        item.title.toLowerCase().contains(keyword.toLowerCase()) ||
        item.description.toLowerCase().contains(keyword.toLowerCase())
      ).toList();
    }
    
    // Apply sorting
    if (sortBy != null) {
      switch (sortBy) {
        case 'title':
          items.sort((a, b) => ascending 
            ? a.title.compareTo(b.title)
            : b.title.compareTo(a.title));
          break;
        case 'id':
          items.sort((a, b) => ascending 
            ? a.id.compareTo(b.id)
            : b.id.compareTo(a.id));
          break;
      }
    }
    
    // Apply pagination
    final startIndex = (page - 1) * limit;
    final endIndex = startIndex + limit;
    
    if (startIndex >= items.length) return [];
    
    return items.sublist(
      startIndex,
      endIndex > items.length ? items.length : endIndex,
    );
  }

  static Future<void> _cacheItems(List<Item> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = items.map((item) => {
      'id': item.id,
      'title': item.title,
      'description': item.description,
      'pickupLat': item.pickupLat,
      'pickupLng': item.pickupLng,
      'deliveryLat': item.deliveryLat,
      'deliveryLng': item.deliveryLng,
    }).toList();
    
    await prefs.setString(_itemsKey, jsonEncode(jsonList));
  }

  static Future<List<int>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getString(_favoritesKey);
    if (favoritesJson != null) {
      final List<dynamic> favoritesList = jsonDecode(favoritesJson);
      return favoritesList.cast<int>();
    }
    return [];
  }

  static Future<void> toggleFavorite(int itemId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();
    
    if (favorites.contains(itemId)) {
      favorites.remove(itemId);
    } else {
      favorites.add(itemId);
    }
    
    await prefs.setString(_favoritesKey, jsonEncode(favorites));
  }

  static Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_itemsKey);
  }
}