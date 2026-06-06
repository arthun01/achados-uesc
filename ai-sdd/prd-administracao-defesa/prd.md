# PRD - Fase 4: Administração e Defesa

## Visão Geral

O mural público do Achados UESC opera sob uma filosofia de atrito zero para usuários finais, dispensando contas. Essa facilidade abre margem para abusos, como envio massivo de spams e publicações com conteúdo impróprio. 

A Fase 4 resolve o problema de governança, implementando uma camada de administração onde moderadores autenticados podem intervir e limpar o ecossistema. Além disso, introduz defesas automatizadas (rate limiting) e rotinas de expiração de dados, garantindo a integridade e escalabilidade da aplicação.

## Objetivos

- **Objetivo 1**: Garantir a moderação de conteúdo — Métrica: Administradores conseguem deletar publicações inadequadas via painel em menos de 3 cliques.
- **Objetivo 2**: Prevenir injeção de spam — Métrica: Bloquear automaticamente usuários/IPs que tentarem publicar ou comentar mais de 5 vezes por hora.
- **Objetivo 3**: Manter banco de dados otimizado e relevante — Métrica: Exclusão automática (e silenciosa) de publicações e seus comentários após 15 dias de criação.
- **Objetivo 4**: Segurança do acesso administrativo — Métrica: Acesso ao painel restrito a administradores autenticados armazenados em banco de dados, criados unicamente através do painel.

## Histórias de Usuário

- Como Visitante, eu quero ser protegido contra injeção massiva de publicações para que o mural continue sendo uma fonte confiável de itens.
- Como Administrador, eu quero fazer login com e-mail e senha para que meu acesso ao painel de moderação seja seguro e individual.
- Como Administrador, eu quero visualizar todas as publicações ativas no mural em uma interface administrativa, para que eu possa identificar e remover conteúdos impróprios.
- Como Administrador, eu quero cadastrar outros administradores a partir do meu painel, para que a moderação possa ser compartilhada com minha equipe sem mexer em código.
- Como Sistema, eu quero apagar silenciosamente postagens antigas para que os dados do servidor sejam limpos periodicamente.

## Requisitos Funcionais

### Moderação e Acesso
- **RF-001**: O sistema deve possuir uma tabela de administradores no banco de dados (ex: `Admins` ou `Users`).
- **RF-002**: O sistema deve prover uma interface de Login para administradores, usando a estrutura nativa de autenticação do Rails 8.
- **RF-003**: Apenas um administrador autenticado pode acessar as rotas do painel administrativo.
- **RF-004**: O painel administrativo deve listar as publicações ativas.
- **RF-005**: O painel deve permitir que um administrador force a exclusão de uma publicação (acionando a exclusão em cascata dos anexos e comentários).
- **RF-006**: O painel deve fornecer uma funcionalidade para criar novos administradores (somente acessível para administradores já logados). Apenas o primeiro administrador será criado via console/seed.

### Defesas Automatizadas (Rate Limiting e Limpeza)
- **RF-007**: O sistema deve impor um limite de taxa (*Rate Limit*) de no máximo 5 publicações e 5 comentários por IP a cada hora.
- **RF-008**: O sistema deve exibir uma mensagem amigável quando o visitante atingir o *rate limit*.
- **RF-009**: O sistema deve possuir uma rotina (*background job*) para deletar silenciosamente publicações com mais de 15 dias de existência.

## Experiência do Usuário

- **Fluxos principais**:
  - **Login**: O administrador acessa a rota oculta (ex: `/admin/login`), insere credenciais e entra no painel.
  - **Painel**: Interface minimalista com a listagem de publicações (botão de "Remover"). E uma aba/botão para "Gerenciar Administradores".
- **Interações-chave**: Confirmação visual após excluir publicação ou criar administrador. Feedback para os usuários que baterem no rate limit sem assustá-los.
- **Diretrizes de UI/UX**: Estilo minimalista. Limpo, porém legível, reaproveitando as cores e a tipografia principal, mas sem perder o ar de ferramenta de controle.

## Restrições de Alto Nível

- **Autenticação**: Deve ser construída com recursos built-in do Rails 8 (`has_secure_password`, gerador nativo de auth), sem depender de *gems* externas como Devise, conforme as regras (AGENTS.md).
- **Performance**: A limpeza de dados deve ser delegada ao Solid Queue (agendamento) e não impactar a navegação dos visitantes.
- **Dados**: A exclusão aos 15 dias será silenciosa. Nenhuma notificação será enviada aos usuários originais.

## Fora de Escopo

- **Funcionalidades excluídas**: Edição de postagens, sistema de banimento por IP persistente no banco de dados, fluxo de "Esqueci a Senha" via e-mail.
- **Considerações futuras**: Auditoria detalhada (quem deletou o que) e níveis de acesso diferenciados (Super Admin vs. Moderador).
