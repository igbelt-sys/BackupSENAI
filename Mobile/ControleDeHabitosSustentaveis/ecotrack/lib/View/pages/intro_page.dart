import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:ecotrack/View/pages/app_shell_page.dart';
import 'package:ecotrack/View/pages/widgets/intro_action_card_widget.dart';
import 'package:ecotrack/View/pages/widgets/intro_banner_widget.dart';
import 'package:ecotrack/View/pages/widgets/intro_message_widget.dart';
import 'package:ecotrack/View/pages/widgets/intro_resources_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// View - Tela 1:
// apresenta o aplicativo e faz a entrada inicial do usuario
class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final TextEditingController nomeController = TextEditingController();

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<EcoController>(context, listen: false);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Define uma largura maxima para a tela nao ficar esticada em telas maiores.
            final larguraMaxima = constraints.maxWidth > 700 ? 620.0 : 500.0;

            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: larguraMaxima),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const IntroBannerWidget(),
                      const SizedBox(height: 20),
                      const IntroResourcesCardWidget(),
                      const SizedBox(height: 16),
                      IntroActionCardWidget(
                        nomeController: nomeController,
                        onPressed: () {
                          // Salva o nome digitado antes de abrir a area principal do app.
                          if (nomeController.text.trim().isNotEmpty) {
                            controller.atualizarNomeUsuario(
                              nomeController.text,
                            );
                          }

                          // Abre a estrutura principal com dashboard e habitos.
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AppShellPage(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      const IntroMessageWidget(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
