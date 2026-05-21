const fs = require("fs");
const prompt = require("prompt-sync")();

//menu principal
function menu() {
  console.log("\nMenu de Contatos:");
  console.log("1 - Cadastrar contato");
  console.log("2 - Listar contatos");
  console.log("3 - Atualizar contato");
  console.log("4 - Excluir contato");
  console.log("5 - Sair");
}

//funcao para escolher grupo
function escolherGrupo(){
    console.log ("\nTipo de Contato:");
    console.log("1 - Aluno");
    console.log("2 - Professor");

    const opcao = prompt("Escolha o tipo de contato: ");
    
    //leitura do json
    if (opcao === "1") return "Aluno";
    if (opcao === "2") return "Professor";
    console.log("Opção inválida. Contato será cadastrado como 'Aluno' por padrão.");
    return null;
}

//funcao para ler os dados do json
function lerDados() {
  const dados = fs.readFileSync("contatos.json", "utf-8");
  return JSON.parse(dados || "[]");
}

function salvarDados(dados){
    fs.writeFileSync("contatos.json", JSON.stringify(dados, null, 2), "utf-8");
}

//funcao adicionar 

function adicionar(){
    const grupo = escolherGrupo();
if (!grupo) return;
//se grupo for igual a nulll

const nome = prompt("Digite o nome do contato: ");
const telefone = prompt("Digite o telefone do contato: ");

const dados = lerDados();
dados[grupo].push({ nome, telefone });
salvarDados(dados);
}
//para listar 
function listar(){
    const grupo = escolherGrupo();
    if (!grupo) return;

    const dados = lerDados();
    console.log(`\nlista de ${grupo}s:`);
    dados[grupo].forEach((contato, index) => {
        console.log(`${index + 1}. ${contato.nome} - ${contato.telefone}`);
    });
}

//funcao atualizar
function atualizar(){
    const grupo = escolherGrupo();
    if (!grupo) return;

    const dados = lerDados();
    const index = parseInt(prompt("index do contato: "))-1;
    if (index >= 0 && index < dados[grupo].length) {
        const nome = prompt("Digite o novo nome do contato: ");
        const telefone = prompt("Digite o novo telefone do contato: ");
        dados[grupo][index] = { nome, telefone };
        salvarDados(dados);
    } else {
        console.log("Índice inválido.");
    }
}
// funcao deletar
function excluir(){
    const grupo = escolherGrupo();
    if (!grupo) return;

    const dados = lerDados();
    const index = parseInt(prompt("index do contato: "))-1;
    if (index >= 0 && index < dados[grupo].length) {
        dados[grupo].splice(index, 1);
        salvarDados(dados);
        console.log("Contato excluído com sucesso.");
    } else {
        console.log("Índice inválido.");
    }
}

//programa principal 
function  main(){
    let opcao;
    do {
        menu();
        opcao = prompt("Escolha uma opção: ");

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
                console.log("Opção inválida.");
        }
    } while (opcao !== "5");

 }