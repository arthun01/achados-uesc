# PRD - Evolução e Experiência Avançada (Fase 5)

## Visão Geral

A Fase 5 foca na evolução da segurança administrativa e no refino contínuo da experiência do visitante no projeto Achados UESC. O objetivo principal é consolidar as funcionalidades já existentes com padronização de dados, agregar valor analítico e facilitar o acesso repetido à plataforma. 

Isso resolve a necessidade de administradores em entender o volume e características dos itens na plataforma através de dados métricos gerenciais, aumenta a segurança ao transitar do HTTP Basic para sessões de autenticação robustas e resolve gargalos na filtragem de buscas (substituindo texto livre por listas fixas de locais do campus e categorias de itens). Finalmente, aproxima a aplicação de um comportamento nativo em dispositivos móveis permitindo sua instalação via PWA e introduz o crédito autoral do desenvolvedor.

## Objetivos

- **Objetivo 1**: Fortalecer o acesso administrativo estabelecendo sessões web seguras. — *Métrica: Área gerencial acessível unicamente via formulário de login com cookies de sessão ativos.*
- **Objetivo 2**: Prover visibilidade do fluxo da plataforma aos moderadores. — *Métrica: Existência de um painel/dashboard refletindo métricas chave de publicações em tempo real.*
- **Objetivo 3**: Reduzir a fricção e ambiguidade no cadastro de itens. — *Métrica: 100% dos novos formulários utilizarem listas restritas para definição de locais da UESC e tipos de item.*
- **Objetivo 4**: Habilitar a plataforma como Progressive Web App (PWA). — *Métrica: Visitantes utilizando dispositivos móveis receberem a sugestão ou possuírem o botão disponível no navegador para instalação na tela inicial.*

## Histórias de Usuário

- Como administrador, eu quero autenticar-se utilizando email e senha via um formulário de login real, para que meu acesso seja regido por sessões seguras e expansíveis (que suportem expiração ou logout).
- Como administrador, eu quero visualizar um dashboard com dados resumidos sobre postagens (itens ativos, resolvidos, locais e categorias), para que eu entenda o impacto e os números do que transita no campus.
- Como visitante (aluno/servidor), eu quero selecionar o tipo do meu objeto (ex: Eletrônico, Documento) e o local onde foi esquecido (ex: Pavilhão Jorge Amado) a partir de opções fechadas, para que eu não precise descrever detalhes redundantes no campo de texto e para facilitar buscas precisas no futuro.
- Como visitante, eu quero poder instalar o Achados UESC direto no meu celular (PWA), para que o ícone fique na minha tela inicial e eu acesse com a mesma facilidade de um app nativo.
- Como visitante sem internet, eu quero visualizar uma página informativa indicando que estou offline, para que eu saiba claramente que perdi a conexão.

## Requisitos Funcionais

### Administrativo e Segurança
- **RF-001**: O sistema deve possuir rotas protegidas de administração, acessíveis apenas após validação de credenciais via um formulário de login padrão.
- **RF-002**: O sistema deve utilizar gerenciamento de sessões com suporte a login e logout explícitos para o administrador.
- **RF-003**: O painel de administração deve conter um dashboard consolidado exibindo: quantidade de itens ativos versus resolvidos, os locais de maior incidência e os tipos de itens mais encontrados ou perdidos.

### Padronização de Dados
- **RF-004**: O sistema deve adicionar um atributo mandatório de "Categoria/Tipo de Item" para todas as publicações criadas (Ex: Eletrônicos, Documentos, Acessórios, Material Acadêmico, Outros).
- **RF-005**: O sistema deve substituir os campos de texto livre para "Local" por caixas de seleção que tragam uma lista padrão de locais da UESC (Ex: Pavilhão Jorge Amado, Pavilhão Adélia, Pavilhão Pedro Calmon, Biblioteca, Restaurante Universitário, Guaritas, Outros).

### Progressive Web App (PWA)
- **RF-006**: O sistema deve fornecer um `manifest.json` e configurações de Service Worker válidos para habilitar a instalação PWA nos dispositivos compatíveis.
- **RF-007**: O sistema deve assumir a cor hexadecimal `#4F46E5` como sua cor primária de tema no PWA (Theme Color na status bar).
- **RF-008**: O sistema deve exibir uma página predefinida e genérica de estado "Offline" quando o usuário tentar navegar sem conexão com a internet.

### Interface e Design
- **RF-009**: O sistema deve apresentar um componente de rodapé (footer) fixo no design de todas as páginas públicas contendo a frase "Desenvolvido por Arthur" vinculada à URL do portfólio (`arthurrv.dev`).

## Experiência do Usuário

- **Fluxos principais**: O visitante criará novas postagens com menos esforço no teclado, selecionando as tags de Local e Categoria primariamente via cliques/toques (inputs tipo select), muito mais adequados para a experiência Mobile. O Administrador terá um novo fluxo inicial de entrada e boas vindas com as estatísticas do painel.
- **Interações-chave**: A mudança de cor do navegador (theme-color) para `#4F46E5` deixará o app mais integrado no Android/iOS. Se houver queda de internet, a resposta offline substituirá instantaneamente o erro genérico do navegador ("Dinossauro") por uma mensagem educada.
- **Acessibilidade**: Os novos selects deverão ter etiquetas claras (`aria-labels`) e o rodapé terá contraste legível para leitores de tela.

## Restrições de Alto Nível

- **Tecnologia (Autenticação)**: É restrito o uso de bibliotecas pesadas de autenticação (como Devise). O sistema deve adotar obrigatoriamente a solução padrão/nativa do Rails (ex: `bin/rails generate authentication`).
- **Performance**: As consultas para as métricas do dashboard devem ser otimizadas ou suficientemente simples para rodarem nas tabelas sem exigir integrações de ElasticSearch ou bancos analíticos à parte.
- **Dados**: Para postagens legadas, o sistema deve assumir graciosamente valores padrões de "Local" e "Categoria" ou tolerar sua ausência.

## Fora de Escopo

- **Funcionalidades excluídas**: Mapeamento geográfico interativo (API do Google Maps / Leaflet). A seleção de locais será feita apenas por lista textual de blocos/pavimentos.
- **Funcionalidades excluídas**: Notificações Push PWA offline para eventos de novas postagens não estão incluídas.
- **Considerações futuras**: Contas de visitante e integração com Single Sign-On (SSO) do e-mail da UESC para uso geral. Isso não faz parte da Fase 5.
