# Tarefa 4.0: Configurações PWA e Rodapé Global

**Objetivo**: Habilitar a instalação do sistema no mobile e inserir a identidade visual global.

**Requisitos**:
- Em `app/views/pwa/manifest.json.erb`, certificar de definir `theme_color` como `#4F46E5`.
- Habilitar o `offline.html.erb` caso necessário para o Service Worker, ou adaptar a rota PWA offline com o layout aprovado (`TG-0`).
- No layout principal `app/views/layouts/application.html.erb`, inserir no final da tela um footer contendo "Desenvolvido por Arthur" vinculando para a URL solicitada (`https://arthurrv.dev`).
- Garantir que essa alteração reflita em todas as visões (públicas e possivelmente no layout de login gerado).

**Arquivos previstos**:
- `app/views/pwa/manifest.json.erb`
- `app/views/pwa/offline.html.erb` (opcional dependendo de como o Rails 8 gerar o worker default)
- `app/views/layouts/application.html.erb`

**Critérios de Aceite**:
- Um link responsivo "Desenvolvido por Arthur" aparece em todas as telas principais sem quebrar os visuais em dispositivos móveis.
- A requisição `GET /manifest.json` está formatada corretamente.
- A cor primária `#4F46E5` se reflete nos metadados do PWA.
