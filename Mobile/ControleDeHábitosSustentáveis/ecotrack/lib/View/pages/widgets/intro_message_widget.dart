import 'package:flutter/material.dart';

class IntroMessageWidget extends StatelessWidget {
  const IntroMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade100),
      ),
      child: const Text(
        'Mensagem do app: pequenas ações feitas todos os dias geram um grande impacto ambiental.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}
