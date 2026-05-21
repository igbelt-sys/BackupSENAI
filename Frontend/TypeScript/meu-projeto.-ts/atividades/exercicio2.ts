interface Estudante {
  nome: string;
  notas: number[];
}

function calcularMedia(estudante: Estudante): void {
  const somaDasNotas = estudante.notas.reduce((total, nota) => total + nota, 0);
  const media =
    estudante.notas.length > 0 ? somaDasNotas / estudante.notas.length : 0;
  const situacao = media >= 7 ? "Aprovado" : "Reprovado"; //"?" quer dizer "se for verdade, então", ":" quer dizer "se for falso, então"

  console.log(
    `Aluno: ${estudante.nome} | Media: ${media.toFixed(2)} | Situacao: ${situacao}`,
  );
}

const estudante1: Estudante = {
  nome: "Joao Silva",
  notas: [8, 7.5, 9, 6.5],

};

calcularMedia(estudante1);
