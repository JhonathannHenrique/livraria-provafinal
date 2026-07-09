# Livraria — App de Busca e Organização de Livros
 
Aplicativo mobile desenvolvido em Flutter que permite pesquisar livros na API pública da
[Open Library](https://openlibrary.org/developers/api), visualizar detalhes de cada obra e
salvar favoritos localmente para consulta posterior, mesmo offline.
 
## Dados acadêmicos
 
- **Curso:** `Analise e Desenvolvimento de Sistemas`
- **Unidade curricular:** `SENAC - Joinville`
- **Professor(a):** `Gabriel Caixeta`
- **Data de entrega:** `08/07/2026`
 
## Integrantes
 
| Nome | GitHub |
| --- | --- |
| `Jhonathan Henrique Geronimo` | `github.com/JhonathannHenrique` |
| `Jonathan Machado Mercurio` | `github.com/Jonathan02M` |
 
## Visão geral do projeto
 
O app tem três telas principais, conectadas por uma barra de navegação inferior e por
navegação em pilha:
 
```
Buscar  ──(toca em um resultado)──▶  Detalhes do livro
Favoritos ──(toca em um item)──▶  Detalhes do livro
```
 
- **Buscar**: campo de busca por título, autor ou palavra-chave, consultando a API da Open
  Library em tempo real.
- **Detalhes**: capa em tamanho maior, título, autores, ano de publicação, editora e idioma.
- **Favoritos**: lista dos livros marcados com o ícone de coração, com persistência local.
 
## Tecnologias utilizadas
 
- **[Flutter](Flutter - Build apps for any screen)** / **[Dart](Dart programming language)** — framework e linguagem
  da aplicação.
- **Material Design 3** (`useMaterial3: true`), com suporte a tema claro e escuro
  (`ThemeMode.system`).
- **[http](https://pub.dev/packages/http)** — requisições HTTP para a API pública da Open
  Library.
- **[shared_preferences](shared_preferences | Flutter package)** — persistência local
  (key-value) da lista de livros favoritos, em formato JSON.
- **Git e GitHub** — versionamento e histórico de contribuição da equipe.
 
## API pública utilizada
 
- **Busca:** `GET https://openlibrary.org/search.json?q=<termo>&fields=...&limit=20`
- Campos consumidos: `key`, `title`, `author_name`, `first_publish_year`, `cover_i`,
  `publisher`, `language`.
- **Capas:** `https://covers.openlibrary.org/b/id/<cover_i>-M.jpg` (lista) e
  `-L.jpg` (detalhes).
- A comunicação trata erros de rede (sem internet, timeout), erros de servidor (status
  diferente de 200) e respostas com JSON inválido, exibindo mensagens de erro amigáveis na
  interface (ver `lib/services/book_service.dart`).
 
## Armazenamento local
 
Os favoritos são persistidos com `shared_preferences`:
 
- A lista de livros favoritos é serializada em JSON e salva sob uma única chave
  (`favorite_books`).
- Ao abrir o app, `FavoritesController.load()` lê e restaura a lista salva.
- Cada favoritar/desfavoritar (`FavoritesController.toggle`) atualiza a interface
  imediatamente e persiste a alteração em seguida.
- Os dados sobrevivem ao fechamento e reabertura do app.
 
Implementação em `lib/services/favorites_controller.dart`.
 
## Funcionalidades principais
 
- Busca de livros por título, autor ou palavra-chave.
- Indicador de carregamento durante a busca.
- Mensagens de feedback para busca sem resultados e para falhas de rede/servidor, com opção
  de tentar novamente.
- Botão para limpar a busca e reiniciar a consulta.
- Tela de detalhes com capa, editora, ano e idioma.
- Favoritar/desfavoritar a partir da busca ou da tela de detalhes.
- Tela de favoritos com remoção por toque no coração ou por deslizar o item (swipe), com opção
  de desfazer via `SnackBar`.
- Persistência local dos favoritos entre execuções do app.
- Navegação organizada por barra de navegação inferior (Buscar / Favoritos) e por pilha de
  telas (Detalhes).
- Suporte a tema claro e escuro (Material 3).
 
## Estrutura do projeto
 
```
lib/
├── main.dart                     # Ponto de entrada, tema e MaterialApp
├── models/
│   └── book.dart                 # Modelo Book (parsing e serialização JSON)
├── services/
│   ├── book_service.dart         # Cliente HTTP da API Open Library
│   └── favorites_controller.dart # Estado e persistência dos favoritos
├── screens/
│   ├── home_shell.dart           # Shell com bottom navigation
│   ├── search_screen.dart        # Tela de busca
│   ├── book_detail_screen.dart   # Tela de detalhes do livro
│   └── favorites_screen.dart     # Tela de favoritos
└── widgets/
    ├── book_cover.dart           # Capa do livro com placeholder/loading
    └── book_list_tile.dart       # Card reutilizado na busca e nos favoritos
```
 
## Como instalar e rodar o app
 
1. Instale o [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone o repositório.
3. Acesse a pasta do projeto:
   ```
   cd livraria
   ```
4. Instale as dependências:
   ```
   flutter pub get
   ```
5. Execute o app:
   ```
   flutter run
   ```
   
## Testes
 
```
flutter analyze
flutter test
```