# Tech Spec - Engajamento Comunitário

## Resumo Executivo

A implementação do sistema de Engajamento Comunitário (Chat) visa permitir a comunicação anônima e bidirecional dentro das publicações. Utilizaremos **Hotwire (Turbo Streams)** com o backend de WebSockets nativo do Rails 8 (Solid Cable) para garantir atualizações em tempo real sem dependência do Redis.

Para a identidade anônima, utilizaremos um gerador determinístico que baseia-se em um token de sessão salvo no navegador, extraindo nomes pseudo-aleatórios da combinação de comidas baianas/fauna brasileira e adjetivos, persistindo o nome no banco de dados no momento da criação para assegurar escalabilidade e imutabilidade das mensagens legadas.

## Design de Referência

Esta especificação técnica é fortemente baseada nas decisões visuais do arquivo `ai-sdd/prd-engajamento-comunitario/design.md`.

| Tela | Origem | Referência / Artboard ID |
|------|--------|------------|
| Detalhes com Chat (Desktop) | Paper | `PC-0` |
| Detalhes com Chat (Mobile) | Paper | `RG-0` |

As decisões de UI/UX desta spec, como exibição em tempo real e formulários, acompanham as restrições estipuladas nesse design validado e aprovado.

## Arquitetura do Sistema

### Visão Geral dos Componentes

- **`Comment` (Model)**: Persiste a mensagem. Responsável pela validação de dados, geração determinística do nome antes de salvar e broadcast (ActionCable/Solid Cable) via Turbo Streams. — *Novo*
- **`Publication` (Model)**: Associa-se a múltiplos comentários (`has_many`). — *Modificado*
- **`CommentsController` (Controller)**: Gerencia a criação e exclusão. Responsável por garantir o Rate Limiting e a segurança de exclusão baseada na sessão. — *Novo*
- **`ApplicationController` (Controller)**: Injeta e gerencia o `session[:commenter_token]`, uma identidade persistente e global. — *Modificado*
- **`character_counter_controller` (Stimulus)**: Controller JavaScript no frontend para travar o limite de 280 caracteres. — *Novo*

A interação inicia com a interface (view de publicação) submetendo um comentário assíncrono. O `CommentsController` valida os limites de uso (Rate Limit) e tenta instanciar o `Comment`. O model gera o seu próprio "author_name" determinístico (caso aplicável) e após o commit, emite o Turbo Stream broadcast. O frontend de todos os clientes escutando a publicação anexa o HTML em tempo real.

## Design de Implementação

### Interfaces Principais

```ruby
# Exemplo do Gerador Determinístico (Integrado no model)
module Comment::Nameable
  extend ActiveSupport::Concern

  included do
    before_validation :assign_author_name, on: :create
  end

  private
    def assign_author_name
      # Retorna antecipadamente se o session_hash não estiver presente
      # Lógica: Usa Digest do session_hash + publication_id como seed matemática
      # Puxa 1 item da constante de COMIDAS/ANIMAIS e 1 item de ADJETIVOS
    end
end
```

### Modelos de Dados

- **Entidades de domínio**: `Comment`
- **Migrações**:
  - Tabela: `comments`
  - Colunas:
    - `publication_id` (foreign key)
    - `content` (string, max 280, not null)
    - `author_name` (string, not null)
    - `session_hash` (string, not null)
  - Índices: 
    - `[:publication_id, :created_at]` (Otimização para ordenação de exibição)
    - `[:session_hash]` (Otimização para as exclusões)

- **Validações**: 
  - `validates :content, presence: true, length: { maximum: 280 }`
  - `validates :author_name, :session_hash, presence: true`

### Endpoints / Rotas

| Método | Rota | Controller#Action | Descrição |
|--------|------|-------------------|-----------|
| POST | `/publications/:publication_id/comments` | `comments#create` | Criação com rate limiting |
| DELETE | `/publications/:publication_id/comments/:id` | `comments#destroy` | Exclusão (requer validação de sessão) |

*Ref: Requisitos de Rate Limiting (RF-04) e Restrição de Deleção (RF-05).*

## Abordagem de Testes

### Testes Unitários

- **Modelos**: 
  - Validações de comprimento (280) e presença (Minitest).
  - Comportamento determinístico do concern `Nameable` (O mesmo `session_hash` deve gerar exatamente o mesmo `author_name`).
- **Cenários críticos**: Tentativa de salvar comentário vazio ou extenso deve disparar falha.

