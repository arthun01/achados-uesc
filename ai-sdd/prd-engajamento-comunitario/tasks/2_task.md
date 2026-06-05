# Tarefa 2.0: Backend: Controller e Rate Limiting

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Construção do controlador para gerenciar as rotas de criação e destruição dos comentários. Inclui a injeção do gerenciamento de identidade global na sessão do ApplicationController e a implementação do Rate Limiting nativo do Rails 8.

## Requisitos Atendidos

- RF-004: Restrições de volume de envio (Rate Limiting)
- RF-005: Restrição de exclusão de comentário

## Conformidade com Standards

- **AGENTS.md**: "Controllers: Thin. Apenas 7 ações REST".

## Subtarefas

- [x] 2.1 Modificar `ApplicationController` para instanciar/garantir o `session[:commenter_token] ||= SecureRandom.uuid`.
- [x] 2.2 Gerar rotas encadeadas (`nested routes`) para os comentários (`resources :comments, only: [:create, :destroy]`) dentro de `publications`.
- [x] 2.3 Implementar o `CommentsController#create` instanciando o modelo, passando o hash do `session[:commenter_token]` e respondendo via Turbo Stream (ainda sem UI complexa, focado na persistência).
- [x] 2.4 Aplicar o limitador de chamadas na ação de create: `rate_limit to: 5, within: 1.minute, by: -> { session[:commenter_token] }`.
- [x] 2.5 Implementar `CommentsController#destroy` com a validação rigorosa de `session_hash`.

## Detalhes de Implementação

- **Referência**: Ver seção "Endpoints / Rotas" e "Design de Implementação" em `techspec.md`.
- **Pontos de atenção**: Ao realizar exclusões e criações que não passarem pelas validações (ex: Rate limit), deve-se garantir que o status code adequado é devolvido (como 429 para rate limit, 422 Unprocessable Entity para model não salvo e 403 Forbidden para tentativa de exclusão sem permissão).

## Critérios de Sucesso

- [x] Chamadas POST que excedam 5 requisições por minuto recebem erro do Rate Limiter.
- [x] Requisições DELETE efetuadas com um navegador diferente (sem a sessão correspondente) sofrem bloqueio 403/404.
- [x] Todos os testes passando.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes de Integração
- [x] Criação bem-sucedida de um comentário salva a `session_hash` de acordo com a sessão.
- [x] Bater no endpoint de CREATE 6 vezes no mesmo teste deve render erro do Limitador (Too Many Requests).
- [x] Tentar chamar DELETE com uma `ActionDispatch::IntegrationTest` diferente não exclui o registro.

## Arquivos Relevantes

- `config/routes.rb` — Modificado — Declaração das rotas aninhadas.
- `app/controllers/application_controller.rb` — Modificado — Injeção do `commenter_token`.
- `app/controllers/comments_controller.rb` — Novo — Controlador de interação.
- `test/controllers/comments_controller_test.rb` — Novo — Testes de requisições.

## Dependências

- Tarefa 1.0: Modelagem de Dados e Identidade — Requer o modelo existente para ser manipulado.
