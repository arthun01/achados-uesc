# PRD - MVP Público (Achados e Perdidos)

## Visão Geral

Este documento detalha o Produto Mínimo Viável (MVP) do sistema Achados UESC. A funcionalidade engloba o fluxo de visitantes (alunos, professores, servidores e externos) para publicar, consultar e gerenciar itens perdidos ou achados no campus da UESC. Essa entrega abrange todo o escopo primário do projeto (Fases 1 e 2 do Roadmap), operando com atrito zero (sem exigir criação de conta) com o propósito de substituir a ineficiência imposta pelos incontáveis e isolados grupos de WhatsApp.

## Objetivos

- **Objetivo 1**: Publicação Rápida — Métrica: O usuário médio não deve levar mais do que 2 a 3 minutos entre acessar a plataforma, tirar uma foto e efetuar a publicação de um item.
- **Objetivo 2**: Suporte a Mídia Funcional — Métrica: O sistema deve validar e aceitar eficientemente o upload e processamento de imagens com peso máximo estrito de 6MB.
- **Objetivo 3**: Experiência Dinâmica — Métrica: As buscas e o fluxo do mural principal devem entregar resultados de modo responsivo e em tempo real (atualização inteligente da UI sem carregamento total de página).

## Histórias de Usuário

- Como **Visitante da UESC**, eu quero acessar o sistema prioritariamente via celular e enxergar de imediato o mural geral para verificar se um objeto que acabei de perder encontra-se listado.
- Como **Visitante (Encontrador)**, eu quero postar a foto, selecionar a categoria do objeto e descrever em que ponto oficial de coleta da faculdade eu o deixei, para que o dono original o localize com facilidade e segurança.
- Como **Visitante (Buscador)**, eu quero usar uma barra de pesquisa aliada a filtros (ex: por categoria e pela data da postagem) para otimizar minha busca e economizar tempo rolando o mural.
- Como **Visitante (Autor da Publicação)**, eu quero ser capaz de apagar minha postagem quando o caso for resolvido sem ter precisado criar senhas ou contas, apenas sendo reconhecido pelo meu celular ou um link de emergência.

## Requisitos Funcionais

### 1. Mural e Interações Básicas
- **RF-001**: O sistema deve apresentar uma página inicial contendo o mural unificado com postagens de estado "Achado" e "Perdido".
- **RF-002**: A lista do mural deve propagar atualizações em tempo real (sem atualização manual do navegador) quando novas postagens surgirem.

### 2. Busca e Filtros
- **RF-003**: O sistema deve prover busca por termos inseridos em texto livre.
- **RF-004**: O sistema deve prover categorização via tags predefinidas (ex: Eletrônicos, Livros, Documentos, etc.) utilizáveis como filtro na busca e seleção no formulário de criação.
- **RF-005**: O sistema deve permitir que os usuários filtrem/ordene os resultados baseado na linha do tempo da postagem.

### 3. Formulário de Reporte
- **RF-006**: O sistema deve prover formulários contendo os dados indispensáveis: Título, Categoria(s), Descrição e Indicação de Local (ou Contato Seguro).
- **RF-007**: O sistema de upload (nos formulários de itens "Achados") deve barrar proativamente, exibindo alerta na interface, qualquer arquivo de imagem que exceda o limite físico de 6MB.
- **RF-008**: O formulário DEVE apresentar um Termo/Aviso de Segurança (aconselhando a não marcar encontros em locais estranhos e se isentando da responsabilidade final de devolução) exigindo visualização ou aceite antes da submissão ser processada.

### 4. Gerenciamento Próprio e Exclusão
- **RF-009**: O sistema deve armazenar um token local de autoridade do criador no navegador web (Cache/LocalStorage/Cookies) de forma silente na aprovação da criação da postagem.
- **RF-010**: O sistema deve gerar uma "Chave" ou "Link de Gerenciamento" explícito e exibi-lo ao fim do cadastro como rota alternativa de manutenção da publicação.
- **RF-011**: O sistema deve liberar um botão de "Excluir / Caso Resolvido" nos detalhes da postagem, visível somente quando uma das autorizações acima (RF-009 ou acesso via RF-010) constar como válida, permitindo a finalização dos dados.
- **RF-012**: O sistema deve possuir uma rotina automática em background (Cron Job) que expira e deleta em definitivo qualquer publicação com idade superior a 15 dias.
## Experiência do Usuário

- **Fluxos Principais**: Acessar o site e se deparar de imediato com um quadro claro de dois botões de ação global ("Reportar Achado" e "Criar Alerta de Perdido"), sobre o mural listado.
- **Diretrizes de UI/UX**: Abordagem inteiramente voltada para o Mobile (UI responsiva focada no dedo, com alvos de toque amplos). Sem rodeios cognitivos: navegação em tela única, com destaque de cores separando o desespero do "Perdi" do alívio do "Achei". Elementos como alertas de segurança não podem ser sutis; devem ser claros e fáceis de assimilar.
- **Acessibilidade**: Garantia de alto contraste visual. É plausível que o usuário utilize a ferramenta caminhando pelo campus da UESC sob forte luminosidade (sol refletido na tela).

## Restrições de Alto Nível

- **Performance de Armazenamento**: A restrição técnica impõe o suporte efetivo para processamento de até 6MB por upload, exigindo escalabilidade responsável a nível de configuração de sistema e storage local inicial.
- **Dados e Limitações Jurídicas**: O alerta anti-encontros perigosos é mandatório, definindo um limite legal e de negócios em relação à atuação do software.
- **Tecnologia**: A meta de atualizações dinâmicas e sem refresh ("Atualização em Tempo Real") exige suporte via WebSocket (ex: Hotwire, ActionCable ou Solid Cable) no design da arquitetura.

## Fora de Escopo

- **Funcionalidades Excluídas**: Criação de threads de comentários abertos ou chats sob cada item; Criação de telas e painel restrito para moderação por um usuário administrador. Estas partes pertencem às Fases 3 e 4.
- **Considerações Futuras**: Possível integração com sistemas de comunicação interna ou disparo de push-notifications caso a universidade endosse o projeto no futuro.
- **Limites**: O software confia a veracidade da entrega final unicamente à honestidade e boa comunicação presencial do usuário. Não possui nenhum tipo de "confirmação de duas partes por QR Code" da entrega presencial do item.
