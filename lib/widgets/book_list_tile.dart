import 'package:flutter/material.dart';

import '../models/book.dart';
import 'book_cover.dart';

/// A card row showing a book's cover, title and author/year, with a favorite
/// toggle. Reused by the search results list and the favorites list.
class BookListTile extends StatelessWidget {
  final Book book;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const BookListTile({
    super.key,
    required this.book,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: BookCover(imageUrl: book.coverUrlMedium),
        title: Text(book.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          '${book.authorsLabel}'
          '${book.firstPublishYear != null ? ' · ${book.firstPublishYear}' : ''}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: isFavorite ? Theme.of(context).colorScheme.primary : null,
          tooltip: isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
          onPressed: onFavoriteToggle,
        ),
        onTap: onTap,
      ),
    );
  }
}
