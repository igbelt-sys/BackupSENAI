const express = require("express");
const fs = require("fs");
const path = require("path");

const app = express();
const PORT = 3000;
const ARQUIVO = path.join(__dirname, "contatos.json");

app.use(express.json());

function lerDados() {
  const dados = fs.readFileSync(ARQUIVO, "utf8");
  return JSON.parse(dados);
}

function salvarDados(dados) {
  fs.writeFileSync(ARQUIVO, JSON.stringify(dados, null, 2), "utf8");
}

app.get("/contatos/:grupo", (req, res) => {
  const { grupo } = req.params;
  const dados = lerDados();

  if (!dados[grupo]) {
    return res.status(404).json({ error: "Grupo nao encontrado" });
  }

  return res.json(dados[grupo]);
});

app.post("/contatos/:grupo", (req, res) => {
  const { grupo } = req.params;
  const { nome, telefone } = req.body;
  const dados = lerDados();

  if (!dados[grupo]) {
    return res.status(404).json({ error: "Grupo nao encontrado" });
  }

  if (!nome || !telefone) {
    return res.status(400).json({ error: "Nome e telefone sao obrigatorios" });
  }

  const novoContato = { nome, telefone };
  dados[grupo].push(novoContato);
  salvarDados(dados);

  return res.status(201).json({
    message: "Contato adicionado com sucesso",
    contato: novoContato,
  });
});

app.put("/contatos/:grupo/:index", (req, res) => {
  const { grupo } = req.params;
  const index = Number.parseInt(req.params.index, 10);
  const { nome, telefone } = req.body;
  const dados = lerDados();

  if (!dados[grupo]) {
    return res.status(404).json({ error: "Grupo nao encontrado" });
  }

  if (Number.isNaN(index) || index < 0 || index >= dados[grupo].length) {
    return res.status(404).json({ error: "Contato nao encontrado" });
  }

  if (!nome || !telefone) {
    return res.status(400).json({ error: "Nome e telefone sao obrigatorios" });
  }

  dados[grupo][index] = { nome, telefone };
  salvarDados(dados);

  return res.json({
    message: "Contato atualizado com sucesso",
    contato: dados[grupo][index],
  });
});

app.delete("/contatos/:grupo/:index", (req, res) => {
  const { grupo } = req.params;
  const index = Number.parseInt(req.params.index, 10);
  const dados = lerDados();

  if (!dados[grupo]) {
    return res.status(404).json({ error: "Grupo nao encontrado" });
  }

  if (Number.isNaN(index) || index < 0 || index >= dados[grupo].length) {
    return res.status(404).json({ error: "Contato nao encontrado" });
  }

  const removido = dados[grupo].splice(index, 1);
  salvarDados(dados);

  return res.json({
    message: "Contato removido com sucesso",
    contato: removido[0],
  });
});

app.listen(PORT, () => {
  console.log(`API rodando em ${PORT}`);
});