### Testes de Integração

- **Controllers**: 
  - Submissão via requisição Turbo/XHR.
  - Teste de `rate_limit`: Validar que requisições extras sobem falha `429 Too Many Requests` após o limite configurado (5 reqs / 1 min).
  - Segurança de deleção: Excluir com o `session_hash` correto (Sucesso), excluir com sessão não autorizada (Forbidden/Not Found).

### Testes E2E

- **Fluxos principais**: 
  - Fluxo bidirecional usando `Capybara`: `using_session("A")` envia um comentário e `using_session("B")` visualiza a atualização da div via Turbo Streams sem recarregar a página.
- **Casos extremos**: 
  - Bloqueio de UI por excesso de caracteres.
  - Garantia de que o botão "Apagar" do usuário A não aparece na tela do usuário B, baseando-se nas meta-tags.

## Sequenciamento de Desenvolvimento

### Ordem de Construção

1. **Modelagem e Infra (DB)**: Criar a migração, os modelos `Comment` e a associação no `Publication`. Implementar concern `Nameable` com a lógica das comidas baianas/fauna e adjetivos. — Ref: RF-01, RF-02.
2. **Controller e Rotas**: Implementar `CommentsController`, integração com a sessão (`ApplicationController`) e regras do `rate_limit` (5/min). — Ref: RF-04, RF-05.
3. **Turbo e View Layer**: Configurar `turbo_stream_from` em `publications/show`, criar o formulário com o target correto, adaptar as CSS classes e configurar o helper de esconder o botão "Apagar". — Ref: RF-06.
4. **Stimulus**: Implementar o `character_counter_controller`. — Ref: RF-03.
5. **Integração e Testes E2E**: Setup e execução do Minitest System Testing simulando os WebSockets.

### Dependências Técnicas

- **Infraestrutura**: Requer que o Solid Cable esteja operando adequadamente com o PostgreSQL (`bin/rails db:prepare`).

## Monitoramento e Observabilidade

- **Logs**: O log padronizado de requisições do Turbo/ActionCable irá detalhar quem está se conectando aos canais `comments`.
- **Métricas**: Quedas bruscas no `rate_limit` gerarão eventos nativos `ActionController::RateLimitExceeded`.

## Considerações Técnicas

### Decisões Principais

| Decisão | Escolha | Justificativa | Alternativas Rejeitadas |
|---------|---------|---------------|------------------------|
| Banco vs Em Memória | Salvar o `author_name` no DB | Evitar recalcular nomes (que consumiria processamento desnecessário na leitura) e imunizar os dados históricos caso as listas das comidas/faunas sejam alteradas. | Processamento do Hash puramente em tempo de renderização na View. |
| Proteção botão Apagar | CSS atrelado à metatag de sessão local | O Turbo faz *broadcast* global do mesmo partial. O único jeito "cacheável" de esconder botões condicionados à sessão é pela interface do cliente (browser) em vez do backend. | Enviar Turbo Streams individuais ou não usar views cacheadas. |

### Riscos Conhecidos

| Risco | Probabilidade | Impacto | Mitigação |
|-------|--------------|---------|-----------| 
| Rate Limit afetando redes (NAT/VPN) compartilhado | Alta | Médio | Usar a regra `by: -> { session[:commenter_token] }` em vez de limitar diretamente pelo `request.ip`, isolando cada navegador. |
| Performance do Broadcast | Baixa | Baixo | Uso nativo do ActiveJob para enfileirar `broadcast_append_later_to` caso a aplicação aumente. |

### Conformidade com Standards do Projeto

- **AGENTS.md**: O Tech Spec segue à risca o "Thin Controllers, Rich Models", deixando a lógica de atribuição nominal via `Concern` em vez de um Service Object, e mantendo os testes no Minitest (`Capybara`), rejeitando RSpec/Redis.
- **Turbo Rules**: Eliminação de JavaScript customizado para a atualização da listagem, delegando toda a fluidez para Turbo Streams.

### Arquivos Relevantes e Dependentes

- `app/models/comment.rb` — Novo
- `app/models/publication.rb` — Modificado
- `app/controllers/comments_controller.rb` — Novo
- `app/controllers/application_controller.rb` — Modificado
- `app/views/publications/show.html.erb` — Modificado
- `app/views/comments/_comment.html.erb` — Novo
- `app/javascript/controllers/character_counter_controller.js` — Novo
- `config/routes.rb` — Modificado
