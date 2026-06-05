# Tarefa 4.0: Interatividade: Controle de Caracteres

> **Referências obrigatórias**: Antes de iniciar, leia `prd.md` e `techspec.md` desta pasta. A tarefa será invalidada sem essa leitura.

## Design de Referência
Ver `ai-sdd/prd-engajamento-comunitario/design.md`. Telas desta task:
- #1 Detalhes com Chat — Origem: Paper — Ref: `PC-0`
- #2 Detalhes com Chat — Origem: Paper — Ref: `RG-0`

## Visão Geral

O bloqueio interativo em tempo real evita que os usuários tentem enviar dados ao servidor se o texto exceder 280 caracteres, melhorando significativamente a UI e oferecendo um senso de limitação do ambiente de chat. Construiremos via Stimulus Controller.

## Requisitos Atendidos

- RF-003: Limite de 280 caracteres
- RF-007: Interface Desktop e Mobile Responsive (feedback de progresso da digitação visual)

## Conformidade com Standards

- **AGENTS.md**: "Sem JS inline. Toda interatividade via Stimulus controllers". "kebab-case no HTML, snake_case no arquivo".

## Subtarefas

- [x] 4.1 Gerar controller stimulus via terminal: `bin/rails generate stimulus character_counter`.
- [x] 4.2 Ligar controller (`data-controller="character-counter"`) ao formulário de `_form.html.erb`.
- [x] 4.3 Desenvolver em JavaScript o target que atualizará o texto "X/280".
- [x] 4.4 Garantir a mudança de cor do contador (via classes Tailwind) e disable do botão `Submit` se o limite exceder.

## Detalhes de Implementação

- **Pontos de atenção**: Trate casos onde os usuários colam um texto gigante no Input, verificando tanto pelo evento de teclado `keyup/input` quanto colagem `paste`. O reset do formulário (Tarefa 3) também precisa re-resetar este controller para "0/280" após envio bem-sucedido.

## Critérios de Sucesso

- [x] Usuário não consegue clicar no botão de "Enviar" com o limite de caracteres estourado.
- [x] Contador dinâmico atualiza instantaneamente para refletir o texto no HTML.
- [x] Formulário pós-submissão limpa o texto e volta para `0/280`.

## Testes

> **Obrigatório**: Crie e execute todos os testes antes de considerar a tarefa finalizada.

### Testes E2E (Capybara)
- [x] Digitar um texto de 300 letras no campo `<textarea>` da interface e validar que o botão submeter ficará desabilitado (Capybara `expect(page).to have_button('...', disabled: true)`).

## Arquivos Relevantes

- `app/javascript/controllers/character_counter_controller.js` — Novo — Lógica interativa.
- `app/views/comments/_form.html.erb` — Modificado — Bind dos alvos de dados (targets) para Stimulus.

## Dependências

- Tarefa 3.0: UI e Tempo Real: Turbo Streams — Precisa existir a caixa de input base para poder atracar o controlador.
