# 🔍 Achados UESC

Bem-vindo ao repositório oficial do **Achados UESC**! 🎓

Um web site responsivo desenhado exclusivamente para ajudar a comunidade acadêmica da **UESC (Universidade Estadual de Santa Cruz)** a encontrar objetos perdidos e divulgar itens encontrados no campus.

## 🎯 Objetivo e Público-Alvo

A vida no campus é agitada e perder um caderno, fone de ouvido ou até a garrafa de água é algo comum. O **Achados UESC** nasce como um painel de classificados rápido, anônimo e intuitivo para conectar quem achou a quem perdeu.

**Público-Alvo**: Estudantes, professores, funcionários e visitantes do campus da UESC.

## 🚀 Principais Funcionalidades

- 📝 **Postagem Rápida**: Divulgue um item achado ou reporte um objeto perdido em segundos.
- 📸 **Upload de Imagens**: Anexe fotos dos objetos para facilitar o reconhecimento visual.
- 📱 **Contato Opcional**: Possibilidade de o usuário disponibilizar o seu WhatsApp para contato direto com quem achou/perdeu o item.
- 🧹 **Ciclo de Vida Enxuto**: Postagens saem do ar e as fotos são deletadas permanentemente após 15 dias para economizar recursos (Soft Delete), mantendo apenas metadados textuais arquivados para fins de pesquisa.
- 📊 **Dashboard Administrativo**: Área protegida para administradores baixarem relatórios (CSV) para análise de dados estatísticos do último ano.
- 📱 **PWA (Progressive Web App)**: Instalável no celular para acesso rápido e direto como se fosse um aplicativo nativo.

## 🛠️ Stack Tecnológica

O Achados UESC foi construído com a vanguarda do ecossistema Ruby on Rails, priorizando o **The Rails Way**, evitando complexidades excessivas (como SPAs ou Node.js) e focando em estabilidade, performance e facilidade de manutenção.

- **Backend**: Ruby 4.0.2 e Ruby on Rails 8.1
- **Banco de Dados**: PostgreSQL
- **Frontend**: Hotwire (Turbo + Stimulus) e Tailwind CSS
- **Asset Pipeline**: Propshaft + Importmap (Zero Node.js/Webpack)
- **Background Jobs**: Solid Queue (Backed by Database, sem Redis)
- **Testes**: Minitest + Capybara (Testes E2E via Selenium)
- **Infra/Deploy**: Heroku (com PostgreSQL via Heroku Postgres)

## 💻 Ambiente de Desenvolvimento

Para rodar este projeto na sua máquina local, certifique-se de ter o Ruby e o PostgreSQL instalados (ou utilize Dev Containers).

1. Clone o repositório:
```bash
git clone https://github.com/arthurrv/achados-uesc.git
cd achados-uesc
```

2. Instale as dependências:
```bash
bundle install
```

3. Prepare o banco de dados (cria o banco, roda as migrations e aplica as seeds):
```bash
bin/rails db:prepare
```

4. Inicie o servidor local de desenvolvimento (inclui o compilador do Tailwind):
```bash
bin/dev
```

Acesse a aplicação em `http://localhost:3000`.

## 🧪 Rodando os Testes

O projeto conta com uma suíte de testes robusta. Para executar os testes unitários e de sistema, basta rodar:

```bash
bin/rails test          # Executa testes unitários e funcionais (Models, Controllers, Jobs)
bin/rails test:system   # Executa testes End-to-End no navegador (Capybara/Selenium)
```

Para checar os padrões de qualidade e segurança do código:
```bash
bin/rubocop -a          # Linter com autocorreção
bin/brakeman            # Scanner de vulnerabilidades
```

## 👨‍💻 Desenvolvedor
Este projeto foi idealizado e desenvolvido por **Arthur Ramos Vieira**.

## 📄 Licença
Licença a definir.
