import 'package:ecotrack/Controller/eco_controller.dart';
import 'package:ecotrack/View/pages/intro_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

// Ponto de entrada do aplicativo.
// Aqui o Provider e registrado para que as telas possam acessar o estado global.
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // O controller centraliza as informacoes compartilhadas entre as paginas.
      create: (_) => EcoController(),
      child: Consumer<EcoController>(
        builder: (context, controller, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'EcoTrack',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.green,
                brightness: Brightness.light,
              ),
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.green,
                brightness: Brightness.dark,
              ),
            ),
            themeMode: controller.modoEscuro ? ThemeMode.dark : ThemeMode.light,
            home: const IntroPage(),
          );
        },
      ),
    );
  }
}
