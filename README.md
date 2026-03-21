# Desafio Ruby Blog

Aplicação Ruby on Rails criada para o desafio de construir um blog com os livros lidos no ano.

## Objetivo do desafio

Cadastrar e exibir livros com as seguintes informações:

1. Título do livro
2. Autor do livro
3. Nota dada ao livro
4. Descrição do livro

## Stack usada

- Ruby 3.4.8
- Rails 8.1.2
- SQLite (desenvolvimento e testes)

## Funcionalidades implementadas

- CRUD completo de livros:
  - listar
  - cadastrar
  - visualizar
  - editar
  - excluir
- Validações no modelo Livro:
  - título obrigatório
  - autor obrigatório
  - descrição obrigatória
  - nota obrigatória, inteira e entre 0 e 10
- Rota inicial apontando para a listagem de livros

## Rotas principais

- `GET /` -> lista de livros
- `GET /livros` -> lista de livros
- `GET /livros/new` -> formulário de cadastro
- `POST /livros` -> cria livro
- `GET /livros/:id` -> detalhes do livro
- `GET /livros/:id/edit` -> formulário de edição
- `PATCH/PUT /livros/:id` -> atualiza livro
- `DELETE /livros/:id` -> remove livro

## Como rodar o projeto

### 1. Instalar dependências

```bash
bundle install
```

### 2. Criar e migrar banco

```bash
bundle exec rails db:migrate
```

### 3. Iniciar servidor

```bash
bundle exec rails server
```

Abra no navegador:

`http://localhost:3000`

## Rodar testes

```bash
bundle exec rails test
```

## Banco de dados

O projeto usa SQLite por padrão:

- Desenvolvimento: `storage/development.sqlite3`
- Teste: `storage/test.sqlite3`

## Estrutura relevante

- `app/models/livro.rb`: regras e validações
- `app/controllers/livros_controller.rb`: ações do CRUD
- `app/views/livros/`: telas do recurso Livro
- `config/routes.rb`: definição das rotas
