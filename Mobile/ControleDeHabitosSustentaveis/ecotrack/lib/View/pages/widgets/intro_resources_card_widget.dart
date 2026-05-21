import 'package:flutter/material.dart';

class IntroResourcesCardWidget extends StatelessWidget {
  const IntroResourcesCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'O que voce pode fazer no app',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            _IntroResourceItemWidget(
              icone: Icons.water_drop_outlined,
              titulo: 'Registrar economia de agua',
            ),
            _IntroResourceItemWidget(
              icone: Icons.recycling_outlined,
              titulo: 'Acompanhar separacao de residuos',
            ),
            _IntroResourceItemWidget(
              icone: Icons.directions_bike_outlined,
              titulo: 'Controlar acoes de mobilidade sustentavel',
            ),
          ],
        ),
      ),
    );
  }
}

class _IntroResourceItemWidget extends StatelessWidget {
  final IconData icone;
  final String titulo;

  const _IntroResourceItemWidget({required this.icone, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icone),
      title: Text(titulo),
    );
  }
}
