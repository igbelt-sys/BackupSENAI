import 'package:ecotrack/Model/habito.dart';
import 'package:flutter/material.dart';

class HabitoCard extends StatelessWidget {
  final Habito habito;
  final String textoBotao;
  final IconData iconeBotao;
  final VoidCallback? onPressed;

  const HabitoCard({
    super.key,
    required this.habito,
    required this.textoBotao,
    required this.iconeBotao,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(child: Text(habito.pontos.toString())),
        title: Text(habito.titulo),
        subtitle: Text('${habito.categoria} - ${habito.descricao}'),
        trailing: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(iconeBotao),
          label: Text(textoBotao),
        ),
      ),
    );
  }
}
