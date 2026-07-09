import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/book.dart';

/// Keeps the favorite books in memory and persists them locally so they
/// survive between app runs.
class FavoritesController extends ChangeNotifier {
  static const _storageKey = 'favorite_books';

  final Map<String, Book> _favorites = {};

  List<Book> get favorites => _favorites.values.toList().reversed.toList();

  bool isFavorite(String key) => _favorites.containsKey(key);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) return;

    try {
      final decoded = jsonDecode(raw) as List;
      _favorites
        ..clear()
        ..addEntries(
          decoded
              .whereType<Map<String, dynamic>>()
              .map(Book.fromJson)
              .map((book) => MapEntry(book.key, book)),
        );
      notifyListeners();
    } catch (_) {
      // Ignora dados corrompidos e começa com a lista vazia.
    }
  }

  Future<void> toggle(Book book) async {
    if (_favorites.containsKey(book.key)) {
      _favorites.remove(book.key);
    } else {
      _favorites[book.key] = book;
    }
    notifyListeners();
    await _persist();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _favorites.values.map((book) => book.toJson()).toList(),
    );
    await prefs.setString(_storageKey, encoded);
  }
}
