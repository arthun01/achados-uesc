# Tech Spec - MVP Público

## Resumo Executivo

O MVP do Achados UESC foca na experiência essencial de publicar e visualizar itens achados e perdidos com "fricção zero" (sem criação de contas de usuário). Para isso, implementamos um sistema de autorização baseado em **Cookies Assinados** (tokens salvos localmente) e Links de Gerenciamento.

A arquitetura usa Hotwire (Turbo e Stimulus) sobre Rails 8.1 para prover atualizações de mural em tempo real sem complexidade de frontend SPA. O processamento de imagens (até 6MB) será via ActiveStorage, validado de forma estrita no backend e frontend.

## Design de Referência

Conforme aprovado no passo anterior de Design em Paper, esta implementação deve guiar-se pelas seguintes telas (documentadas em `ai-sdd/prd-mvp-publico/design.md`):

| # | Tela | Breakpoint | Origem | Referência |
|---|------|-----------|--------|-----------|
| 1 | Mural Principal | mobile | Paper | `1-0` — `mvp-publico / Mural (Index) / mobile` |
| 2 | Reportar Achado | mobile | Paper | `1B-0` — `mvp-publico / Reportar Achado (Form) / mobile` |
| 3 | Reportar Perdido | mobile | Paper | `2B-0` — `mvp-publico / Reportar Perdido (Form) / mobile` |
| 4 | Detalhes e Gerenciamento | mobile | Paper | `31-0` — `mvp-publico / Detalhes e Gerenciamento (Show) / mobile` |

## Arquitetura do Sistema

### Visão Geral dos Componentes

- **`Publication` (Model)**: Coração do sistema. Guarda os dados descritivos, a imagem anexada via ActiveStorage e as lógicas de validação (ex: 6MB max e campos obrigatórios baseados no enum `kind`). Emite Turbo Streams em `after_create_commit`.
- **`PublicationsController` (Controller)**: Thin controller responsável por carregar o Feed (mural principal) e gerenciar a submissão dos formulários (Achado/Perdido). Injeta o `author_token` via cookie na nova publicação.
- **`Publications::ResolutionsController` (Controller)**: Restrito a alterações destrutivas/finais. Verifica se a requisição provém de um portador do cookie assinado correspondente ao autor ou acessando via um parâmetro especial na URL (o Link de Gerenciamento).
- **ActiveStorage (Storage)**: Processa e serve as imagens associadas às publicações.

## Design de Implementação

### Modelos de Dados

**`Publication`**
```ruby
# Tabela: publications
# - title: string, null: false
# - description: text
# - location: string
# - kind: integer, null: false, default: 0 (enum: { lost: 0, found: 1 })
# - status: integer, null: false, default: 0 (enum: { active: 0, resolved: 1 })
# - category: string (Eletrônicos, Documentos, Roupas, etc)
# - author_token: string, null: false
#
# Associações:
# - has_one_attached :image
#
# Índices:
# - [:status, :created_at] (Para otimizar o mural default)
# - [:author_token] (Para acessar o Link de Gerenciamento rápido)
```

**Validações Customizadas:**
```ruby
validate :image_size_limit

private
def image_size_limit
  if image.attached? && image.blob.byte_size > 6.megabytes
    errors.add(:image, :too_large, max_size: "6MB")
  end
end
```

**Callbacks Turbo:**
```ruby
broadcasts_to ->(publication) { "publications" }, inserts_by: :prepend
```

### Endpoints / Rotas

| Método | Rota | Controller#Action | Descrição |
|--------|------|-------------------|-----------|
| GET | `/` | `publications#index` | Mural principal (RF-001, RF-002, RF-003, RF-004) |
| GET | `/publications/new` | `publications#new` | Formulário para reportar item (RF-006, RF-008) |
| POST | `/publications` | `publications#create` | Salva o item e injeta o `author_token` no cookie (RF-009) |
| GET | `/publications/:id` | `publications#show` | Detalhes do item (RF-010) |
| GET | `/manage/:token` | `publications::resolutions#edit` | Restaura a autoridade do cookie e redireciona (RF-010) |
| DELETE | `/publications/:id/resolution`| `publications::resolutions#destroy` | Exclui postagem (autorizado pelo cookie) (RF-011) |
| PATCH | `/publications/:id/resolution`| `publications::resolutions#update` | Marca como resolvido (autorizado pelo cookie) (RF-011) |

## Abordagem de Testes

