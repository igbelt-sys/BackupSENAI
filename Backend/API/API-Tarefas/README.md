# API de Tarefas

Esta e uma API simples de tarefas feita em Node.js com Express.

O objetivo dela e praticar:

- criacao de rotas
- uso dos metodos HTTP
- envio e leitura de JSON
- operacoes basicas de CRUD

## O que foi usado

Neste projeto foi usado:

- `Node.js` para executar o JavaScript no servidor
- `Express` para criar a API de forma mais facil
- `express.json()` para permitir receber dados em JSON no corpo da requisicao

## Como a API funciona

As tarefas ficam salvas em memoria em um array chamado `tasks`.

Cada tarefa possui:

- `id`: identificador da tarefa
- `titulo`: nome da tarefa
- `concluida`: informa se a tarefa foi concluida ou nao

Exemplo de tarefa:

```json
{
  "id": 1775734021485,
  "titulo": "Estudar para materias do Jorge",
  "concluida": false
}
```

## Como executar

Instale as dependencias:

```bash
npm install
```

Depois rode o servidor:

```bash
node API/API-Tarefas/tasks.js
```

Se estiver tudo certo, aparecera:

```bash
API rodando em http://localhost:3000
```

## Rotas e metodos

### GET /tasks

Lista todas as tarefas cadastradas.

URL:

```text
http://localhost:3000/tasks
```

Resposta esperada:

```json
[]
```

Ou:

```json
[
  {
    "id": 1775734021485,
    "titulo": "Estudar para materias do Jorge",
    "concluida": false
  },
  {
    "id": 1775734038216,
    "titulo": "Estudar para materias do Diogo",
    "concluida": false
  },
  {
    "id": 1775734067664,
    "titulo": "Estudar para materias do SESI",
    "concluida": false
  },
  {
    "id": 1775734081962,
    "titulo": "Jogar Rocket league",
    "concluida": true
  }
]
```

### POST /tasks

Cria uma nova tarefa.

URL:

```text
http://localhost:3000/tasks
``` 

Body JSON:

```json
{
  "titulo": "Estudar para materias do Jorge"
}
```

Resposta esperada:

```json
{
  "id": 1775734021485,
  "titulo": "Estudar para materias do Jorge",
  "concluida": false
}
```

Se o titulo nao for enviado:

```json
{
  "erro": "Titulo obrigatorio"
}
```

### PUT /tasks/:id

Atualiza uma tarefa existente.

URL:

```text
http://localhost:3000/tasks/1775734081962
```

Body JSON:

```json
{
  "titulo": "Jogar Rocket League com amigos",
  "concluida": true
}
```

Resposta esperada:

```json
{
  "id": 1775734081962,
  "titulo": "Jogar Rocket League com amigos",
  "concluida": true
}
```

Possiveis erros:

```json
{
  "erro": "ID invalido"
}
```

```json
{
  "erro": "Nao encontrada"
}
```

### DELETE /tasks/:id

Remove uma tarefa pelo `id`.

URL:

```text
http://localhost:3000/tasks/1775734038216
```

Resposta esperada:

```json
{
  "mensagem": "Deletada"
}
```

Possiveis erros:

```json
{
  "erro": "ID invalido"
}
```

```json
{
  "erro": "Nao encontrada"
}
```

## Como testar no Postman

1. Rode o servidor com `node API/API-Tarefas/tasks.js`
2. Abra o Postman
3. Crie uma requisicao nova
4. Escolha o metodo: `GET`, `POST`, `PUT` ou `DELETE`
5. Digite a URL da rota
6. Para `POST` e `PUT`, abra a aba `Body`
7. Escolha `raw`
8. Selecione `JSON`
9. Envie a requisicao

## Observacao
Todos os dados enviados para o servidor, vão ser perdidos ao reiciar 