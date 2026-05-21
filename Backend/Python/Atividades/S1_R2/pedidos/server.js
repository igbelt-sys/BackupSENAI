const express = require('express');

const app = express();
const PORT = 3003;
const ProjectName = 'Servidor de Pedidos';

app.get('/', (_request, response) => {
  response.send(`${ProjectName} ativo na porta ${PORT}.`);
});

app.listen(PORT, () => {
  console.log(`${ProjectName} iniciado com sucesso na porta ${PORT}.`);
});
