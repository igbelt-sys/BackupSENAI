import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:ecotrack/View/widgets/habito_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// View:
// tela principal de interacao com os habitos sustentaveis.
class HabitosPage extends StatelessWidget {
  const HabitosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Pendentes'),
              Tab(text: 'Concluidos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Consumer<EcoController>(
                  builder: (context, controller, child) {
                    if (controller.habitosPendentes.isEmpty) {
                      return const Center(
                        child: Text('Nenhum habito pendente.'),
                      );
                    }

                    return ListView.builder(
                      itemCount: controller.habitosPendentes.length,
                      itemBuilder: (context, index) {
                        final habito = controller.habitosPendentes[index];

                        return HabitoCard(
                          habito: habito,
                          textoBotao: 'Concluir',
                          iconeBotao: Icons.check,
                          onPressed: () => controller.concluirHabito(habito),
                        );
                      },
                    );
                  },
                ),
                Consumer<EcoController>(
                  builder: (context, controller, child) {
                    if (controller.habitosConcluidos.isEmpty) {
                      return const Center(
                        child: Text('Nenhum habito concluido ainda.'),
                      );
                    }

                    return ListView.builder(
                      itemCount: controller.habitosConcluidos.length,
                      itemBuilder: (context, index) {
                        final habito = controller.habitosConcluidos[index];

                        return HabitoCard(
                          habito: habito,
                          textoBotao: 'Concluido',
                          iconeBotao: Icons.verified,
                          onPressed: null,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
