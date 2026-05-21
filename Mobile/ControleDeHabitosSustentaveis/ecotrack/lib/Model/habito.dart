// Model:
// representa os dados de um habito sustentavel dentro da aplicacao.
class Habito {
  String titulo;
  String descricao;
  String categoria;
  int pontos;
  bool concluido;

  Habito({
    required this.titulo,
    required this.descricao,
    required this.categoria,
    required this.pontos,
    this.concluido = false,
  });
}
