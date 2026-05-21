const express = require("express");

const app = express();
app.use(express.json());

const PORT = 3000;

// Banco em memoria
let tasks = [];

//rotas
// metodo get 
app.get("/tasks", (req, res) => {
  res.json(tasks);
});

// metodo post
app.post("/tasks", (req, res) => {
  const { titulo } = req.body;

  if (typeof titulo !== "string" || !titulo.trim()) {
    return res.status(400).json({ erro: "Titulo obrigatorio" });
  }

  const novaTask = {
    id: Date.now(),
    titulo: titulo.trim(),
    concluida: false,
  };

  tasks.push(novaTask);

  res.status(201).json(novaTask);
});

// metodo put 
app.put("/tasks/:id", (req, res) => {
  const id = Number(req.params.id);
  const { titulo, concluida } = req.body;

  if (Number.isNaN(id)) {
    return res.status(400).json({ erro: "ID invalido" });
  }

  const task = tasks.find((t) => t.id === id);

  if (!task) {
    return res.status(404).json({ erro: "Nao encontrada" });
  }

  if (titulo !== undefined) {
    if (typeof titulo !== "string" || !titulo.trim()) {
      return res.status(400).json({ erro: "Titulo invalido" });
    }

    task.titulo = titulo.trim();
  }

  if (concluida !== undefined) {
    if (typeof concluida !== "boolean") {
      return res.status(400).json({ erro: "Concluida deve ser true ou false" });
    }

    task.concluida = concluida;
  }

  res.json(task);
});

// metodo delete
app.delete("/tasks/:id", (req, res) => {
  const id = Number(req.params.id);

  if (Number.isNaN(id)) {
    return res.status(400).json({ erro: "ID invalido" });
  }

  const tamanhoAntes = tasks.length;

  tasks = tasks.filter((t) => t.id !== id);

  if (tasks.length === tamanhoAntes) {
    return res.status(404).json({ erro: "Nao encontrada" });
  }

  res.json({ mensagem: "Deletada" });
});

// inciar
app.listen(PORT, () => {
  console.log(`API rodando em http://localhost:${PORT}`);
});
