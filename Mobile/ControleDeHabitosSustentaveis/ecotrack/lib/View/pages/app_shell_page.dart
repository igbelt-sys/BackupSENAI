import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:ecotrack/View/pages/dashboard_page.dart';
import 'package:ecotrack/View/pages/habitos_page.dart';
import 'package:ecotrack/View/widgets/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// View:
// pagina base do aplicativo depois da tela inicial.
// Ela concentra AppBar, Drawer e BottomNavigationBar.
class AppShellPage extends StatelessWidget {
  const AppShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EcoController>(context);
    final indexAtual = controller.telaSelecionada > 1
        ? 0
        : controller.telaSelecionada;

    final List<Widget> paginas = const [DashboardPage(), HabitosPage()];

    final List<String> titulos = [
      'Dashboard Ambiental',
      'Habitos Sustentaveis',
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titulos[indexAtual]),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              // Mostra um resumo rapido do progresso no topo da tela.
              child: Text(
                '${controller.totalConcluidos}/${controller.metaSemanal}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: paginas[indexAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexAtual,
        // A troca de pagina e controlada pelo Provider.
        onTap: controller.alterarTela,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.checklist_outlined),
            label: 'Habitos',
          ),
        ],
      ),
    );
  }
}
