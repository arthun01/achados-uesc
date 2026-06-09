# Design — evolucao-experiencia

> Documento único de design desta feature. Consumido por `cria-techspec` e `executa-task`.

**Status:** Aprovado

**Ferramenta principal:** Paper

---

## Telas

| # | Tela | RF cobertos | Breakpoint | Origem | Referência |
|---|------|-------------|-----------|--------|-----------|
| 1 | Login Admin | RF-001, RF-002, RF-009 | desktop | Paper | `TD-0` — `evolucao-experiencia / Login Admin / desktop` |
| 2 | Dashboard Admin | RF-003, RF-009 | desktop | Paper | `TE-0` — `evolucao-experiencia / Dashboard Admin / desktop` |
| 3 | Formulário Atualizado | RF-004, RF-005, RF-009 | mobile | Paper | `TF-0` — `evolucao-experiencia / Formulário Atualizado / mobile` |
| 4 | Página Offline PWA | RF-008, RF-009 | mobile | Paper | `TG-0` — `evolucao-experiencia / Página Offline PWA / mobile` |

---

## Notas para a Tech Spec

- **Login Admin**: A interface de login foca na segurança para substituir o HTTP basic auth. O design já prevê os inputs de email e senha que integrarão com o sistema de autenticação nativa do Rails (`has_secure_password`).
- **Dashboard Admin**: Layout prevê o painel com métricas sumarizadas em cards (Postagens Ativas, Resolvidas, Visitas) e rankings (Top Locais, Top Categorias) que extrairão dados via agregações (count/group) diretamente no banco.
- **Formulário Atualizado (Mobile)**: Substituição dos campos livres para `select` nos campos "Categoria" e "Local onde foi deixado", visando uma entrada de dados estruturada no banco (enum).
- **Página Offline PWA (Mobile)**: Layout com a cor tema `#4F46E5`. Servirá como fallback offline no Service Worker (configurado em `app/views/pwa/offline.html.erb`).
- **Rodapé Global**: Implementado nas 4 telas como exemplo, deverá ser um componente global/partial no `application.html.erb` ou similar com o texto "Desenvolvido por Arthur" vinculando a `https://arthurrv.dev`.

## Notas para Implementação

- Os componentes existentes do UI de Admin devem ser reusados/adaptados, e a estrutura do dashboard construída usando a estrutura de grid e cards demonstrada no Paper.
- Os novos selects do formulário devem manter a mesma estilização (`border-radius`, paddings, e cor da borda `#d1d5db`) presentes hoje nos text fields, para integração harmônica.
- O header mobile agora incorpora de forma consistente a visualização offline com um fallback responsivo.
