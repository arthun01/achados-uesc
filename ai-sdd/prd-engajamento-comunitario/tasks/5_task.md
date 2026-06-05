# Tarefa 5.0: Garantia de Qualidade: Testes de Sistema

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Uma vez com todo o sistema implementado em backend, hotwire e controllers JavaScript interativos, devemos amarrar a funcionalidade com os testes de aceitação usando System Tests para assegurar que múltiplas sessões assíncronas do WebSockets conversem sem problemas.

## Requisitos Atendidos

- E2E Validation de todos os requisitos do módulo de Chat.

## Conformidade com Standards

- **AGENTS.md**: "Testes: Minitest + Fixtures". "Dev Container (Docker Compose + PostgreSQL + Selenium)".

## Subtarefas

- [ ] 5.1 Criar System Test usando o driver `:selenium_chrome_headless` via binstub nativo `bin/rails test:system`.
- [ ] 5.2 Implementar método usando `using_session('A')` e `using_session('B')` simultaneamente.
- [ ] 5.3 Simular o Usuário A navegando para o mural e abrindo uma publicação.
- [ ] 5.4 Simular o Usuário B enviando a mensagem "Esta é uma mensagem WebSocket", e validar que aparece imediatamente na sessão A.

## Detalhes de Implementação

- **Referência**: Ver seção de Abordagem de Testes da Spec Técnica.
- **Pontos de atenção**: Como os Testes de Sistema com WebSockets dependem do Solid Cable assíncrono, talvez seja necessário habilitar a configuração adequada para o ambiente de testes (`config.active_job.queue_adapter = :inline` no `environments/test.rb` caso o broadcast use jobs assíncronos no fundo). Minitest faz isso com Capybara.

## Critérios de Sucesso

- [ ] Execução `bin/rails test:system` deve passar sem falhas de timeout em mensagens WebSockets.
- [ ] Nenhuma interferência manual na recarga da página (`visit`) nas verificações de chat.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes E2E (System)
- [ ] Validar a segurança de exclusão também: Verificar se Sessão A tentar deletar mensagem da Sessão B não obtém sucesso (na verdade a Sessão A não deve enxergar o botão "Apagar" na mensagem B).

## Arquivos Relevantes

- `test/system/comments_test.rb` — Novo — Casos completos da funcionalidade.
- `test/application_system_test_case.rb` — Consultado — Driver de testes.

## Dependências

- Tarefa 4.0: Interatividade: Controle de Caracteres — Tudo deve estar perfeitamente pronto e funcionando na GUI para rodarmos System Tests fidedignos.
