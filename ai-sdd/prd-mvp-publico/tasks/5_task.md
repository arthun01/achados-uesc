# Tarefa 5.0: Resolução Segura e Recuperação de Autoridade

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Permitir que o autor da publicação acesse o ciclo de encerramento dela. Isto abrange poder "recuperar" os cookies (se apagados do celular) via a rota especial de `/manage`, além de efetivar a Exclusão/Conclusão segura sob autenticação passiva.

## Requisitos Atendidos

- RF-010: Rota especial servindo como Fallback.
- RF-011: Botões restritos para a finalização real das postagens.

## Subtarefas

- [ ] 5.1 Criar a rota especial para recuperação do gerenciamento `get '/manage/:token', to: 'publications/resolutions#edit'`.
- [ ] 5.2 Criar o controlador enxuto `Publications::ResolutionsController`.
- [ ] 5.3 Implementar `#edit` da rota `manage` para receber o `token`, salvar de volta no `cookies.permanent.signed[:author_token]` e reencaminhar o usuário limpo.
- [ ] 5.4 Implementar `before_action :authorize_author!` garantindo que a tentativa de resolução possua cookie autenticado igual ao dono.
- [ ] 5.5 Implementar `update` (Muda o enum status de ativo para resolvido) e o `destroy` (Deleta registro do banco).
- [ ] 5.6 Garantir que quando destruído (`destroy`) ou resolvido (`update`), Turbo Streams efetuem um `broadcast_remove_to` na tela de index geral removendo o card da visão pública instantaneamente.

## Detalhes de Implementação

- **Referência**: Seção de Controllers aninhados no PRD/TechSpec. Seguir rigidamente Thin Controllers sem poluir models ou ActionServices inúteis.

## Critérios de Sucesso

- [ ] Acessar `/manage/1234` efetua o set up correto de cookie no browser em uso.
- [ ] Operação destrutiva sem cookie autêntico retorna 403 Forbidden ou redireciona à raiz com erro.
- [ ] Status marcado como resolvido remove a postagem da timeline do mural via broadcasting ativo de cancelamento.

## Testes

### Testes de Integração
- [ ] `ResolutionsControllerTest`: Testar GET `/manage/:token` injetando cookies.
- [ ] Testar acesso de `DELETE` de um atacante visitante sem cookies. Resposta deve ser 403.
- [ ] Testar acesso válido onde destroy é efetivado.

## Arquivos Relevantes

- `app/controllers/publications/resolutions_controller.rb` — Novo
- `config/routes.rb` — Modificado
- `app/models/publication.rb` — Modificado (Turbo broadcast callbacks).

## Dependências

- Tarefa 4.0: Tela de Detalhes e Link de Gerenciamento
