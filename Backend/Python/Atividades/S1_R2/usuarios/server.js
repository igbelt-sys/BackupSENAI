const express = require('express');

const app = express();
const PORT = 3001;
const ProjectName = 'Servidor de Usuarios';

app.get('/', (_request, response) => {
  response.send(`${ProjectName} ativo na porta ${PORT}.`);
});

app.listen(PORT, () => {
  console.log(`${ProjectName} iniciado com sucesso na porta ${PORT}.`);
});
