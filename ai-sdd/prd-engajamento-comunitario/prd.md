# PRD - Engajamento Comunitário

## Visão Geral

A funcionalidade de Engajamento Comunitário adiciona um chat público e dinâmico diretamente na página de visualização detalhada de cada publicação (achados ou perdidos). Ela resolve a lacuna de comunicação entre quem encontrou e quem perdeu um item, permitindo conversas públicas de forma rápida e sem atrito. Mantendo a essência do projeto Achados UESC, o sistema não exigirá a criação de contas, utilizando uma estratégia de nomes aleatórios divertidos e persistência por sessão para garantir uma experiência de uso imediata e anônima.

## Objetivos

- **Objetivo 1**: Reduzir a barreira de comunicação — Métrica: Tempo necessário para enviar um comentário deve ser inferior a 10 segundos, não requerendo nenhum passo além de digitar e enviar.
- **Objetivo 2**: Proteger a experiência contra spam — Métrica: 100% dos comentários não podem ultrapassar 280 caracteres e devem respeitar os limites de requisições por dispositivo.
- **Objetivo 3**: Sincronização fluida — Métrica: Comentários recém-postados devem aparecer nas telas de usuários que observam a publicação em tempo real, sem necessidade de atualização da página.

## Histórias de Usuário

- Como visitante do mural, eu quero comentar anonimamente em uma postagem para dar pistas ou marcar a devolução do item.
- Como autor da publicação, eu quero que o sistema exiba um selo de "Autor" nos meus comentários para que as pessoas saibam que estão conversando com o dono da postagem.
- Como usuário ativo na conversa, quero ter um nome aleatório consistente ao longo do tempo para que os outros identifiquem a continuidade das minhas mensagens na publicação.
- Como visitante que enviou uma mensagem por engano, quero ter a opção de apagar meu próprio comentário enquanto eu mantiver minha sessão local ativa.

## Requisitos Funcionais

### Chat Público e Identidade
- **RF-001**: O sistema deve gerar e atribuir automaticamente um nome fictício e aleatório (ex: "Calango Atento", "Mico Curioso") para cada usuário único que interage com os comentários de uma publicação.
- **RF-002**: O sistema deve garantir que a mesma sessão de navegador receba sempre o mesmo nome aleatório dentro de uma mesma publicação.
- **RF-003**: O sistema deve identificar comentários feitos pelo criador da publicação atual e destacar esses comentários com um selo visual e literal de "Autor".

### Interação e Atualização
- **RF-004**: O sistema deve fornecer um campo de texto no final da página da publicação para o envio do comentário, restrito a no máximo 280 caracteres.
- **RF-005**: O sistema deve transmitir (broadcast) novos comentários para todos os usuários que estão com a página daquela publicação aberta em tempo real.
- **RF-006**: O sistema deve listar os comentários em formato plano e de ordem cronológica (sem respostas aninhadas).

### Gerenciamento de Vida Útil
- **RF-007**: O sistema deve disponibilizar um botão de exclusão apenas nos comentários criados pela sessão atual do usuário, permitindo que ele apague sua mensagem.
- **RF-008**: O sistema deve acionar automaticamente uma exclusão em cascata, apagando permanentemente todos os comentários de uma publicação no instante em que o autor original encerrar/deletar a postagem mãe.

## Experiência do Usuário

- **Fluxos principais**: O usuário abre uma publicação e já visualiza os comentários anteriores organizados de cima para baixo. No final da lista, um input simples está disponível para digitar a mensagem e enviar instantaneamente, sem carregamentos na página.
- **Interações-chave**: Inserção de texto com limite visual de caracteres. Ao clicar em enviar, a mensagem surge na tela imediatamente e propaga para os outros conectados.
- **Diretrizes de UI/UX**: Estilo de design deve seguir os princípios definidos nas diretrizes do Tailwind/UI Corporativo. A lista de comentários deve priorizar legibilidade, com separação clara entre as bolhas/cards de cada mensagem e destaque visual inconfundível para o selo de "Autor".
- **Acessibilidade**: O formulário de envio e a lista de comentários devem ser navegáveis via teclado, com rótulos ARIA descrevendo as dinâmicas de atualização em tempo real.

## Restrições de Alto Nível

- **Tecnologia**: A funcionalidade de tempo real deve utilizar exclusivamente o ecossistema Hotwire (Turbo Streams) e Solid Cable (para o WebSocket), sem dependência de bibliotecas JavaScript SPA ou Node.js.
- **Dados e Privacidade**: O sistema não armazena e-mails, senhas ou identificadores persistentes de longo prazo. A associação entre o comentário e o autor utiliza apenas chaves locais/hashes de sessão.
- **Performance**: A carga da página inicial não deve ser impactada pelos comentários; eles só devem ser totalmente carregados na visualização de detalhes (show).
- **Conformidade**: Restrições de volume de envio (Rate Limiting) devem ser impostas em nível de sessão/IP para prevenir o preenchimento de tabelas com mensagens de bots.

## Fora de Escopo

- **Funcionalidades excluídas**: Edição de comentários (apenas exclusão será permitida).
- **Funcionalidades excluídas**: Respostas diretas com threads aninhadas.
- **Funcionalidades excluídas**: Envio de mídias (fotos ou áudio) no corpo dos comentários.
- **Considerações futuras**: Notificações push ou e-mail quando a postagem recebe um comentário (dado que não há coleta de contatos no fluxo principal).
