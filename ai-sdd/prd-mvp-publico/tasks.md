# Tarefas de Implementação - MVP Público

## Referências

- **PRD**: `prd.md`
- **Tech Spec**: `techspec.md`
- **Design**: `design.md`

## Resumo

Decomposição funcional para a entrega do MVP de Achados e Perdidos com foco em fricção zero (sem contas), usando ActiveStorage com limite estrito e Hotwire para mural em tempo real.

- **Total de tarefas**: 6
- **Requisitos cobertos**: RF-001 a RF-011

## Tarefas

| # | Tarefa | Arquivo | Deps | Status |
|---|--------|---------|------|--------|
| 1.0 | Configuração da Base e Modelagem de Dados | [tasks/1_task.md](tasks/1_task.md) | — | ✅ |
| 2.0 | Criação e Autorização com Cookies | [tasks/2_task.md](tasks/2_task.md) | 1.0 | ✅ |
| 3.0 | Mural Principal e Tempo Real | [tasks/3_task.md](tasks/3_task.md) | 2.0 | ✅ |
| 4.0 | Tela de Detalhes e Link de Gerenciamento | [tasks/4_task.md](tasks/4_task.md) | 2.0 | ✅ |
| 5.0 | Resolução Segura e Recuperação de Autoridade | [tasks/5_task.md](tasks/5_task.md) | 4.0 | ✅ |
| 6.0 | Buscas e Filtros no Mural | [tasks/6_task.md](tasks/6_task.md) | 3.0 | ✅ |

**Legenda**: ⬜ Pendente · 🔄 Em andamento · ✅ Concluída

## Ordem de Execução

```text
1.0 → 2.0 → 3.0 → 6.0
         ↘ 4.0 → 5.0
```
