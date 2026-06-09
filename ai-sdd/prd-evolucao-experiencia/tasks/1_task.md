# Tarefa 1.0: Setup de Autenticação e Rotas

**Objetivo**: Implementar o sistema de autenticação nativo do Rails 8 para o painel de administração.

**Requisitos**:
- Gerar o modulo de autenticação: `bin/rails generate authentication` (isso criará `User`, `Session`, etc.).
- Modificar o `Admin::ApplicationController` para herdar da base gerada e usar o `require_authentication` ao invés de HTTP Basic Auth.
- Atualizar rotas para acomodar a criação de sessão (geradas no root ou no namespace admin).
- Adicionar um seed básico (`db/seeds.rb`) gerando o usuário admin inicial (`admin@uesc.br`).

**Arquivos previstos**:
- Migrações de `users` e `sessions`.
- `app/models/user.rb`, `app/models/session.rb`
- `app/controllers/sessions_controller.rb`
- `app/controllers/admin/application_controller.rb`
- `db/seeds.rb`
- `test/controllers/sessions_controller_test.rb`

**Critérios de Aceite**:
- Acesso à rota `/admin` sem sessão redireciona para a página de login.
- O login com as credenciais criadas via Seed permite acesso ao painel.
- O linter (`bin/rubocop -a`) e a suite de testes (`bin/rails test`) rodam com sucesso.
