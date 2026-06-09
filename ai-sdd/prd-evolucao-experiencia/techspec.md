# Tech Spec - Evolução e Experiência Avançada (Fase 5)

## Resumo Executivo

A Fase 5 refina a plataforma com o uso nativo do Rails para autenticação (`bin/rails generate authentication`), implementa um painel de administração analítico simples (sem dependências pesadas, usando ActiveRecord queries), força a padronização de entrada de dados do usuário trocando campos de texto livre por campos de múltipla escolha para Categoria e Local, e traz os benefícios de Progressive Web App (PWA) habilitando o manifesto nativo do Rails 8 para instalação e navegação offline. Adicionalmente, consolida o layout com o rodapé autoral do desenvolvedor.
- Referência: `prd.md` da Fase 5 e `design.md` correspondente.

## Arquitetura do Sistema

### Visão Geral dos Componentes

- **Módulo de Autenticação (`User`, `Session`, `Current`)**: Novo. Gerado de forma nativa pelo Rails 8, fornecerá as sessões seguras usando cookies assinados. Ocultará a seção `/admin`.
- **`Admin::DashboardsController`**: Novo. Controller responsável por servir a view do painel administrativo agrupando as métricas e estatísticas gerais requeridas.
- **`Publication` (Modelo)**: Modificado. Passará a exigir valores padronizados de localização e categorias em sua validação, além da introdução do controle analítico de status (ativo vs resolvido).
- **Módulo PWA (`app/views/pwa/*`)**: Modificado/Habilitado. Responsável por expor o manifesto instalável (`manifest.json.erb`), configurar o Service Worker e prover a tela de fallback (`offline.html.erb`).

## Design de Implementação

### Modelos de Dados

- **Entidades de Autenticação**:
  - Tabela `users` (`email_address:string`, `password_digest:string`).
  - Tabela `sessions` (`user_id:references`, `ip_address:string`, `user_agent:string`).
- **Modificações em `Publication`**:
  - Nova migração adicionando a coluna `resolved:boolean, default: false` à tabela `publications` para distinguir itens arquivados/resolvidos analiticamente de itens apenas deletados.
  - Inserção de constantes limitadoras no modelo:
    ```ruby
    CATEGORIES = ['Eletrônicos', 'Documentos', 'Material Acadêmico', 'Vestuário', 'Outros'].freeze
    LOCATIONS = ['Pavilhão Jorge Amado', 'Pavilhão Adélia', 'Pavilhão Pedro Calmon', 'Biblioteca Central', 'Restaurante Universitário', 'Guaritas', 'Outros'].freeze
    ```
  - `validates :category, inclusion: { in: CATEGORIES }`
  - `validates :location, inclusion: { in: LOCATIONS }`

### Endpoints / Rotas

| Método | Rota | Controller#Action | Descrição |
|--------|------|-------------------|-----------|
| GET | `/admin` | `admin/dashboards#show` | Acesso ao Painel com métricas (Protegido) |
| GET | `/sessions/new` | `sessions#new` | Formulário de Login gerado |
| POST | `/sessions` | `sessions#create` | Criação de Sessão |
| DELETE | `/sessions` | `sessions#destroy`| Logout do administrador |
| GET | `/up` | `rails/health#show` | Healthcheck (existente) |
| GET | `/service-worker.js` | `pwa#service_worker` | Service worker PWA |
| GET | `/manifest.json` | `pwa#manifest` | Manifesto PWA |

*A rota de administração passará a herdar do controle de sessões do Rails 8, substituindo a regra antiga de HTTP Basic.*

## Abordagem de Testes

### Testes Unitários
- **`PublicationTest`**: 
  - Testar validações de *inclusion* para `category` e `location`. Deve ser inválido criar publicações com locais ou categorias fora da lista constante.
  - Testar default de `resolved: false`.
- **`UserTest` / `SessionTest`**: Validar se o método `has_secure_password` funciona corretamente e rejeita credenciais incorretas (geralmente gerado automaticamente).

