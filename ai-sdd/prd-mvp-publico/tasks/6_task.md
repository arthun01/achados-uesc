# Tarefa 6.0: Buscas e Filtros no Mural

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Adicionar inteligência e utilidade ao Mural Principal (Index) construindo uma barra de pesquisa e mecanismos de filtragem por categoria (tags) integrados para acelerar achados específicos.

## Requisitos Atendidos

- RF-003: Busca textual inteligente.
- RF-004: Filtro de Categorias via param.
- RF-005: Organização e refinos.

## Subtarefas

- [ ] 6.1 Criar métodos / scopes (ex: `search_by_query`) no model `Publication` fazendo filtragem textual baseada no `title` e `description` via banco de dados (ILIKE).
- [ ] 6.2 Ampliar o `PublicationsController#index` permitindo injetar parameters como `:query`, `:category`, `:order`.
- [ ] 6.3 Atualizar o HTML de `index.html.erb` adicionando a barra de pesquisa que envolva `form_with(method: :get, data: { turbo_frame: "publications_feed" })`.
- [ ] 6.4 Implementar submissão "on-the-fly": usar Stimulus (ex: `data-action="input->form#submit"`) ou botão de filtro tradicional para executar a busca de forma assíncrona.

## Detalhes de Implementação

- **Referência**: Seção Endpoints.
- **Pontos de atenção**: Como os filtros disparam requests GET de Turbo, garanta que seu layout isole as publicações em um `<turbo-frame id="publications_feed">` para que apenas os resultados pesados reflitam, sem causar stutters gerais na index.

## Critérios de Sucesso

- [ ] Ao digitar "Caderno" na barra e apertar submit, itens não-relacionados devem desaparecer da index deixando apenas match cases.
- [ ] Filtro por Categoria ("Eletrônicos") retorna lista limpa e precisa.
- [ ] Todos os testes novos operam no Verde.

## Testes

### Testes Unitários
- [ ] Testar no Model os Scopes retornando as listas exatas baseadas nos textos e inputs.

### Testes de Integração
- [ ] `PublicationsControllerTest`: Acessar `/` com o param `?query=Caderno` e verificar se renderiza apenas fixtures de `Caderno`.

## Arquivos Relevantes

- `app/models/publication.rb` — Modificado (Scopes).
- `app/controllers/publications_controller.rb` — Modificado (Filtros).
- `app/views/publications/index.html.erb` — Modificado (Turbo Frames & Form).

## Dependências

- Tarefa 3.0: Mural Principal e Tempo Real
