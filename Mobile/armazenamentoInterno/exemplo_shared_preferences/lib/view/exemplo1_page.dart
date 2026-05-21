// uso do Shared Preferences para Armazenar o Nome do UsuÃ¡rio

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Exemplo1Page extends StatefulWidget {
  const Exemplo1Page({super.key});

  @override
  State<Exemplo1Page> createState() => _Exemplo1PageState();
}

class _Exemplo1PageState extends State<Exemplo1Page> {
  TextEditingController _nomeInput = TextEditingController();
  String _nomeSalvo = "";

  //uso shared Â´para buscar o nome no inicio do aplicativo
  //salvar nome nas preferencias
  _salvarNomeShared() async {
    // conexÃ£o async => permite continuar rodadno o cÃ³digo enquanto Ã© feito a conexÃ£o com a base de dados
    //conectar com o SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance(); // busca as informaÃ§~eos salvas no shared prefs
    await prefs.setString("nome", _nomeInput.text.trim()); // salvou na chave "nome" => o valor colocado no input
    _nomeInput.clear();
    _carregarNomeShared(); // atualiza o nome para a tela
  }

  //buscar nome nas preferencias
  _carregarNomeShared() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _nomeSalvo = prefs.getString("nome") ?? ""; //operador de nulidade
    });
  }

  //inicio da pÃ¡gina
  //funcao padra que existe que esta subreescrevendo ela
  @override
  void initState() {
    // carrega informaÃ§Ãµes do SharedPreferences antes de buildar a tela pela 1Âº vez
    super.initState();
    _carregarNomeShared();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bem Vindo $_nomeSalvo"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _nomeInput,
              decoration: InputDecoration(labelText: "Digite seu nome..."),
            ),
            SizedBox(
              height: 10,
            ),
            ElevatedButton(onPressed: _salvarNomeShared, child: Text("Salvar")),
            SizedBox(),
            Text(
              "O Nome do UsuÃ¡rio Atual Ã© $_nomeSalvo",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(
              height: 20,
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Voltar"),
            ),
          ],
        ),
      ),
    );
  }
}
