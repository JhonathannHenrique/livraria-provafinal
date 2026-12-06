# Livraria — App de Busca e Organização de Livros

Aplicativo mobile em Flutter que pesquisa livros na API pública da [Open Library](https://openlibrary.org/developers/api), mostra os detalhes de cada obra e salva favoritos no próprio aparelho para consulta posterior, inclusive sem internet.

Projeto acadêmico: **prova final** de desenvolvimento mobile do curso de Análise e Desenvolvimento de Sistemas.

## Dados acadêmicos

- **Curso:** Análise e Desenvolvimento de Sistemas
- **Instituição:** SENAC Joinville
- **Professor:** Gabriel Caixeta
- **Data de entrega:** 08/07/2026

## Integrantes

| Nome | GitHub |
| --- | --- |
| Jhonathan Henrique Geronimo | [JhonathannHenrique](https://github.com/JhonathannHenrique) |
| Jonathan Machado Mercurio | [Jonathan02M](https://github.com/Jonathan02M) |

## Telas

O app tem duas abas na barra de navegação inferior e uma tela de detalhes aberta por navegação em pilha:

```
Buscar    ──(toca em um resultado)──▶  Detalhes do livro
Favoritos ──(toca em um item)──────▶  Detalhes do livro
```

| Tela | O que faz |
| --- | --- |
| **Buscar** | Campo de busca por título, autor ou palavra-chave. Mostra até 20 resultados com capa, título, autores e ano, e um coração para favoritar |
| **Detalhes** | Capa em tamanho maior, título, autores, ano de publicação, editora e idioma; botão de favoritar na barra superior |
| **Favoritos** | Lista dos livros marcados, do mais recente para o mais antigo. Remove pelo coração ou deslizando o item, com opção de desfazer |

## Funcionalidades

- Busca de livros por título, autor ou palavra-chave, ao confirmar no teclado.
- Indicador de carregamento durante a busca.
- Estados de tela distintos: inicial, carregando, sem resultados, erro e sucesso.
- Mensagens amigáveis para falta de internet, tempo esgotado (15 segundos), erro do servidor e resposta inválida, com botão "Tentar novamente".
- Botão para limpar a busca.
- Favoritar e desfavoritar na busca ou nos detalhes, com a interface atualizada na hora em todas as telas.
- Remoção nos favoritos por toque no coração ou por deslizar (swipe), com "Desfazer" na `SnackBar`.
- Capas carregadas da rede com indicador de progresso e imagem substituta quando não há capa ou a imagem falha.
- Favoritos salvos no aparelho, mantidos ao fechar e reabrir o app.
- Tema claro e escuro conforme o sistema (Material 3).

## Conceitos de Flutter praticados

- **Requisições HTTP** com o pacote `http`, `Uri` com parâmetros de consulta e `timeout`.
- **Tratamento de erros** com exceção própria (`BookServiceException`) para `SocketException`, `HttpException`, status diferente de 200 e JSON inválido.
- **Modelo com serialização JSON** (`Book.fromJson` e `toJson`), reaproveitado para ler a API e para persistir os favoritos.
- **Gerenciamento de estado** com `StatefulWidget`/`setState` na busca e um `ChangeNotifier` (`FavoritesController`) compartilhado entre as telas, ouvido com `ListenableBuilder`.
- **Persistência local** com `shared_preferences`: a lista de favoritos é serializada em JSON e salva na chave `favorite_books`.
- **Navegação** com `NavigationBar` + `IndexedStack` (as abas mantêm o estado) e `Navigator.push` para os detalhes.
- **Widgets reutilizáveis:** `BookCover` e `BookListTile`, usados na busca e nos favoritos.
- **Interações de lista:** `Dismissible` para deslizar e remover, `SnackBarAction` para desfazer.
- **Teste de widget:** verifica que o app abre na busca e navega para os favoritos.

## API utilizada

- **Busca:** `GET https://openlibrary.org/search.json?q=<termo>&fields=key,title,author_name,first_publish_year,cover_i,publisher,language&limit=20`
- **Capas:** `https://covers.openlibrary.org/b/id/<cover_i>-M.jpg` na lista e `-L.jpg` nos detalhes.

Implementação em `lib/services/book_service.dart`.

## Estrutura do projeto

```
lib/
├── main.dart                     # Ponto de entrada, tema claro/escuro e MaterialApp
├── models/
│   └── book.dart                 # Modelo Book (leitura e serialização JSON)
├── services/
│   ├── book_service.dart         # Cliente HTTP da API Open Library
│   └── favorites_controller.dart # Estado e persistência dos favoritos
├── screens/
│   ├── home_shell.dart           # Barra de navegação inferior (Buscar / Favoritos)
│   ├── search_screen.dart        # Tela de busca
│   ├── book_detail_screen.dart   # Tela de detalhes do livro
│   └── favorites_screen.dart     # Tela de favoritos
└── widgets/
    ├── book_cover.dart           # Capa com carregamento e imagem substituta
    └── book_list_tile.dart       # Card reutilizado na busca e nos favoritos
```

## Tecnologias

- [Flutter](https://flutter.dev/) e [Dart](https://dart.dev/) (SDK `^3.12.2`)
- Material Design 3
- [http](https://pub.dev/packages/http) para as requisições
- [shared_preferences](https://pub.dev/packages/shared_preferences) para a persistência local

## Como rodar

1. Instale o [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone o repositório e entre na pasta:
   ```bash
   git clone https://github.com/JhonathannHenrique/livraria-provafinal.git
   cd livraria-provafinal
   ```
3. Instale as dependências:
   ```bash
   flutter pub get
   ```
4. Execute o app num emulador ou aparelho:
   ```bash
   flutter run
   ```

Para a análise estática e os testes:

```bash
flutter analyze
flutter test
```

---

**Autor:** Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)
