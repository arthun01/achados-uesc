# Tarefa 2.0: Criação e Autorização com Cookies

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Visão Geral

Implementar as telas de "Reportar Achado" e "Reportar Perdido", incluindo o controlador para processá-las e a lógica vital de segurança de injetar/recuperar o `author_token` via `cookies.signed` para autoridade sem usuário.

## Requisitos Atendidos

- RF-006: Formulário de dados.
- RF-008: Aviso de segurança e checkbox.
- RF-009: Guarda de token local de autoridade no cookie assinado.

## Design de Referência
Ver `ai-sdd/prd-mvp-publico/design.md`. Telas desta task:
- #2 Reportar Achado — Origem: Paper — Ref: `1B-0`
- #3 Reportar Perdido — Origem: Paper — Ref: `2B-0`

## Subtarefas

- [ ] 2.1 Criar o `PublicationsController` com as actions `new` e `create`.
- [ ] 2.2 Implementar método privado no controller para injetar `cookies.permanent.signed[:author_token]` = SecureRandom.uuid (caso já não exista no navegador atual).
- [ ] 2.3 Criar as views de formulário correspondentes aos design boards criados (adaptando visual entre "Perdido" vs "Achado").
- [ ] 2.4 Inserir checkbox mandatório do alerta de segurança na UI (RF-008).

## Detalhes de Implementação

- **Referência**: Ver seções "Visão Geral dos Componentes" e "Endpoints / Rotas" no `techspec.md`.
- **Pontos de atenção**: O formulário usa Multipart/form-data. Adicionar limitação `<input accept="image/*" ...>` no front-end para evitar aborrecimento, mas focar os testes na validação em nível backend da task 1.

## Critérios de Sucesso

- [ ] Ao enviar o formulário com dados corretos, um novo registro de `Publication` é salvo no banco com o token populado.
- [ ] O `cookies.signed[:author_token]` é gravado corretamente no navegador caso o usuário não tenha um.
- [ ] Formulário recusa envio no front (ou back) caso o aviso não seja checkado.
- [ ] Todos os testes passando.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes de Integração
- [ ] `PublicationsControllerTest`: Testar action `create` confirmando persistência e confirmando injeção correta do cookie.

### Testes E2E
- [ ] System test comprovando fluxo: Usuário abre formulário -> Clica ignorando aviso -> É barrado. Marca aviso -> Adiciona foto -> Publica.

## Arquivos Relevantes

- `app/controllers/publications_controller.rb` — Novo
- `app/views/publications/new.html.erb` — Novo
- `app/views/publications/_form.html.erb` — Novo
- `config/routes.rb` — Modificado

## Dependências

- Tarefa 1.0: Configuração da Base e Modelagem de Dados
