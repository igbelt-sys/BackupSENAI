import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Widget reutilizavel do menu lateral.
// Permite acessar rapidamente as paginas principais do app.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EcoController>(context);

    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green.shade200),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Image.asset(
                    'logosustentavelecotrack.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'EcoTrack',
                  style: TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Ola, ${controller.nomeUsuario}',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard_outlined),
            title: const Text('Dashboard'),
            onTap: () {
              controller.alterarTela(0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.checklist_outlined),
            title: const Text('Habitos'),
            onTap: () {
              controller.alterarTela(1);
              Navigator.pop(context);
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Ativar modo escuro'),
            value: controller.modoEscuro,
            onChanged: controller.alternarTema,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meta semanal: ${controller.metaSemanal}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: controller.metaSemanal.toDouble(),
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: controller.metaSemanal.toString(),
                  onChanged: controller.atualizarMetaSemanal,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
