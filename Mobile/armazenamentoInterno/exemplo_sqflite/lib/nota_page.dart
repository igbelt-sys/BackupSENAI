//pagina de exibicao das notas

import 'package:exemplo_sqflite/nota_dbhelper.dart';
import 'package:exemplo_sqflite/nota_model.dart';
import 'package:flutter/material.dart';

class NotaPage extends StatefulWidget {
  const NotaPage({super.key});

  @override
  State<NotaPage> createState() => _NotaPageState();
}

class _NotaPageState extends State<NotaPage> {
  //instanciar DBHelper
  final NotaDbhelper _dbhelper = NotaDbhelper();
  // toda vez que precisar de conexao com o banco, usar o dbhelper

  //atributos
  List<Nota> _notas = [];
  bool _isLoading = true; // usar como indicador de conexao com o DB

  @override
  void initState() {
    super.initState();
    _carregarNotas();
  }

  //carregar as notas para o vetor
  void _carregarNotas() async {
    setState(() {
      _isLoading = true;
    });
    //chamar o metodo read
    _notas = [];
    _notas = await _dbhelper.getNotas(); // carregar as notas para a Lista
    setState(() {
      _isLoading = false;
    });
  }

  //criar nota no DB
  void _addNota() async {
    final Nota novaNota = Nota(
      titulo: 'Nota ${DateTime.now()}',
      conteudo: 'Conteudo da Nota',
    );
    await _dbhelper.create(novaNota);
    _carregarNotas();
  }

  //delete Nota
  void _deleteNota(int id) async {
    await _dbhelper.deleteNota(id);
    _carregarNotas();
  }

  //update Nota
  void _updateNota(Nota nota) async {
    Nota notaAtualizada = Nota(
      id: nota.id,
      titulo: '${nota.titulo} (editado)',
      conteudo: nota.conteudo,
    );
    // criar um alertDialog para atualizar a nota
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Atualizar Nota'),
          content: TextField(
            controller: TextEditingController(text: nota.conteudo),
            onChanged: (value) {
              notaAtualizada = Nota(
                id: nota.id,
                titulo: nota.titulo,
                conteudo: value,
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await _dbhelper.updateNota(notaAtualizada);
                _carregarNotas();
              },
              child: const Text('Atualizar'),
            ),
          ],
        );
      },
    );
  }

  // criar o build da tela
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Notas'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _notas.length,
              itemBuilder: (context, index) {
                final nota = _notas[index];
                return ListTile(
                  title: Text(nota.titulo),
                  subtitle: Text(nota.conteudo),
                  trailing: IconButton(
                    onPressed: () => _deleteNota(nota.id!),
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                  onLongPress: () => _updateNota(nota),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNota,
        tooltip: 'Adicionar Nota',
        child: const Icon(Icons.add, color: Colors.green),
      ),
    );
  }
}
