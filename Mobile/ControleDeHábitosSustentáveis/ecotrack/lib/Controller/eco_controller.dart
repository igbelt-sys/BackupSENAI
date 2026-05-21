import 'package:ecotrack/Model/habito.dart';
import 'package:flutter/material.dart';

// Controller:
// controla o estado global do app e avisa a interface quando algo muda.
class EcoController extends ChangeNotifier {
  int telaSelecionada = 0;
  bool modoEscuro = false;
  String nomeUsuario = 'Usuario';
  int metaSemanal = 5;

  // Lista inicial exibida na aba de habitos pendentes.
  final List<Habito> _habitosPendentes = [
    Habito(
      titulo: 'Separar lixo reciclavel',
      descricao: 'Organize papel, plastico e metal antes do descarte.',
      categoria: 'Residuos',
      pontos: 20,
    ),
    Habito(
      titulo: 'Economizar agua no banho',
      descricao: 'Tome um banho mais rapido e evite desperdicio.',
      categoria: 'Agua',
      pontos: 25,
    ),
    Habito(
      titulo: 'Usar garrafa reutilizavel',
      descricao: 'Evite copos descartaveis durante o dia.',
      categoria: 'Consumo',
      pontos: 15,
    ),
    Habito(
      titulo: 'Desligar luzes desnecessarias',
      descricao: 'Apague as luzes de ambientes sem uso.',
      categoria: 'Energia',
      pontos: 15,
    ),
    Habito(
      titulo: 'Usar transporte coletivo ou bicicleta',
      descricao: 'Escolha um transporte com menor impacto ambiental.',
      categoria: 'Mobilidade',
      pontos: 30,
    ),
  ];

  final List<Habito> _habitosConcluidos = [];

  // Getters usados pela View para leitura dos dados.
  List<Habito> get habitosPendentes => _habitosPendentes;
  List<Habito> get habitosConcluidos => _habitosConcluidos;

  void alterarTela(int index) {
    telaSelecionada = index;
    notifyListeners();
  }

  // Move o habito da lista de pendentes para a lista de concluidos.
  void concluirHabito(Habito habito) {
    _habitosPendentes.remove(habito);
    habito.concluido = true;
    _habitosConcluidos.add(habito);
    notifyListeners();
  }

  void alternarTema(bool value) {
    modoEscuro = value;
    notifyListeners();
  }

  void atualizarMetaSemanal(double novaMeta) {
    metaSemanal = novaMeta.toInt();
    notifyListeners();
  }

  void atualizarNomeUsuario(String novoNome) {
    if (novoNome.trim().isEmpty) return;
    nomeUsuario = novoNome.trim();
    notifyListeners();
  }

  // Metricas usadas pela pagina de dashboard.
  int get totalConcluidos => _habitosConcluidos.length;
  int get totalPendentes => _habitosPendentes.length;

  int get pontuacaoEcologica {
    int total = 0;

    for (final habito in _habitosConcluidos) {
      total += habito.pontos;
    }

    return total;
  }
// calcula o progresso da semana com base na meta e o total
  double get progressoSemanal {
    if (metaSemanal == 0) return 0;

    // Limita o progresso em 100% para evitar valores acima da meta.
    final progresso = totalConcluidos / metaSemanal;
    return progresso > 1 ? 1 : progresso;
  }

  String get nivelAtual {
    if (pontuacaoEcologica >= 100) return 'Guardiao Verde';
    if (pontuacaoEcologica >= 50) return 'Agente Sustentavel';
    return 'Iniciante';
  }

  String get impactoEstimado {
    if (totalConcluidos >= 5) return 'Impacto positivo alto';
    if (totalConcluidos >= 2) return 'Impacto positivo moderado';
    return 'Impacto positivo inicial';
  }
}
