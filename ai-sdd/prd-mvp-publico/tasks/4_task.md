# Tarefa 4.0: Tela de Detalhes e Link de Gerenciamento

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Apresentar as informações completas do objeto perdido/achado. Identificar visualmente se o usuário lendo a página foi quem criou a publicação, exibindo o banner com o Link de Gerenciamento.

## Requisitos Atendidos

- RF-010: Link de gerenciamento gerado e exposto para o dono (via autoridade por cookie).

## Design de Referência
Ver `ai-sdd/prd-mvp-publico/design.md`. Telas desta task:
- #4 Detalhes e Gerenciamento — Origem: Paper — Ref: `31-0`

## Subtarefas

- [ ] 4.1 Criar a action `show` em `PublicationsController`.
- [ ] 4.2 Desenvolver a view `show.html.erb` aplicando as traduções completas i18n dos status, kind e afins.
- [ ] 4.3 Implementar bloco de lógica condicional (`if @publication.author_token == cookies.signed[:author_token]`) dentro da view para revelar o banner exclusivo do autor.
- [ ] 4.4 Exibir a URL `/manage/:token` em destaque dentro do banner para facilitar cópia (mesmo que a rota `manage` ainda seja testada efetivamente na próxima task).

## Detalhes de Implementação

- **Referência**: Seção "Endpoints / Rotas".
- **Pontos de atenção**: Certifique-se de usar `Rails.application.routes.url_helpers` para construir a rota absoluta de `/manage/TOKEN` instruindo os donos a guardá-la.

## Critérios de Sucesso

- [ ] Clicar no Feed leva o usuário para a view completa daquela Publicação.
- [ ] O banner "Você publicou isso!" e o Link são estritamente ocultados de visitantes comuns, surgindo apenas no navegador de quem assinou o item com seu cookie original.

## Testes

### Testes de Integração
- [ ] `PublicationsControllerTest`: Testar GET na rota `#show` em duas frentes: como visitante comum (sem cookie de posse - confere ausência do link HTML) e como visitante "autor" (injetando cookie no teste - confere exibição do banner).

## Arquivos Relevantes

- `app/controllers/publications_controller.rb` — Modificado (Action show).
- `app/views/publications/show.html.erb` — Novo

## Dependências

- Tarefa 2.0: Criação e Autorização com Cookies
