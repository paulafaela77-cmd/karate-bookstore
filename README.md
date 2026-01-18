# 📘 Automação API BookStore – Karate DSL

## 📌 Descrição
Projeto de automação de testes da **API BookStore** utilizando **Karate DSL**, desenvolvido como **desafio técnico**, cobrindo endpoints de **Account** e **BookStore**, com cenários de sucesso e falha.

API utilizada:
https://bookstore.demoqa.com/swagger/

---

## 🛠️ Tecnologias Utilizadas
- Java
- Maven
- Karate DSL
- JUnit 5

---
## 📁 Estrutura do Projeto

karate-bookstore
├── pom.xml
├── README.md
├── src
│   ├── main
│   └── test
│       ├── java
│       │   └── runners
│       │       └── TestRunner.java
│       └── resources
│           ├── bookstore
│           │   ├── account.feature
│           │   ├── auth.feature
│           │   └── bookstore.feature
│           └── karate-config.js
└── target


## 🔐 Autenticação
- O token é gerado através do endpoint:
- A geração do token está centralizada no arquivo `auth.feature`.
- O token é reutilizado nas demais features utilizando `callonce`.

---

## 📋 Cenários Automatizados

### Account
- Criar usuário (sucesso)
- Criar usuário inválido (falha)
- Excluir usuário inexistente (falha)

### BookStore
- Listar livros (GET /Books)
- Buscar livro por ISBN (GET /Book)
- Captura dinâmica de ISBN a partir da listagem de livros

---

## ▶️ Execução dos Testes

Para executar os testes, utilize o comando abaixo na raiz do projeto:

```bash
mvn test
target/karate-reports/karate-summary.html

---


