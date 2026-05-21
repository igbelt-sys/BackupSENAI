//Aplicativo para gerenciar tarefas

//função principal
import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,//remove falg debug
  home: ToDoList(),
  ));
}

//st => abre os snippets (atalhos do código)

//janela do app
//1ºclass identifica a mudança de estado => chama o build
class ToDoList extends StatefulWidget {
  const ToDoList({super.key});

  @override
  State<ToDoList> createState() => _ToDoListState(); 
}
// 2º Class é a logica da contrução da janela 
class _ToDoListState extends State<ToDoList> {
  //atributos 
  final TextEditingController _tarefaController  = TextEditingController();//pega valor do input
  //final altera o valor uma unica vez depois nao altera mais 
  final List<Map<String,dynamic>> _tarefas  = []; //map é um tipo de lista do tipo colecao (chave-valor)
  //
  //metodos

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lista de tarefas"),centerTitle: true,),//centraliza o texto no meio da tela da AppBar
      body: Padding(
        //espacamento geral de 8px
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            //input para add tarefas
            TextField(
              controller: _tarefaController,//passa o valor para o controller
              decoration: InputDecoration(
                labelText: "Digite uma tarefa"
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: _adicionarTarefa, 
              child: Text("Adicionar Tarefa")),
              //campo apra listar as tarefas
              Expanded(
                //listar as tarefas da coleção
                child: ListView.builder(
                  itemCount: _tarefas.length,
                  itemBuilder: (context,index) =>
                  ListTile(
                    title: Text(_tarefas[index]["titulo"],style: TextStyle(
                      //operador ternario para ver se esta concluida ou nao => (in,else)
                      decoration: _tarefas[index]["concluida"] ? TextDecoration.lineThrough :null
                    ),),
                    leading: Checkbox(
                      value: _tarefas[index]["concluida"], 
                      onChanged: (bool? valor)=>setState(() {
                        _tarefas[index]["concluida"] = valor!;
                      })),
                      //colocar icone de lixeira e ao ser clicado excluir a tarefa 
                      trailing: IconButton(onPressed: () => setState(() {
                        _tarefas.removeAt(index);
                      }), icon: Icon(Icons.delete))
                  )
                  )
            )
          ], 
        ),
        ),
    );
  }

  //metodo para adicionar tarefa na lista 
  void _adicionarTarefa() {
    if(_tarefaController.text.trim().isNotEmpty){
    setState(() { //chamando a musança de estado para atualizar a tela
      _tarefas.add({"titulo":_tarefaController.text,"concluida":false});
      _tarefaController.clear();
    });
    }
  }
  void deletarTarefa(){
    setState(() {
        _tarefaController.clear();
    });
  }
}