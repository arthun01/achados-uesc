# Mapa do Produto: Achados UESC

## Visão Geral
Plataforma web sem necessidade de cadastro dedicada à conexão direta entre itens perdidos e achados dentro da Universidade Estadual de Santa Cruz (UESC), otimizada para dispositivos móveis.

## Tipos de Usuários
1. **Visitante (Comunidade UESC)**: Qualquer pessoa que acessa o site (alunos, professores, servidores ou visitantes).
2. **Administrador**: Moderador responsável pela saúde do sistema, atuando através de uma área de acesso oculta.

---

## Fluxos por Tipo de Usuário

### 1. Visitante (Comunidade UESC)

**1.1 Explorar e Buscar Itens**
1. O usuário acessa a página inicial e visualiza o mural de publicações recentes.
2. O usuário pode alternar entre as visualizações/filtros de "Achados" e "Perdidos".
3. O usuário digita uma palavra-chave no campo de busca (ex: "garrafa", "chave").
4. O sistema exibe os resultados correspondentes filtrando a listagem do mural em tempo real.

**1.2 Reportar Item Achado**
1. O usuário clica no botão para registrar um novo item achado.
2. O usuário lê as instruções de segurança do sistema, que o orientam a não marcar encontros e sim entregar o item em um local seguro e oficial da UESC (ex: guarita, colegiado).
3. O usuário anexa uma foto do item, escreve uma breve descrição e seleciona em uma lista predefinida (Mapeamento do Campus) o local onde o objeto foi achado/deixado.
4. O usuário envia o formulário.
5. O sistema publica o item no mural e fornece na tela de confirmação um "Link de Gerenciamento" exclusivo, avisando que ele pode usar esse link no futuro ou o próprio aparelho atual para apagar a postagem.

**1.3 Reportar Item Perdido**
1. O usuário clica no botão para criar um alerta de item que perdeu.
2. O usuário fornece detalhes vitais sobre o item desaparecido (descrição, características, onde suspeita ter perdido).
3. O usuário envia o formulário.
4. O sistema publica o alerta no mural, exibindo a tela de confirmação com o "Link de Gerenciamento".

**1.4 Interagir na Publicação (Chat Público)**
1. O usuário encontra uma postagem de interesse no mural e clica para expandi-la/ver mais detalhes.
2. Na página específica do item, o usuário acessa a seção de comentários abertos.
3. O usuário digita uma dúvida ou indicação e envia.
4. O comentário fica publicamente visível na thread do item, permitindo que quem postou e outros visitantes conversem abertamente.

**1.5 Encerrar Publicação (Devolvido/Resolvido)**
1. O autor da postagem decide que o assunto foi resolvido (o dono encontrou o item).
2. O usuário acessa a sua postagem pelo mesmo navegador usado na criação (reconhecimento automático) ou utiliza o Link de Gerenciamento que foi gerado.
3. O usuário clica na opção "Encerrar / Marcar como Resolvido".
4. O sistema exclui a postagem do mural e apaga automaticamente todo o chat de comentários associado a ela, liberando espaço no banco de dados.

---

### 2. Administrador

**2.1 Autenticar-se no Painel**
1. O administrador acessa a rota de login oculta.
2. O administrador preenche suas credenciais seguras.
3. O sistema aprova as credenciais, estabelece uma sessão segura (Autenticação Nativa Rails) e redireciona o administrador para o painel interno.

**2.2 Acompanhar Métricas (Dashboard)**
1. O administrador acessa a página principal do painel.
2. O sistema exibe um dashboard com estatísticas e gráficos relevantes (itens resolvidos, locais com mais ocorrências, etc.).

**2.3 Moderar Publicações**
1. O administrador acessa a visualização gerencial que contém todas as postagens ativas no banco de dados.
2. O administrador identifica publicações contendo spam, ofensas ou postagens esquecidas há muitos meses.
3. O administrador deleta as postagens indesejadas.
4. O sistema apaga os itens e também limpa todo o chat/comentários de cada um deles simultaneamente.

---

## Observações e Premissas
- **PWA (Progressive Web App)**: A plataforma poderá ser instalada diretamente no dispositivo móvel do usuário para acesso rápido.
- **Identidade Visual**: A plataforma deve exibir um rodapé persistente com a assinatura "Desenvolvido por arthur" ligada ao portfólio (arthurrv.dev).
- **Sem Intermédio de Encontros Pessoais**: Por segurança, o sistema orientará ativamente o autor da postagem "Achado" a depositar o item em pontos conhecidos (colegiados, biblioteca, guarita), não possuindo sistema de mensagens diretas e privadas para evitar riscos.
- **Fricção Zero e Autoridade Local**: Ao atrelar os poderes de exclusão da postagem ao cookie/cache do navegador ou ao link gerado no ato, o sistema resolve a necessidade de gestão de postagens (update/delete) sem exigir um banco de contas de usuários (fricção zero).
- **Limpeza em Cascata**: O ato de encerrar a postagem deletar seus respectivos comentários é vital. Ele desincentiva o uso do espaço como rede social estagnada e foca o banco de dados e os recursos de processamento apenas no que está ativamente perdido ou aguardando recolhimento.
- **Limpeza Automática (Ciclo de Vida)**: Para manter a relevância do mural e evitar acúmulo de dados desnecessários, publicações e todos os seus comentários associados são permanentemente excluídos de forma automática após 15 dias corridos da sua criação.
