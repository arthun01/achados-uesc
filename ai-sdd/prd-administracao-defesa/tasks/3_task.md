# Tarefa 3.0: Exclusão Forçada e Cascata

## Visão Geral
Conceder ao administrador o poder de clicar em um botão no Painel de Moderação e forçar a exclusão imediata de uma publicação abusiva, com isso o banco de dados deleta todos os comentários atrelados (dependent destroy já ativado na Fase 3) e o mural público remove a publicação via Turbo Streams.

## Subtarefas
- [ ] 3.1 Implementar a action `destroy` no `Admin::PublicationsController`.
- [ ] 3.2 O método deve executar `publication.destroy`.
- [ ] 3.3 Adicionar um botão de "Excluir" em cada linha da view de `Admin::Publications#index`, com alerta nativo de confirmação do Turbo (`data-turbo-confirm="Tem certeza?"`).
- [ ] 3.4 Validar via testes que ao destruir no admin, a página do mural reage ou que ao menos a publicação desaparece do painel com feedback `flash[:notice]`.

## Critérios de Sucesso
- Clicar em excluir remove permanentemente o registro.
- Um redirecionamento local `redirect_to admin_publications_path` ocorre sem erros.
- E2E Test no painel de administração cobrindo a exclusão.
