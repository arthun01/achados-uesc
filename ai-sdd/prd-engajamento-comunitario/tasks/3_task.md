# Tarefa 3.0: UI e Tempo Real: Turbo Streams

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Design de Referência
Ver `ai-sdd/prd-engajamento-comunitario/design.md`. Telas desta task:
- #1 Detalhes com Chat — Origem: Paper — Ref: `PC-0`
- #2 Detalhes com Chat — Origem: Paper — Ref: `RG-0`

## Visão Geral

Integração do frontend ao motor assíncrono ActionCable via Hotwire. Construção da interface com o visual alinhado ao Paper, envio via AJAX por trás dos panos, e recebimento WebSocket para auto-atualização de múltiplos navegadores no mural de publicações.

## Requisitos Atendidos

- RF-001: Chat em tempo real em publicações
- RF-006: Feedback visual da autoria (botão Apagar ou tag "Autor")

## Conformidade com Standards

- **AGENTS.md**: "Hotwire (Turbo + Stimulus), Tailwind CSS, Importmap". Sem JS inline e sem React/Vue.

## Subtarefas

- [ ] 3.1 Adicionar `<%= turbo_stream_from @publication, :comments %>` no show de Publication e criar o contêiner vazio.
- [ ] 3.2 Modificar o model `Comment` para emitir o broadcast automático via Turbo: `broadcasts_to :publication, inserts_by: :append`.
- [ ] 3.3 Desenhar a parcial `_comment.html.erb` utilizando a base Tailwind do Paper, incorporando a tag de exclusão que deve vir nativamente com classe CSS de display hidden atrelada à sessão.
- [ ] 3.4 Injetar uma tag `<meta name="current-session-hash">` global ou em um atributo de contêiner e adicionar CSS base para exibir o botão Apagar apenas quando a meta tag bater com o dono do post.
- [ ] 3.5 Desenhar o form na base (`app/views/comments/_form.html.erb`) no estilo visual do design Paper.

## Detalhes de Implementação

- **Referência**: Ver seção "Arquitetura do Sistema" no techspec.
- **Pontos de atenção**: O formulário precisa limpar o input automaticamente após o submit ser bem sucedido. Isso pode ser feito usando `turbo:submit-end` ou um pequeno Stimulus controller de form reset, caso o Hotwire padrão precise de suporte extra. O "Apagar" do comentário não fará reloads via botão nativo `button_to`.

## Critérios de Sucesso

- [ ] Parciais sendo listadas na abertura de uma publicação.
- [ ] O envio do formulário anexa na tela a mensagem, mantendo foco sem piscar (zero refresh de página).
- [ ] Botão de "Apagar" fica invisível em comentários que eu não criei.
- [ ] Layout perfeitamente igual (mobile/desktop) em estrutura comparado ao Paper de referência.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes de Integração
- [ ] `Comment.create` deve acionar a enfileiramento de ActiveJob para o Broadcast de atualização do Turbo Stream.

## Arquivos Relevantes

- `app/views/publications/show.html.erb` — Modificado — Contêiner de Chat.
- `app/views/comments/_comment.html.erb` — Novo — Visão do comentário unificado.
- `app/views/comments/_form.html.erb` — Novo — Caixa de input.
- `app/views/layouts/application.html.erb` — Modificado — Meta Tag Global se necessário.
- `app/models/comment.rb` — Modificado — Callbacks Turbo.

## Dependências

- Tarefa 2.0: Backend: Controller e Rate Limiting — Controller rodando é necessário para validar formulários.
