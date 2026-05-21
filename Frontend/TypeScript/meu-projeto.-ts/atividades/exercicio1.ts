interface Usuario {
  id: number;
  nome: string;
  email: string;
  isAdmin: boolean;
}

function renderizarPerfil(usuario: Usuario): void {
  const tipoUsuario = usuario.isAdmin
    ? "Usuario Administrador" //"?" quer dizer "se for verdade, então"
    : "Usuario Comum"; //":" quer dizer "se for falso, então"

  console.log(`${tipoUsuario}: ${usuario.nome} (${usuario.email})`);
}

const usuarioAdmin: Usuario = {
  id: 1,
  nome: "igor",
  email: "igor@email.com",
  isAdmin: true,
};

const usuarioComum: Usuario = {
  id: 2,
  nome: "enzo",
  email: "enzo@email.com",
  isAdmin: false,
};

renderizarPerfil(usuarioAdmin);
renderizarPerfil(usuarioComum);
