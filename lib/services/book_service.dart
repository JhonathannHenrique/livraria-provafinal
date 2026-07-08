import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/book.dart';

/// Thrown when the search request fails or returns an unexpected response.
class BookServiceException implements Exception {
  final String message;
  const BookServiceException(this.message);

  @override
  String toString() => message;
}

/// Handles communication with the Open Library public API.
class BookService {
  static const _baseUrl = 'https://openlibrary.org/search.json';
  static const _fields =
      'key,title,author_name,first_publish_year,cover_i,publisher,language';

  final http.Client _client;

  BookService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Book>> search(String query, {int limit = 20}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'q': trimmed,
      'fields': _fields,
      'limit': '$limit',
    });

    http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 15));
    } on SocketException {
      throw const BookServiceException(
          'Sem conexão com a internet. Verifique sua rede e tente novamente.');
    } on HttpException {
      throw const BookServiceException('Falha na comunicação com o servidor.');
    } catch (_) {
      throw const BookServiceException(
          'Não foi possível concluir a busca. Tente novamente.');
    }

    if (response.statusCode != 200) {
      throw BookServiceException(
          'Erro no servidor (código ${response.statusCode}). Tente novamente mais tarde.');
    }

    late final Map<String, dynamic> data;
    try {
      data = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw const BookServiceException('Resposta inválida do servidor.');
    }

    final docs = data['docs'] as List?;
    if (docs == null) return [];

    return docs
        .whereType<Map<String, dynamic>>()
        .map(Book.fromJson)
        .toList();
  }

  void dispose() => _client.close();
}
