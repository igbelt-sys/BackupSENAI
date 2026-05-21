const fs = require("fs");
const prompt = require("prompt-sync")();

const ARQUIVO = "contatos.json";

function menu() {
  console.log("\nMenu de Contatos:");
  console.log("1 - Cadastrar contato");
  console.log("2 - Listar contatos");
  console.log("3 - Atualizar contato");
  console.log("4 - Excluir contato");
  console.log("5 - Sair");
}

function lerDados() {
  const dados = fs.readFileSync(ARQUIVO, "utf-8");
  const contatos = JSON.parse(dados || "[]");

  return contatos.map((contato) => ({
    nome: contato.nome || contato.Nome || "",
    telefone: contato.telefone || contato.Telefone || contato["Telefone:"] || "",
  }));
}

function salvarDados(contatos) {
  fs.writeFileSync(ARQUIVO, JSON.stringify(contatos, null, 2), "utf-8");
}

function listar() {
  const contatos = lerDados();

  if (contatos.length === 0) {
    console.log("Nenhum contato cadastrado.");
    return;
  }

  console.log("\nContatos:");
  contatos.forEach((contato, index) => {
    console.log(`${index + 1}. ${contato.nome} - ${contato.telefone}`);
  });
}

function adicionar() {
  const nome = prompt("Digite o nome do contato: ");
  const telefone = prompt("Digite o telefone do contato: ");
  const contatos = lerDados();

  contatos.push({ nome, telefone });
  salvarDados(contatos);
  console.log("Contato adicionado com sucesso.");
}

function atualizar() {
  const contatos = lerDados();

  if (contatos.length === 0) {
    console.log("Nenhum contato cadastrado.");
    return;
  }

  listar();
  const indexAtualizar = Number(prompt("Digite o ID do contato a ser atualizado: ")) - 1;

  if (indexAtualizar >= 0 && indexAtualizar < contatos.length) {
    const novoNome = prompt("Digite o novo nome do contato: ");
    const novoTelefone = prompt("Digite o novo telefone do contato: ");

    contatos[indexAtualizar] = { nome: novoNome, telefone: novoTelefone };
    salvarDados(contatos);
    console.log("Contato atualizado com sucesso.");
  } else {
    console.log("Indice invalido.");
  }
}

function excluir() {
  const contatos = lerDados();

  if (contatos.length === 0) {
    console.log("Nenhum contato cadastrado.");
    return;
  }

  listar();
  const indexExcluir = Number(prompt("Digite o ID do contato a ser excluido: ")) - 1;

  if (indexExcluir >= 0 && indexExcluir < contatos.length) {
    contatos.splice(indexExcluir, 1);
    salvarDados(contatos);
    console.log("Contato excluido com sucesso.");
  } else {
    console.log("Indice invalido.");
  }
}

function main() {
  let opcao;

  do {
    menu();
    opcao = prompt("Escolha uma opcao: ");

    switch (opcao) {
      case "1":
        adicionar();
        break;
      case "2":
        listar();
        break;
      case "3":
        atualizar();
        break;
      case "4":
        excluir();
        break;
      case "5":
        console.log("Saindo...");
        break;
      default:
        console.log("Opcao invalida!");
    }
  } while (opcao !== "5");
}

if (require.main === module) {
  main();
}

module.exports = { lerDados, salvarDados, listar, adicionar, atualizar, excluir, main };
