import 'package:flutter/material.dart';

class IntroActionCardWidget extends StatelessWidget {
  final TextEditingController nomeController;
  final VoidCallback onPressed;

  const IntroActionCardWidget({
    super.key,
    required this.nomeController,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Acesso rapido',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Essa etapa funciona como uma entrada simples no aplicativo.',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nomeController,
              decoration: const InputDecoration(
                labelText: 'Digite seu nome',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onPressed,
                icon: const Icon(Icons.login),
                label: const Text('Entrar no EcoTrack'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
