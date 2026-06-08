# Crunchyroll Clone - Flutter & Supabase 🚀

Este é um aplicativo Mobile/Web desenvolvido em Flutter inspirado na interface da Crunchyroll, focado em fãs de animes e mangás. O projeto foi construído como parte de uma atividade prática em dupla.

## 👥 Desenvolvedores
- **Vinicius Montuani**
- **Thomas Gabriel**

## ✨ Funcionalidades Principais
- **Autenticação de Usuários**: Login e Cadastro integrados com o **Supabase Auth**.
- **Perfil Sincronizado**: Cada usuário tem seu perfil registrado na nuvem via **Triggers SQL**.
- **Catálogo de Animes**: Consumo de animes e episódios dinamicamente vindos de um banco de dados PostgreSQL.
- **Lista de Favoritos**: Funcionalidade de favoritar/salvar animes, gravada em tempo real no Supabase.
- **Design Ultra Premium**:
  - Efeito *Glassmorphism* (Vidro Fosco).
  - Micro-animações em todas as telas (Fade e Slide).
  - *Hero Carousel* na tela de início.
  - Tipografia Moderna (*Google Fonts - Outfit*).
  - Dark Mode elegante com destaque Laranja.

## 🛠️ Tecnologias Utilizadas
- **Frontend**: [Flutter](https://flutter.dev/) & Dart.
- **Backend / Banco de Dados**: [Supabase](https://supabase.com/) (PostgreSQL & Auth).
- **Pacotes UI**: `google_fonts`, `flutter_animate`, `carousel_slider`.

## 🚀 Como Executar o Projeto

1. Clone o repositório.
2. Certifique-se de que o [Flutter](https://docs.flutter.dev/get-started/install) está instalado.
3. Crie um arquivo `.env` na raiz do projeto com as suas credenciais do Supabase:
   ```env
   SUPABASE_URL=https://sua-url.supabase.co
   SUPABASE_ANON_KEY=sua-anon-key-aqui
   ```
4. Baixe as dependências:
   ```bash
   flutter pub get
   ```
5. Rode o projeto:
   ```bash
   flutter run
   ```

## 🗄️ Estrutura do Banco de Dados (Supabase)
O projeto requer as seguintes tabelas no Supabase:
- `profiles` (Gerenciado por trigger após criação no *auth.users*).
- `animes` (Tabela de catálogo).
- `episodes` (Tabela com episódios vinculados aos animes).
- `user_favorites` (Tabela de relacionamento entre usuários e animes salvos).

---
*Feito com 🧡 e Flutter.*
