# Roadmap de Implementação: Achados UESC

## Visão Geral
Plano de desenvolvimento sequencial estruturado em 4 fases, priorizando o alcance de um MVP (Produto Mínimo Viável) 100% funcional e aprovado por testes locais na primeira semana de trabalho.

## Fases Numeradas

### Fase 1: Fundação e Domínio Base
- **Objetivo**: Preparar a fundação de dados para suportar itens, validações e uploads.
- **Entregas**:
  - Estrutura do banco de dados (modelos para Publicações Achados/Perdidos) criada.
  - Sistema de upload e processamento de imagens (em ambiente local) estabelecido.
  - Lógica de segurança (geração de Link de Gerenciamento e persistência de autoria local) desenvolvida.

### Fase 2: MVP Público (Meta da Semana 1)
- **Objetivo**: Completar os fluxos críticos dos visitantes para entregar a proposta de valor principal.
- **Entregas**:
  - Interface do "Mural" listando as publicações ativas.
  - Formulário para "Reportar Item Achado" em funcionamento.
  - Formulário para "Reportar Item Perdido" em funcionamento.
  - Motor de busca e filtros de categorização aplicados na interface.
  - Mecanismo para "Encerrar Publicação" via Link de Gerenciamento ativo.
  - Suite de testes locais passando para 100% dos fluxos acima.

### Fase 3: Engajamento Comunitário (Pós-MVP)
- **Objetivo**: Adicionar recursos secundários de interação e auxílio social às postagens.
- **Entregas**:
  - Exibição de comentários (chat público) na visualização detalhada da postagem.
  - Funcionalidade para visitantes inserirem comentários na postagem.
  - Gatilho automático de exclusão em cascata (apagar chat) quando a postagem for encerrada.

### Fase 4: Administração e Defesa (Pós-MVP)
- **Objetivo**: Implementar ferramentas internas de controle de qualidade e integridade sistêmica.
- **Entregas**:
  - Rota de autenticação de administrador (oculta) implantada.
  - Painel de moderação com opção de forçar a exclusão de postagens abusivas.
  - Ativação de restrições automatizadas (*Rate Limiting*) para impedir postagens em massa pelo mesmo dispositivo.

### Fase 5: Evolução e Experiência Avançada (Pós-MVP)
- **Objetivo**: Refinar a interface, melhorar a experiência em dispositivos móveis e robustecer a segurança administrativa.
- **Entregas**:
  - Migração da autenticação Admin para sessões nativas (Rails 8 Authentication).
  - Dashboard de Métricas Administrativas.
  - Inserção de locais pré-definidos (Mapeamento do Campus) nos formulários.
  - Transformação da plataforma em PWA (Progressive Web App).
  - Atualização visual com rodapé de créditos do desenvolvedor ("Desenvolvido por arthur" com link para portfólio).

## Ordem de Dependências
A execução segue um caminho linear sem divisões de equipe (trabalho sequencial).

```text
[Fase 1: Fundação e Domínio Base]
                │
                ▼
      [Fase 2: MVP Público]  ──── (Marco da 1ª Semana / Produto Validado Localmente)
                │
                ▼
[Fase 3: Engajamento Comunitário]
                │
                ▼
 [Fase 4: Administração e Defesa]
                │
                ▼
 [Fase 5: Evolução e Experiência]
```

## Critérios de Priorização
1. **Valor Rápido**: O usuário deve conseguir publicar e buscar itens o mais cedo possível (Fase 2); sem isso, as demais fases perdem o sentido.
2. **Isolamento e Estabilidade**: Todo o desenvolvimento prioriza o sucesso perante testes isolados rodando puramente no ambiente local antes de qualquer integração pesada ou deploy na web.
3. **Desenvolvimento Linear**: Fazer uma coisa de cada vez, do backend ao frontend, testando exaustivamente antes de começar o próximo fluxo.

## Estimativa de Esforço

| Fase | Título | Complexidade | Estimativa Relativa | Status |
|---|---|---|---|---|
| **Fase 1** | Fundação e Domínio Base | Baixa | ~ 1 a 2 dias | ✅ Concluída |
| **Fase 2** | MVP Público | Média | ~ 3 a 4 dias | ✅ Concluída |
| **Fase 3** | Engajamento Comunitário | Baixa | ~ 1 a 2 dias | ✅ Concluída |
| **Fase 4** | Administração e Defesa | Média | ~ 2 a 3 dias | ✅ Concluída |
| **Fase 5** | Evolução e Experiência | Média | ~ 3 a 5 dias | ⬜ Pendente |