### Testes Unitários (Minitest)
- **`PublicationTest`**: 
  - Validar rejeição de imagem com > 6MB (usando um stub no `byte_size`).
  - Validar a presença obrigatória de `image` quando `kind == :found`.
  - Garantir o enum correto de `status` e `kind`.

### Testes de Integração
- **`PublicationsControllerTest`**:
  - Testar `POST #create`: Assegurar que um novo `SecureRandom.uuid` foi setado no `cookies.signed[:author_token]` caso seja um usuário virgem.
  - Testar `POST #create`: Assegurar que caso já exista um cookie, a nova publicação aproveite o token atual (RF-009).

- **`Publications::ResolutionsControllerTest`**:
  - Testar `DELETE #destroy`: Falhar com HTTP 403 se requisição ocorrer sem cookie ou com cookie inválido (autor diferente).
  - Testar `GET #edit` da rota de `/manage/:token`: Garantir que o cookie é redefinido corretamente no navegador do visitante usando o param.

### Testes E2E (System Tests via Selenium)
- **Fluxo Happy Path**: Visitante Acessa o Mural -> Clica "Achei" -> Preenche forms + marca checkbox -> Publica -> É redirecionado para `Show` -> Confere link de "manage" (RF-006 ao RF-010).
- **Atualização Dinâmica**: Abrir duas sessões do Capybara simultâneas (Janela 1, Janela 2). Publicar item na Janela 1 e esperar o elemento Turbo Frame aparecer na Janela 2 automaticamente (RF-002).

## Sequenciamento de Desenvolvimento

### Ordem de Construção

1. **Model `Publication` e Migrações (ActiveStorage + UUID gen):** Estabelecer a tabela do banco, enum, ActiveStorage e validações (RF-006, RF-007).
2. **Setup do Controller Principal + Autenticação por Cookie:** Lógica de injeção e leitura do `author_token` assinado (`PublicationsController`) (RF-009).
3. **Frontend (Index e Views):** Montar as views baseadas nos Artboards do Paper, i18n dos forms, Turbo Streams configurados (RF-001, RF-002).
4. **Gerenciamento e Destruição:** Rota especial `/manage/:token` e o `ResolutionsController` garantindo autorização correta (RF-010, RF-011).
5. **Busca e Filtros:** Incrementar a index com escopos de pesquisa na URL (RF-003 a RF-005).

## Considerações Técnicas

### Decisões Principais

| Decisão | Escolha | Justificativa | Alternativas Rejeitadas |
|---------|---------|---------------|------------------------|
| Auth s/ Conta | Cookies Assinados | Combina UX com segurança tamper-proof no Rails 8. | Tokens em Session pura (fácil de expirar). Usar banco de Sessions ou Devise (mata a Fricção Zero). |
| Atualizações UI | Turbo Streams | Simplifica código, sem necessitar de React/Vue ou custom websockets JS. Funciona sem current_user. | ActionCable customizado. Polling contínuo (caro). |
| Categories | Enum ou String col | Atende perfeitamente ao requisito das tags (ex: 5 fixas). Mantém o banco lean. | Tabela `categories` + `publication_categories` (Overkill para o MVP). |

### Riscos Conhecidos

| Risco | Probabilidade | Impacto | Mitigação |
|-------|--------------|---------|-----------| 
| Limite de Imagens (OOM) | Média | Alto | A validação customizada falhar pós-upload. **Mitigação**: Configurar o Rails ActiveStorage limits localmente ou implementar validação JS basica de tamanho via HTML5 file input `accept` no formulário para evitar trafégo inútil. |
| Broadcasting em Massa | Baixa | Médio | Como os streams não usam Auth, broadcast geral. **Mitigação**: Itens achados/perdidos são dados inerentemente públicos na UESC, portanto não há vazamento de dados sensíveis. O sistema não captura IDs nem dados confidenciais nos formulários. |

### Conformidade com Standards do Projeto

- **Fricção Zero e Sem Devise**: Cumpriremos através de Cookies Assinados (via Controller).
- **Sem Service Objects**: A lógica de 6MB da imagem e o broadcast ocorrerá diretamente no model `Publication`.
- **Minitest**: Todas as abordagens de testes estão formatadas para a stack atual, rejeitando RSpec.
- **i18n Obrigatório**: Hardcoded strings de mensagens (como "Marcar como resolvido") virão do `config/locales/pt-BR.yml`.
