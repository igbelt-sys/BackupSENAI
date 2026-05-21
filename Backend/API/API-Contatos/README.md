# API de Contatos

---

## Descricao

Esta API foi feita com Node.js e Express.

Ela permite:

- listar contatos de um grupo
- adicionar contatos
- atualizar contatos
- remover contatos

Os dados sao armazenados no arquivo `contatos.json`.

---

## Arquivos

`server.js`

Arquivo principal da API.

`contatos.json`

Arquivo onde os contatos sao salvos.

---

## Como executar

Abra o terminal na pasta do projeto e execute:

node API/API-Contatos/server.js

Se estiver funcionando, a API exibira a mensagem:

API rodando em 3000

---

## Endereco da API

http://localhost:3000

---

## Estrutura dos dados

O arquivo `contatos.json` guarda os grupos e os contatos.

Exemplo:

{
  "alunos": [
    {
      "nome": "maria silva",
      "telefone": "12213213231"
    }
  ],
  "professores": [
    {
      "nome": "diogo",
      "telefone": "12312312374882"
    }
  ]
}

---

## Rotas

### 1. Listar contatos de um grupo

Metodo:

GET /contatos/:grupo

Exemplo:

GET http://localhost:3000/contatos/alunos

Resposta:

[
  {
    "nome": "maria silva",
    "telefone": "12213213231"
  }
]

---

### 2. Adicionar contato

Metodo:

POST /contatos/:grupo

Exemplo:

POST http://localhost:3000/contatos/alunos

Body:

{
  "nome": "Joao",
  "telefone": "11999999999"
}

Resposta:

{
  "message": "Contato adicionado com sucesso",
  "contato": {
    "nome": "Joao",
    "telefone": "11999999999"
  }
}

---

### 3. Atualizar contato

Metodo:

PUT /contatos/:grupo/:index

Exemplo:

PUT http://localhost:3000/contatos/alunos/0

Body:

{
  "nome": "Maria Atualizada",
  "telefone": "11888888888"
}

Resposta:

{
  "message": "Contato atualizado com sucesso",
  "contato": {
    "nome": "Maria Atualizada",
    "telefone": "11888888888"
  }
}

---

### 4. Remover contato

Metodo:

DELETE /contatos/:grupo/:index

Exemplo:

DELETE http://localhost:3000/contatos/alunos/0

Resposta:

{
  "message": "Contato removido com sucesso",
  "contato": {
    "nome": "Maria Atualizada",
    "telefone": "11888888888"
  }
}

---

## Erros possiveis

Grupo nao encontrado:

{
  "error": "Grupo nao encontrado"
}

Contato nao encontrado:

{
  "error": "Contato nao encontrado"
}

Nome e telefone sao obrigatorios:

{
  "error": "Nome e telefone sao obrigatorios"
}

---

## Como testar

Voce pode testar com:

- navegador para requisicoes GET
- Postman
- Insomnia
- PowerShell

Exemplo:

http://localhost:3000/contatos/alunos

---

## Observacao

O `index` usado nas rotas `PUT` e `DELETE` representa a posicao do contato dentro do array.

Exemplo:

- `0` primeiro contato
- `1` segundo contato
- `2` terceiro contato
