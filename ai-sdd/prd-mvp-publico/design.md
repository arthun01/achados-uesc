# Design Visual: MVP Público

Este documento consolida os artboards criados para o MVP do Achados UESC. O design foi feito inteiramente de forma responsiva (mobile-first), utilizando o Paper Desktop.

## Telas

| # | Tela | RF cobertos | Breakpoint | Origem | Referência |
|---|------|-------------|-----------|--------|-----------|
| 1 | Mural Principal | RF-001, RF-002, RF-003, RF-004, RF-005 | mobile | Paper | `1-0` — `mvp-publico / Mural (Index) / mobile` |
| 2 | Reportar Achado | RF-006, RF-007, RF-008 | mobile | Paper | `1B-0` — `mvp-publico / Reportar Achado (Form) / mobile` |
| 3 | Reportar Perdido | RF-006, RF-008 | mobile | Paper | `2B-0` — `mvp-publico / Reportar Perdido (Form) / mobile` |
| 4 | Detalhes e Gerenciamento | RF-009, RF-010, RF-011 | mobile | Paper | `31-0` — `mvp-publico / Detalhes e Gerenciamento (Show) / mobile` |

## Notas de Design e Decisões de UX

- **Mobile-First Estrito:** As telas foram projetadas no formato 390x844. A versão desktop deverá manter os containers centralizados para evitar telas excessivamente largas, respeitando a experiência mobile predominante.
- **Fricção Zero (Sem Login):** Para garantir que os autores consigam gerenciar suas postagens depois, na tela de "Detalhes e Gerenciamento", introduzimos uma seção dedicada ao Link de Gerenciamento, educando o usuário a copiar a URL.
- **Segurança Passiva:** 
  - Nos formulários, incluímos blocos textuais (`bg-red-50`) bem destacados, forçando a leitura sobre o aviso de que a UESC e a plataforma não se responsabilizam pelos encontros físicos.
  - O checkbox de concordância para quem reporta um Achado garante que a pessoa compreenda as orientações (ex: deixar nas guaritas).
- **Paleta de Cores Funcional:** 
  - "Achado" utiliza tons de verde (`green-600` / `bg-green-100`) trazendo o sentimento de algo resolvido.
  - "Perdido" utiliza tons de laranja (`orange-600` / `bg-orange-100`) indicando alerta.
  - Botões de ações principais seguem essa padronização para criar rápido reconhecimento mental no uso diário.
