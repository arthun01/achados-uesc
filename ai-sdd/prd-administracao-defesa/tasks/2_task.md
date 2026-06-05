# Tarefa 2.0: Painel de Moderação

## Visão Geral
Criar o dashboard simples do administrador para visualizar todas as publicações ativas no sistema.

## Subtarefas
- [ ] 2.1 Criar a rota de namespace `:admin` em `config/routes.rb` e definir recursos `:publications`, somente `index` e `destroy`.
- [ ] 2.2 Criar `Admin::PublicationsController` herdando de `Admin::ApplicationController`.
- [ ] 2.3 Implementar a action `index` listando as publicações (`Publication.all.order(created_at: :desc)`).
- [ ] 2.4 Criar a view `app/views/admin/publications/index.html.erb` utilizando a base do design corporativo/Tailwind, mas diferenciando (ex: navbar vermelha ou preta para indicar modo Admin).

## Critérios de Sucesso
- Administrador consegue acessar `/admin/publications` e visualizar tabela/grid com as postagens, título, autor (se houver hash) e data de criação.
- View apresenta listagem coesa sem erros visuais.
