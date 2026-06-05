# Tarefa 1.0: Modelagem de Dados e Identidade

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Estabelecer a fundação de dados do sistema criando o modelo `Comment` para persistir as mensagens do chat, interligá-lo com a tabela de publicações, e construir o motor lógico determinístico `Nameable` que atribuirá o nome anônimo (Comida Baiana/Fauna + Adjetivo) a cada mensagem.

## Requisitos Atendidos

- RF-001: Chat em tempo real em publicações
- RF-002: Identificação de usuários anônimos

## Conformidade com Standards

- **AGENTS.md**: "Lógica de negócio vive nos models com concerns". "Testes: Minitest + Fixtures".

## Subtarefas

- [ ] 1.1 Gerar a migração e o model `Comment`.
- [ ] 1.2 Implementar a relação `belongs_to :publication` e dependência `dependent: :destroy` em `Publication`.
- [ ] 1.3 Criar o arquivo `app/models/concerns/comment/nameable.rb` para gerenciar a lógica de atribuição determinística de nomes usando listas internas e `Zlib.crc32(session_hash + publication_id)`.
- [ ] 1.4 Implementar validações no model (presença e tamanho máximo de 280 caracteres do `content`).

## Detalhes de Implementação

- **Referência**: Ver seções "Modelos de Dados" e "Interfaces Principais" em `techspec.md`.
- **Pontos de atenção**: Certifique-se de que o dicionário de palavras esteja robusto (pelo menos 15 animais/comidas e 15 adjetivos) para minimizar colisões de nomes na mesma postagem.

## Critérios de Sucesso

- [ ] Migração rodando com sucesso.
- [ ] Model de Comentário associado adequadamente a Publicação.
- [ ] Criação de um novo comentário preenche automaticamente o campo `author_name` caso o `session_hash` seja provido.
- [ ] Todos os testes unitários passando.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes Unitários
- [ ] Validar que o comprimento de `content` excedendo 280 gera um erro.
- [ ] Validar que passar o mesmo `session_hash` e mesmo `publication_id` em 2 comentários gera exatamente o mesmo nome.
- [ ] Validar que alterar o `publication_id` gera um nome diferente para a mesma sessão.

## Arquivos Relevantes

- `db/migrate/..._create_comments.rb` — Novo — Tabela de comentários.
- `app/models/comment.rb` — Novo — Regras de negócio da mensagem.
- `app/models/concerns/comment/nameable.rb` — Novo — Gerador de Nomes.
- `app/models/publication.rb` — Modificado — Relação `has_many`.
- `test/models/comment_test.rb` — Novo — Testes unitários.

## Dependências

— (Nenhuma)
