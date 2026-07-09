import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/favorites_controller.dart';
import '../widgets/book_cover.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;
  final FavoritesController favoritesController;

  const BookDetailScreen({
    super.key,
    required this.book,
    required this.favoritesController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          ListenableBuilder(
            listenable: favoritesController,
            builder: (context, _) {
              final isFavorite = favoritesController.isFavorite(book.key);
              return IconButton(
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                tooltip:
                    isFavorite ? 'Remover dos favoritos' : 'Adicionar aos favoritos',
                onPressed: () => favoritesController.toggle(book),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: BookCover(
                imageUrl: book.coverUrlLarge,
                width: 160,
                height: 230,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              book.title,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              book.authorsLabel,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoRow(
                      icon: Icons.calendar_today_outlined,
                      label: 'Ano de publicação',
                      value: book.firstPublishYear?.toString() ?? 'Não informado',
                    ),
                    const Divider(),
                    _InfoRow(
                      icon: Icons.business_outlined,
                      label: 'Editora',
                      value: book.publishers.isNotEmpty
                          ? book.publishers.first
                          : 'Não informado',
                    ),
                    const Divider(),
                    _InfoRow(
                      icon: Icons.language_outlined,
                      label: 'Idioma',
                      value: book.languages.isNotEmpty
                          ? book.languages.first.toUpperCase()
                          : 'Não informado',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                Text(value, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
