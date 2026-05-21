const express = require('express');
const path = require('path');
const db = require('./db');

const app = express();
const PORT = 3000;
const publicDir = path.join(__dirname, 'public');

let tarefas = [];
let proximoIdTarefa = 1;

function criarErro(status, mensagem) {
  const erro = new Error(mensagem);
  erro.status = status;
  return erro;
}

function validarId(valor) {
  const id = Number(valor);

  if (!Number.isInteger(id) || id <= 0) {
    return null;
  }

  return id;
}

app.use(express.json());

app.use((request, _response, next) => {
  console.log(`[${request.method}] ${request.url}`);
  next();
});

app.get('/', (_request, response) => {
  response.sendFile(path.join(publicDir, 'index.html'));
});

app.use(express.static(publicDir));

app.get('/hello', (_request, response) => {
  response.send('Ol\u00e1, Mundo!');
});

app.get('/tarefas', (_request, response) => {
  response.json(tarefas);
});

app.post('/tarefas', (request, response, next) => {
  const { nome } = request.body;

  if (!nome || typeof nome !== 'string' || !nome.trim()) {
    return next(criarErro(400, 'Informe um nome valido para a tarefa.'));
  }

  const novaTarefa = {
    id: proximoIdTarefa,
    nome: nome.trim(),
  };

  tarefas.push(novaTarefa);
  proximoIdTarefa += 1;
  return response.status(201).json(novaTarefa);
});

app.delete('/tarefas/:id', (request, response, next) => {
  const id = validarId(request.params.id);

  if (!id) {
    return next(criarErro(400, 'ID de tarefa invalido.'));
  }

  const tarefaExiste = tarefas.some((tarefa) => tarefa.id === id);

  if (!tarefaExiste) {
    return next(criarErro(404, 'Tarefa nao encontrada.'));
  }

  tarefas = tarefas.filter((tarefa) => tarefa.id !== id);
  return response.json({ mensagem: 'Tarefa removida com sucesso.' });
});

app.get('/usuarios', (_request, response) => {
  response.json(db.buscarTodosUsuarios());
});

app.post('/usuarios', (request, response, next) => {
  const { nome } = request.body;

  if (!nome || typeof nome !== 'string' || !nome.trim()) {
    return next(criarErro(400, 'Informe um nome valido para o usuario.'));
  }

  const novoUsuario = db.adicionarUsuario(nome.trim());
  return response.status(201).json(novoUsuario);
});

app.get('/usuarios/:id', (request, response, next) => {
  const id = validarId(request.params.id);

  if (!id) {
    return next(criarErro(400, 'ID de usuario invalido.'));
  }

  const usuario = db.buscarUsuarioPorId(id);

  if (!usuario) {
    return next(criarErro(404, 'Usuario nao encontrado.'));
  }

  return response.json(usuario);
});

app.put('/usuarios/:id', (request, response, next) => {
  const id = validarId(request.params.id);
  const { nome } = request.body;

  if (!id) {
    return next(criarErro(400, 'ID de usuario invalido.'));
  }

  if (!nome || typeof nome !== 'string' || !nome.trim()) {
    return next(criarErro(400, 'Informe um nome valido para o usuario.'));
  }

  const usuarioAtualizado = db.atualizarUsuario(id, nome.trim());

  if (!usuarioAtualizado) {
    return next(criarErro(404, 'Usuario nao encontrado.'));
  }

  return response.json(usuarioAtualizado);
});

app.delete('/usuarios/:id', (request, response, next) => {
  const id = validarId(request.params.id);

  if (!id) {
    return next(criarErro(400, 'ID de usuario invalido.'));
  }

  const usuarioRemovido = db.deletarUsuario(id);

  if (!usuarioRemovido) {
    return next(criarErro(404, 'Usuario nao encontrado.'));
  }

  return response.json({ mensagem: 'Usuario removido com sucesso.' });
});

app.use((erro, _request, response, _next) => {
  const status = erro.status || 500;
  const mensagem = erro.message || 'Erro interno do servidor.';

  response.status(status).json({ mensagem });
});

app.listen(PORT, () => {
  console.log(`Servidor iniciado com sucesso na porta ${PORT}.`);
});
