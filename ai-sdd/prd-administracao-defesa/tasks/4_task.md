# Tarefa 4.0: Defesas de Rede (Rate Limiting)

## Visão Geral
Para fechar o escopo de defesa, aplicaremos restrições de "Rate Limiting" na rota crítica de criação de postagens no mural público para impedir ataques de saturação (bots publicando 100 itens por segundo).

## Subtarefas
- [ ] 4.1 Adicionar limite de requisição nativo do Rails no `PublicationsController#create`: `rate_limit to: 5, within: 15.minutes, by: -> { request.remote_ip }`. (Limitar por IP, já que não temos usuários registrados, ou Token de Autor).
- [ ] 4.2 Lidar com a renderização caso o usuário exceda o limite. O Rails 8 injeta um cabeçalho e lança `RateLimitExceeded`. Criar uma view de erro customizada para "Muitas requisições".
- [ ] 4.3 Testar usando Minitest (forçar 6 requests) e garantir que a 6ª retorna status `429 Too Many Requests`.

## Critérios de Sucesso
- Tentativas abusivas falham bloqueadas antes da interação com o banco de dados.
- O rate limit reage elegantemente (status HTTP 429).
