import 'package:flutter/material.dart';

import '../models/book.dart';
import '../services/book_service.dart';
import '../widgets/book_cover.dart';
import 'book_detail_screen.dart';

enum _SearchStatus { idle, loading, success, empty, error }

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _bookService = BookService();

  _SearchStatus _status = _SearchStatus.idle;
  List<Book> _results = [];
  String _errorMessage = '';

  Future<void> _search(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _status = _SearchStatus.idle;
        _results = [];
      });
      return;
    }

    setState(() => _status = _SearchStatus.loading);

    try {
      final books = await _bookService.search(trimmed);
      if (!mounted) return;
      setState(() {
        _results = books;
        _status = books.isEmpty ? _SearchStatus.empty : _SearchStatus.success;
      });
    } on BookServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _status = _SearchStatus.error;
        _errorMessage = e.message;
      });
    }
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _status = _SearchStatus.idle;
      _results = [];
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _bookService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar livros')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Título, autor ou palavra-chave',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: _clearSearch,
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: _search,
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_status) {
      case _SearchStatus.idle:
        return _MessageView(
          icon: Icons.auto_stories_outlined,
          message: 'Busque por título, autor ou palavra-chave para começar.',
        );
      case _SearchStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case _SearchStatus.empty:
        return _MessageView(
          icon: Icons.search_off_outlined,
          message: 'Nenhum livro encontrado para essa busca.',
        );
      case _SearchStatus.error:
        return _MessageView(
          icon: Icons.error_outline,
          message: _errorMessage,
          actionLabel: 'Tentar novamente',
          onAction: () => _search(_controller.text),
        );
      case _SearchStatus.success:
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _results.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final book = _results[index];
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
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => BookDetailScreen(book: book)),
                ),
              ),
            );
          },
        );
    }
  }
}

class _MessageView extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _MessageView({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
