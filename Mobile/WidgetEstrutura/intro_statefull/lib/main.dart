// aplicativo usando StateFul ( com Mudança de Estado => ReBuild da Tela)

import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // método que identifica as mudanças de estado e chama a reconstrução da tela
  @override
  State<MyApp> createState() => _MyAppState();
   //arrow function tembem funciona com return
}

//classe criada para construir a janela, toda ação é escrita aqui
class _MyAppState extends State<MyApp> {
  //variável para identificar o nº de clicks no botão
  int contador = 0;

  //build da tela
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Aplicativo com StateFul - Contador"),),
      body: Padding(//espacamento interno
        padding: EdgeInsets.all(8),//espacamento entre todos os lados de 8px
        child: Center( //alinha os elementos ao centro da tela lateral
          child: Column( //permite adicionar mais de um elemento um em baixo do outro
          mainAxisAlignment:MainAxisAlignment.center, //centraliza os elementos entre top e botton
            children: [
              Text("Nº de Clicks: $contador", style: TextStyle(fontSize: 20)),
              //adicionar um botao => todo botao permite criar uma ação ao ser pressionado
              ElevatedButton(
                onPressed: ()=> //arrow function
                setState(() {
                  contador++;//adicona +1 ao contador 
                }),
                child: Text("Adicionar +1"))
            ],
          ),
        ),)
    );
  }
}