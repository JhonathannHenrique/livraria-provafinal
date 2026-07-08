import 'package:flutter/material.dart';

/// Displays a book cover image with a placeholder fallback.
class BookCover extends StatelessWidget {
  final String? imageUrl;
  final double width;
  final double height;

  const BookCover({
    super.key,
    required this.imageUrl,
    this.width = 56,
    this.height = 80,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8);
    final url = imageUrl;

    if (url == null) {
      return _placeholder(context, radius);
    }

    return ClipRRect(
      borderRadius: radius,
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return SizedBox(
            width: width,
            height: height,
            child: const Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) =>
            _placeholder(context, radius),
      ),
    );
  }

  Widget _placeholder(BuildContext context, BorderRadius radius) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: radius,
      ),
      child: Icon(
        Icons.menu_book_rounded,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        size: width * 0.5,
      ),
    );
  }
}
