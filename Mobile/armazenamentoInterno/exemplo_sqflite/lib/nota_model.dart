//modelagem de dados 

class Nota {
  //atributos
  final int? id; //permitir que a variavel seja nula
  // em um primeiro momento a váriavel é nula
  // somente quando cair no DB ira receber um valor para o ID
  final String titulo;
  final String conteudo;

  //construtor
  Nota({this.id, required this.titulo, required this.conteudo});

//metodos de serialização  
//toMap() -> converte o objeto para um mapa (Map<String, dynamic>) para ser armazenado no banco de dados
  Map<String, dynamic> toMap() {
    return {
      'id': id, //mapeia as colunas do banco com atributos
      'titulo': titulo,
      'conteudo': conteudo,
    };
  }
  //converter um map vindo do database para obj da lcasse
  //para fazer o from vamos usar o factory

 factory Nota.fromMap(Map<String,dynamic> map){
    return Nota(
      id: map["id"] as int, //se esta voltando do DB então já tem um ID
      titulo: map["titulo"] as String,
      conteudo: map["conteudo"] as String
    );
  }
// método para imprimir dados 
  @override
  String toString() {
    return "Nota{id:$id, titulo:$titulo, conteudo:$conteudo}";
}

}