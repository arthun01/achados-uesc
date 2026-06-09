# Tarefa 3.0: Refatoração de Formulário e Selects

**Objetivo**: Atualizar a criação de publicações para usar campos pré-definidos ao invés de texto livre.

**Requisitos**:
- Em `app/models/publication.rb`: declarar `CATEGORIES` e `LOCATIONS`. Adicionar validações de `inclusion` para `category` e `location`.
- Alterar a view do formulário (`app/views/publications/_form.html.erb`) transformando os campos de Categoria e Local em `<%= form.select ... %>`.
- Atualizar os testes (System tests e Controllers tests) que criam publicações para submeter valores através de `select` ao invés de inserção de texto (`fill_in`).

**Arquivos previstos**:
- `app/models/publication.rb`
- `app/views/publications/_form.html.erb`
- `test/system/publications_test.rb` 
- `test/controllers/publications_controller_test.rb`

**Critérios de Aceite**:
- O formulário web apresenta tags `select` nativas, limitando a escolha do usuário.
- O modelo proíbe a criação de publicações com valores arbitrários (retornando erro de validação).
- Todos os testes antigos de criação de itens e validações passam corretamente após as mudanças.
