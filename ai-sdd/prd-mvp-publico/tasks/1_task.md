# Tarefa 1.0: Configuração da Base e Modelagem de Dados

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Estabelecer a fundação do banco de dados criando o modelo principal `Publication`, configurando ActiveStorage para os anexos e garantindo validação em nível de model (impedindo uploads acima de 6MB).

## Requisitos Atendidos

- RF-006: Dados indispensáveis e estrutura do registro.
- RF-007: Barrar processamento/criação de imagens > 6MB.

## Conformidade com Standards

- **AGENTS.md**: Utiliza `Minitest` para as suítes e garante testes abrangentes sobre lógica de domínio nos Models em vez de serviços delegados.

## Subtarefas

- [ ] 1.1 Gerar a migration e o model `Publication` com os campos `title`, `description`, `location`, enums `kind` e `status`, `category` e `author_token`.
- [ ] 1.2 Configurar a associação `has_one_attached :image`.
- [ ] 1.3 Implementar a validação customizada para rejeitar imagens que excedam 6MB.
- [ ] 1.4 Implementar validações de presença para atributos básicos e exigir imagem se o `kind` for "found".

## Detalhes de Implementação

- **Referência**: Ver seção "Modelos de Dados" em `techspec.md`.

## Critérios de Sucesso

- [ ] Model `Publication` pode ser instanciado via console ou teste com anexo válido.
- [ ] Anexos maiores que 6MB resultam em falha de validação (`errors[:image]`).
- [ ] Todos os testes passando.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes Unitários
- [ ] `PublicationTest`: Testar validação de campos vazios, validação do enum, dependência condicional de imagem e estouro de limite de 6MB no anexo.

## Arquivos Relevantes

- `db/migrate/..._create_publications.rb` — Novo — Migration da tabela principal.
- `app/models/publication.rb` — Novo — Model base.
- `test/models/publication_test.rb` — Novo — Testes de unidade.

## Dependências
—
