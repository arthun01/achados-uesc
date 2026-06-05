# Tarefa 1.0: Rota de Administração Oculta

## Visão Geral
Precisamos proteger a interface de administração usando autenticação simples (HTTP Basic Auth) provida nativamente pelo Rails, sem necessidade de construir sistemas complexos de sessão como o Devise. Apenas quem souber o usuário e senha (configurados por credenciais) terá acesso.

## Subtarefas
- [ ] 1.1 Configurar credenciais no ambiente de testes/desenvolvimento via `rails credentials:edit` (ou injetar via ENV/Rails credentials padrão `admin_username` e `admin_password`).
- [ ] 1.2 Criar um `Admin::ApplicationController` que herda de `ApplicationController`.
- [ ] 1.3 Adicionar callback `before_action :authenticate` que implementa `authenticate_or_request_with_http_basic` no `Admin::ApplicationController`.
- [ ] 1.4 Adicionar um teste funcional confirmando que o acesso sem Basic Auth retorna `401 Unauthorized` e com Basic Auth retorna `200 OK`.

## Critérios de Sucesso
- A rota `/admin` e derivados não pode ser acessada sem credenciais.
- Nenhum formulário visual de login existe no banco de dados (fricção e arquitetura reduzidas).
