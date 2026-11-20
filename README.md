# QA Feature Test (QA Portfolio MVP)

Repositório estruturado com foco em **Quality Assurance (QA)** e boas práticas de engenharia de software, servindo como base robusta para automação de testes (E2E, API e Performance) e projetos full-stack baseados em arquitetura limpa.

## 🚀 Tecnologias Utilizadas
* **Backend:** Laravel 11 (PHP 8.3)
* **Frontend:** Vue 3 + Vite + TailwindCSS (via Laravel Breeze)
* **Banco de Dados:** PostgreSQL 16
* **Infraestrutura:** Docker & Docker Compose (com Nginx como proxy reverso)

## 📦 Arquitetura dos Containers
O ambiente é totalmente isolado e orquestrado em containers independentes:
1. **`app`**: PHP-FPM rodando o núcleo da aplicação Laravel.
2. **`nginx`**: Servidor web que direciona o tráfego HTTP da porta `8000` para o PHP.
3. **`db`**: Instância dedicada do PostgreSQL com Healthcheck configurado para evitar falhas de concorrência.
4. **`node`**: Ambiente Node.js isolado para compilação de assets via Vite.

---

## ⚙️ Como Rodar o Projeto (Quick Start)

Não é necessário ter PHP, Node ou PostgreSQL instalados localmente na sua máquina — apenas o **Docker** e o **Make**.

### 1. Clonar o repositório

git clone [https://github.com/henriquesagaz/qa-feature-test.git](https://github.com/henriquesagaz/qa-feature-test.git)

### 2. Executar o setup automático

* cd qa-feature-test
* make setup

### 3. Acessar a aplicação

* **Aplicação Web:** http://localhost:8000
* **Servidor de Assets (Vite):** http://localhost:5173

### 🛠️ Comandos úteis do Makefile

* **make up** — Inicia os containers em segundo plano.
* **make down** — Para e remove os containers ativos.
* **make test** — Executa a suíte de testes unitários/feature.
* **make fresh-db** — Reseta o banco de dados e roda as migrações/seeders novamente.
