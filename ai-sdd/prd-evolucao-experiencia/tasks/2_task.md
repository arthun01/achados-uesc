# Tarefa 2.0: Dashboard Administrativo e Métricas

**Objetivo**: Construir a interface do painel do Dashboard com extração de dados sumarizados.

**Requisitos**:
- Criar migração adicionando `resolved: boolean, default: false` em `Publication`. Isso possibilita análises futuras separando o que foi perdido do que já foi resolvido.
- Implementar o `Admin::DashboardsController#show`.
- O controller fará queries via ActiveRecord para: Contagem de publicações ativas, publicações resolvidas, e rankings das principais categorias e locais (`group(:location).count`).
- Escrever a View `app/views/admin/dashboards/show.html.erb` usando o design gerado no Paper (artboard `TE-0`).

**Arquivos previstos**:
- `db/migrate/..._add_resolved_to_publications.rb`
- `config/routes.rb` (Rota para admin dashboard)
- `app/controllers/admin/dashboards_controller.rb`
- `app/views/admin/dashboards/show.html.erb`

**Critérios de Aceite**:
- A rota `/admin` (Dashboard) exige login.
- A view renderiza as estatísticas reais extraídas do banco de dados e obedece o layout estipulado.
- Testes cobrindo a renderização básica do Dashboard para usuários logados.
