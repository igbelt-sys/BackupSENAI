const prompt = require("prompt-sync")();

function consultarCEP() {
  let cep = prompt("Digite o CEP (somente numeros): ").trim();

  if (!/^\d{8}$/.test(cep)) {
    console.log("CEP invalido. Digite exatamente 8 numeros.");
    return;
  }

  const url = `https://viacep.com.br/ws/${cep}/json/`;

  fetch(url)
    .then((resposta) => resposta.json())
    .then((dados) => {
      if (dados.erro) {
        console.log("CEP nao encontrado.");
        return;
      }

      console.log("\nEndereco encontrado:");
      console.log(`CEP: ${dados.cep}`);
      console.log(`Logradouro: ${dados.logradouro}`);
      console.log(`Bairro: ${dados.bairro}`);
      console.log(`Cidade: ${dados.localidade}`);
      console.log(`Estado: ${dados.uf}`);
    })
    .catch((erro) => {
      console.log("Erro ao Acessar a API.");
      console.log(erro.message);
    });
}

consultarCEP();