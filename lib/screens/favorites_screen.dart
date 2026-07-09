import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/favorites_controller.dart';
import '../widgets/book_list_tile.dart';
import 'book_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final FavoritesController favoritesController;

  const FavoritesScreen({super.key, required this.favoritesController});

  void _openDetails(BuildContext context, Book book) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookDetailScreen(
          book: book,
          favoritesController: favoritesController,
        ),
      ),
    );
  }

  void _removeWithUndo(BuildContext context, Book book) {
    favoritesController.toggle(book);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('"${book.title}" removido dos favoritos'),
          action: SnackBarAction(
            label: 'Desfazer',
            onPressed: () => favoritesController.toggle(book),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: ListenableBuilder(
        listenable: favoritesController,
        builder: (context, _) {
          final favorites = favoritesController.favorites;

          if (favorites.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 56,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Seus livros favoritos aparecerão aqui.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: favorites.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final book = favorites[index];
              return Dismissible(
                key: ValueKey(book.key),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.delete_outline,
                    color: Theme.of(context).colorScheme.onErrorContainer,
                  ),
                ),
                onDismissed: (_) => _removeWithUndo(context, book),
                child: BookListTile(
                  book: book,
                  isFavorite: true,
                  onTap: () => _openDetails(context, book),
                  onFavoriteToggle: () => _removeWithUndo(context, book),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
