import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exemplo3Page extends StatefulWidget {
  const Exemplo3Page({super.key});

  @override
  State<Exemplo3Page> createState() => _Exemplo3PageState();
}

class _Exemplo3PageState extends State<Exemplo3Page> {
  List<String> _tarefas = [];
  final TextEditingController _tarefaInput = TextEditingController();

  late SharedPreferences _prefs;
  String nome = "";

  @override
  void initState() {
    super.initState();
    _loadTarefas();
  }

  void _loadTarefas() async {
    _prefs = await SharedPreferences.getInstance();
    nome = _prefs.getString("nome") ?? "";

    setState(() {
      _tarefas = _prefs.getStringList("tarefas+$nome") ?? [];
    });
  }

  //salvar Dados no Shared
  void _savePreferences() async {
    _prefs = await SharedPreferences.getInstance();
    nome = _prefs.getString("nome") ?? "";

    //Salvar as Preferencias
    await _prefs.setStringList("tarefas+$nome", _tarefas);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("lista de tarefas do $nome"),),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              controller: _tarefaInput,
              decoration: InputDecoration(labelText: "Digite uma tarefa..."),
            ),
           
            ElevatedButton(onPressed: () {
              setState(() {
                _tarefas.add(_tarefaInput.text.trim());
                _savePreferences();
              });
            }, child: Text("Adicionar Tarefa")),
            SizedBox(height: 20,),
            Expanded(
              child: ListView.builder(
                itemCount: _tarefas.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_tarefas[index]),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        _tarefas.removeAt(index);
                        _savePreferences();
                      },
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    ); // Scaffold
  }
}