### Testes de Integração e E2E
- **Autenticação**:
  - Testar fluxo de Login: `GET /sessions/new` -> `POST /sessions` (Credenciais certas direcionam ao `/admin`, incorretas mostram erro).
  - Testar fluxo de Logout.
- **Admin Security**:
  - Garantir que acessar `/admin` sem sessão redireciona para a página de login.
- **Formulário de Publicação**:
  - Atualizar os system tests para usar `select "Nome do Local", from: "Local onde foi deixado"` ao invés de `fill_in`.
- **Renderização PWA**:
  - Garantir que a rota `GET /manifest.json` responda 200 OK com `theme_color` correto (`#4F46E5`).

## Sequenciamento de Desenvolvimento

### Ordem de Construção

1. **Setup de Autenticação (RF-001, RF-002)**: 
   - Rodar `bin/rails generate authentication`.
   - Substituir HTTP Basic em `Admin::ApplicationController` pela proteção provida pelo `Current.session` e `require_authentication`.
   - Adicionar Seed (`db/seeds.rb`) criando um usuário admin de base para desenvolvimento.
2. **Dashboard (RF-003)**:
   - Gerar migração para `AddResolvedToPublications` (`resolved:boolean`).
   - Implementar `Admin::DashboardsController` e usar a visualização do Paper. As queries usarão `Publication.active.count`, `Publication.where(resolved: true).count`, e `Publication.group(:location).count` etc.
3. **Refatoração do Formulário de Publicação (RF-004, RF-005)**:
   - Adicionar as constantes no model `Publication` e restrições.
   - Atualizar a view `app/views/publications/_form.html.erb` trocando o campo texto por `<%= form.select ... %>`.
   - Corrigir testes quebrados que esperavam preencher campos de texto na criação.
4. **PWA e Rodapé (RF-006 a RF-009)**:
   - Configurar o manifesto em `app/views/pwa/manifest.json.erb` com o theme color `#4F46E5`.
   - Adicionar `offline.html.erb` seguindo o design do Paper.
   - Inserir o rodapé "Desenvolvido por Arthur" no layout principal.

## Monitoramento e Observabilidade

- **Logs**: As sessões contêm tracking implícito de IP Address e User Agent (`sessions.ip_address`), que ajuda na auditoria visual de acesso do administrador. Opcionalmente configurar e expor uma lista de sessões ativas no painel de admin futuramente.

## Considerações Técnicas

### Decisões Principais

| Decisão | Escolha | Justificativa | Alternativas Rejeitadas |
|---------|---------|---------------|------------------------|
| Autenticação | Rails Authentication nativa | Manter o escopo reduzido sem dependências externas e aderir ao Rails 8 default. | Devise (excessivamente complexo para apenas 1 admin) |
| Métricas | Consultas SQL/ActiveRecord On-the-fly | O baixo tráfego atual não justifica banco ou gemas extras. O banco aguenta os groupings. | ElasticSearch, SolidQueue Job de consolidação |
| Componentes de Interface | Formulário Nativo + Tailwind | Integração rápida via ERB. | React ou ViewComponent (Foge do modelo adotado no repo) |

### Arquivos Relevantes e Dependentes

- `db/schema.rb` — Modificado (novas tabelas users, sessions, e coluna resolved em publications)
- `app/controllers/admin/application_controller.rb` — Modificado (troca do `http_basic_authenticate_with`)
- `app/controllers/admin/dashboards_controller.rb` — Novo
- `app/models/publication.rb` — Modificado (Validações constantes)
- `app/views/publications/_form.html.erb` — Modificado (Text fields -> Selects)
- `app/views/layouts/application.html.erb` — Modificado (Inclusão de footer)
- `app/views/pwa/manifest.json.erb` — Modificado (Configuração PWA)
- `app/views/pwa/offline.html.erb` — Novo (Fallback sem internet)
