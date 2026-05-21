let usuarios = [
  { id: 1, nome: 'Ana' },
  { id: 2, nome: 'Carlos' },
];

let proximoId = 3;

function buscarTodosUsuarios() {
  return usuarios;
}

function buscarUsuarioPorId(id) {
  return usuarios.find((usuario) => usuario.id === id);
}

function adicionarUsuario(nome) {
  const novoUsuario = {
    id: proximoId,
    nome,
  };

  usuarios.push(novoUsuario);
  proximoId += 1;
  return novoUsuario;
}

function atualizarUsuario(id, nome) {
  const usuario = buscarUsuarioPorId(id);

  if (!usuario) {
    return null;
  }

  usuario.nome = nome;
  return usuario;
}

function deletarUsuario(id) {
  const indice = usuarios.findIndex((usuario) => usuario.id === id);

  if (indice === -1) {
    return null;
  }

  const [usuarioRemovido] = usuarios.splice(indice, 1);
  return usuarioRemovido;
}

module.exports = {
  buscarTodosUsuarios,
  buscarUsuarioPorId,
  adicionarUsuario,
  atualizarUsuario,
  deletarUsuario,
};
