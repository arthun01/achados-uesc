# Tarefa 3.0: Mural Principal e Tempo Real

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Desenvolver o mural (`index`) do sistema. Configurar o model `Publication` e a view para utilizar Hotwire (Turbo Streams) e receber postagens novas em tempo real.

## Requisitos Atendidos

- RF-001: Mural unificado com publicações Ativas.
- RF-002: Atualizações em tempo real no feed de visitantes.

## Design de Referência
Ver `ai-sdd/prd-mvp-publico/design.md`. Telas desta task:
- #1 Mural Principal — Origem: Paper — Ref: `1-0`

## Subtarefas

- [ ] 3.1 Adicionar callback de turbo (`broadcasts_to ->(pub) { "publications" }, inserts_by: :prepend`) no model `Publication`.
- [ ] 3.2 Implementar a action `index` listando as publicações ativas (`status: "active"`) ordenadas de forma decrescente (`order(created_at: :desc)`).
- [ ] 3.3 Construir a view `index.html.erb` baseada no artboard e aplicar helper `<%= turbo_stream_from "publications" %>`.
- [ ] 3.4 Extrair bloco de layout da postagem isolada num partial `_publication.html.erb` para servir de motor pro Turbo e pro loop inicial.

## Detalhes de Implementação

- **Referência**: Ver "Atualizações em Tempo Real (Hotwire)" em `techspec.md`.

## Critérios de Sucesso

- [ ] Página de índice carrega listando itens.
- [ ] Um item criado no terminal (Rails Console) aparece imediatamente no topo da lista no navegador sem recarregar a página (via ActionCable/SolidCable).
- [ ] Todos os testes passando.

## Testes

### Testes E2E (System)
- [ ] System test `PublicationsFeed`: Acessa a index, usa uma factory/fixture pra gerar em background um item novo, e verifica se a DOM captou a atualização em tela instantaneamente usando assert_text esperado.

## Arquivos Relevantes

- `app/models/publication.rb` — Modificado (Adição de callbacks de broadcast).
- `app/controllers/publications_controller.rb` — Modificado (Action index).
- `app/views/publications/index.html.erb` — Novo
- `app/views/publications/_publication.html.erb` — Novo

## Dependências

- Tarefa 2.0: Criação e Autorização com Cookies
