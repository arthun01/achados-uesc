# PRD: Administração e Defesa

## 1. Contexto e Problema
O mural público do Achados UESC opera sob uma filosofia de atrito zero (fricção zero) para usuários finais, dispensando a criação de contas para publicar. Essa facilidade arquitetônica abre margem para abusos, como envio massivo de spams e publicações com conteúdo impróprio. Até a Fase 3, embora os autores possam excluir suas próprias publicações e a segurança de "Rate Limit" tenha começado nos comentários, o sistema ainda carece de um mecanismo centralizado para moderação geral.

O problema central resolvido nesta fase é a governança: caso um visitante mal-intencionado use a plataforma indevidamente, deve existir uma camada invisível para o público onde um **Administrador** pode intervir e limpar o ecossistema, garantindo a integridade e confiança da aplicação.

## 2. Visão Geral da Solução
A "Fase 4: Administração e Defesa" implementa uma interface secreta e minimalista de moderação e alavanca defesas ativas de rede contra abusos.
1. **Autenticação Oculta:** Sem botões de "Login" expostos na interface. Apenas rotas conhecidas (ex: `/admin/login` ou HTTP Basic Auth) permitem acesso usando `http_basic_authenticate_with` nativa do Rails.
2. **Painel de Moderação:** Um dashboard simplificado que lista de forma cronológica (ou em tabela) todas as publicações ativas, com botões para forçar a exclusão imediata e limpar rastros (comentários via cascata).
3. **Defesas Automatizadas (Rate Limiting):** Aplicar o recém-lançado `rate_limit` do Rails 8 nativamente na criação de Publicações (impedindo injeção massiva via bots/scripts).

## 3. Histórias de Usuário
- **Como** Administrador do sistema, **Eu quero** acessar uma rota oculta protegida por senha, **Para que** eu não precise expor o painel de moderação aos visitantes.
- **Como** Administrador, **Eu quero** visualizar uma lista limpa com todas as postagens ativas e buscar itens, **Para que** eu possa avaliar o conteúdo do mural rapidamente.
- **Como** Administrador, **Eu quero** forçar a exclusão de uma publicação imprópria, **Para que** o conteúdo seja removido e todos os comentários atrelados a ele sumam.
- **Como** Mantenedor do sistema, **Eu quero** que visitantes regulares só consigam postar X publicações em um intervalo Y de tempo, **Para que** bots ou pessoas mal-intencionadas não soterrem o mural com spam.

## 4. Requisitos Funcionais
- **RF01 - Rota Oculta de Login:** Criar um endpoint base `/admin` protegido por Basic Auth (usuário e senha configurados por credenciais do Rails via `credentials.yml.enc` ou `.env`).
- **RF02 - Painel Administrativo:** Exibir publicações de forma paginada e simplificada.
- **RF03 - Exclusão Forçada:** Botão de ação (turbo/destroy) que remove a publicação do banco de dados ignorando os *checks* do autor local.
- **RF04 - Rate Limit na Criação:** Limitar o controlador de `PublicationsController#create` para no máximo 3 ou 5 postagens a cada 15 minutos (por IP ou Token). Redirecionar com erro visual.

## 5. Requisitos Não Funcionais
- **RNF01 - Sem Múltiplos Níveis de Permissão:** Evitar a criação de tabelas como `Role` ou `Permission`. Se autenticou no Basic Auth, tem poder supremo.
- **RNF02 - Desempenho do Turbo:** A exclusão no painel do administrador também deve refletir instâncias abertas em visitantes caso a publicação seja a mesma que um visitante esteja visualizando (via Turbo Stream `remove`), ou simplesmente ser excluída passivamente e lançar um 404/redirecionamento quando um usuário visitar futuramente.
- **RNF03 - Autonomia do Rails 8:** Utilizar os recursos built-in sem gems externas pesadas de painéis como ActiveAdmin (conforme diretrizes AGENTS.md).

## 6. Escopo Fora do MVP (Anti-Objetivos)
- Implementar Devise ou gestão robusta de múltiplos usuários com convite por e-mail para moderadores.
- Recuperação de senha "Esqueci a Senha" (gerenciado via credenciais).
- Painel analítico com gráficos ou auditoria complexa de "quem deletou o que".
- Bloqueio persistente por IP via banco de dados (banning system).

## 7. Métricas de Sucesso
- Tentativas massivas de disparo (`curl` em *loop*) contra a rota de Publicações receberão HTTP 429 "Too Many Requests".
- Nenhuma URL de admin exposta publicamente.
- Cobertura total por *System Tests* validando a falha de exclusão sem senha e o sucesso com senha.
