import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:ecotrack/View/widgets/dashboard_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// View:
// mostra o resumo visual das acoes sustentaveis do usuario.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<EcoController>(
      builder: (context, controller, child) {
        final cards = [
          DashboardCard(
            titulo: 'Habitos Concluidos',
            valor: controller.totalConcluidos.toString(),
            icone: Icons.check_circle,
            cor: Colors.green,
          ),
          DashboardCard(
            titulo: 'Habitos Pendentes',
            valor: controller.totalPendentes.toString(),
            icone: Icons.pending_actions,
            cor: Colors.orange,
          ),
          DashboardCard(
            titulo: 'Pontuacao Verde',
            valor: '${controller.pontuacaoEcologica} pts',
            icone: Icons.energy_savings_leaf,
            cor: Colors.teal,
          ),
          DashboardCard(
            titulo: 'Meta Semanal',
            valor: '${(controller.progressoSemanal * 100).toStringAsFixed(0)}%',
            icone: Icons.flag,
            cor: Colors.blue,
          ),
          DashboardCard(
            titulo: 'Nivel Atual',
            valor: controller.nivelAtual,
            icone: Icons.emoji_events,
            cor: Colors.amber,
          ),
          DashboardCard(
            titulo: 'Impacto Estimado',
            valor: controller.impactoEstimado,
            icone: Icons.public,
            cor: Colors.lightGreen,
          ),
        ];

        return LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth > 700 ? 3 : 2;
            final childAspectRatio = constraints.maxWidth > 700 ? 1.2 : 0.95;

            return Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.builder(
                itemCount: cards.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) => cards[index],
              ),
            );
          },
        );
      },
    );
  }
}
