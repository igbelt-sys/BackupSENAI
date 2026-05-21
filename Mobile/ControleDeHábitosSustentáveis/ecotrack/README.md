# EcoTrack

Especificacao de requisitos e documentacao funcional do aplicativo **EcoTrack**, organizada com base na estrutura da ISO/IEC/IEEE 29148 e adaptada ao contexto academico do projeto.

## 1. Introducao

### 1.1 Proposito

Este documento tem como objetivo descrever o aplicativo **EcoTrack**, suas funcionalidades, organizacao do projeto, requisitos principais e evidencias visuais da interface desenvolvida.

### 1.2 Escopo

O EcoTrack e um aplicativo Flutter voltado ao acompanhamento de habitos sustentaveis. O sistema foi desenvolvido como prototipo funcional para registrar acoes ecologicas, apresentar um resumo visual do impacto positivo gerado pelo usuario e demonstrar o uso de widgets estruturais e gerenciamento de estado com `provider`.

### 1.3 Referencias

- Flutter
- Dart
- Provider
- Material Design
- Prototipo de media fidelidade no Figma:
  - https://www.figma.com/design/ou0rqgans6vGfrhpxyLwTP/Prototipagem---Media---EcoTrack?t=AknHb2NIT3Kf6IMp-1

### 1.4 Visao Geral do Documento

Este documento apresenta:

- a proposta do aplicativo
- o contexto de uso
- os requisitos principais
- a estrutura tecnica do projeto
- as telas implementadas
- as capturas de tela
- os criterios da atividade atendidos

## 2. Descricao Geral do Produto

### 2.1 Perspectiva do Produto

O EcoTrack foi desenvolvido como aplicacao mobile em Flutter, com organizacao em MVC adaptado para Flutter e controle de estado centralizado com `provider`.

### 2.2 Objetivo do Aplicativo

O aplicativo permite que o usuario:

- acompanhe habitos sustentaveis pendentes e concluidos
- visualize um resumo do seu impacto ambiental
- acompanhe uma meta semanal
- altere preferencias simples da aplicacao, como modo escuro

### 2.3 Perfil do Usuario

O publico-alvo do aplicativo e composto por pessoas interessadas em melhorar seus habitos sustentaveis e acompanhar pequenas acoes do dia a dia relacionadas a:

- economia de agua
- reducao de residuos
- consumo consciente
- mobilidade sustentavel
- uso eficiente de energia

### 2.4 Premissas e Dependencias

- o projeto depende do Flutter SDK instalado corretamente
- o projeto depende do Android SDK para execucao em emulador ou dispositivo Android
- o gerenciamento de estado depende do pacote `provider`

### 2.5 Restricoes

- o aplicativo foi desenvolvido como prototipo funcional
- a estrutura final foi simplificada para atender o escopo academico
- as preferencias foram mantidas no `Drawer`, sem criacao de uma pagina adicional separada

## 3. Requisitos Funcionais

### RF01 - Tela Inicial

O sistema deve apresentar uma tela inicial contendo:

- nome do aplicativo
- descricao da proposta
- identidade visual do app
- entrada simples com nome do usuario
- botao para acessar a area principal

### RF02 - Navegacao Principal

O sistema deve possuir uma estrutura principal com:

- `AppBar`
- `Drawer`
- `BottomNavigationBar`

### RF03 - Dashboard Ambiental

O sistema deve apresentar um dashboard com indicadores de desempenho, incluindo:

- habitos concluidos
- habitos pendentes
- pontuacao verde
- meta semanal
- nivel atual
- impacto estimado

### RF04 - Controle de Habitos

O sistema deve permitir:

- visualizar habitos pendentes
- visualizar habitos concluidos
- marcar habitos como concluidos
- atualizar automaticamente os dados do dashboard

### RF05 - Preferencias da Aplicacao

O sistema deve permitir:

- ativar ou desativar modo escuro
- definir a meta semanal

### RF06 - Gerenciamento de Estado

O sistema deve utilizar `provider` para:

- controlar a tela selecionada
- armazenar habitos pendentes
- armazenar habitos concluidos
- atualizar o nome do usuario
- atualizar a meta semanal
- atualizar o tema
- recalcular os indicadores do dashboard

## 4. Requisitos Nao Funcionais

### RNF01 - Organizacao do Codigo

O projeto deve possuir separacao clara entre:

- `Model`
- `Controller`
- `View`
- widgets reutilizaveis

### RNF02 - Usabilidade

O aplicativo deve apresentar uma interface simples, clara e intuitiva.

### RNF03 - Responsividade

O sistema deve se adaptar a diferentes larguras de tela, especialmente:

- tela inicial
- dashboard com grade de cards
- listas de habitos

### RNF04 - Manutenibilidade

O codigo deve conter:

- nomes claros para classes, variaveis e metodos
- comentarios explicativos nos pontos principais
- componentes reutilizaveis

## 5. Requisitos de Interface

O aplicativo utiliza os seguintes widgets estruturais:

- `Scaffold`
- `AppBar`
- `Drawer`
- `BottomNavigationBar`
- `TabBarView`
- `GridView`
- `ListView`

## 6. Estrutura do Projeto

```text
lib/
  main.dart
  Model/
    habito.dart
  Controller/
    eco_controller.dart
  View/
    pages/
      intro_page.dart
      app_shell_page.dart
      dashboard_page.dart
      habitos_page.dart
      widgets/
        intro_banner_widget.dart
        intro_resources_card_widget.dart
        intro_action_card_widget.dart
        intro_message_widget.dart
    widgets/
      app_drawer.dart
      dashboard_card.dart
      habito_card.dart
```

### Funcao de cada camada

- `Model`: representa os dados da aplicacao
- `Controller`: controla o estado global com `ChangeNotifier`
- `View`: concentra as telas e componentes visuais

## 7. Telas Implementadas

### 7.1 Tela Inicial

Arquivo principal:

- `lib/View/pages/intro_page.dart`

Funcao da tela:

- apresentar o nome do aplicativo
- mostrar a proposta do app
- exibir a logo e a identidade visual
- permitir uma entrada simples com o nome do usuario
- direcionar para a area principal do sistema

### 7.2 Dashboard Ambiental

Arquivo principal:

- `lib/View/pages/dashboard_page.dart`

Funcao da tela:

- exibir um resumo visual das acoes sustentaveis
- mostrar total de habitos concluidos
- mostrar total de habitos pendentes
- mostrar pontuacao verde
- mostrar meta semanal
- mostrar nivel atual
- mostrar impacto estimado

Estrutura usada:

- `GridView`
- cards reutilizaveis

### 7.3 Tela de Habitos Sustentaveis

Arquivo principal:

- `lib/View/pages/habitos_page.dart`

Funcao da tela:

- listar habitos pendentes
- listar habitos concluidos
- marcar habitos como concluidos
- atualizar automaticamente os dados do dashboard

Estrutura usada:

- `TabBar`
- `TabBarView`
- `ListView`

## 8. Prototipacao

### 8.1 Link do Figma

- https://www.figma.com/design/ou0rqgans6vGfrhpxyLwTP/Prototipagem---Media---EcoTrack?t=AknHb2NIT3Kf6IMp-1

### 8.2 Capturas de Tela

#### Tela 1

![Tela 1](assets/tela%201.png)

#### Tela 2

![Tela 2](assets/tela%202.png)

#### Tela 3

![Tela 3](assets/tela%203.png)

#### Tela 4

![Tela 4](assets/tela%204.png)

#### Tela 5

![Tela 5](assets/tela%205%20.png)

## 9. Uso do Provider

Arquivo principal:

- `lib/Controller/eco_controller.dart`

Responsabilidades do controller:

- controlar a tela selecionada
- armazenar a lista de habitos pendentes
- armazenar a lista de habitos concluidos
- mover habitos de pendentes para concluidos
- calcular os dados do dashboard
- controlar o modo escuro
- controlar a meta semanal
- atualizar o nome do usuario

## 10. Responsividade

O projeto foi ajustado para diferentes tamanhos de tela:

- a tela inicial limita a largura maxima em telas maiores
- o dashboard altera a quantidade de colunas conforme o espaco disponivel
- os cards foram ajustados para evitar overflow em telas menores

## 11. Verificacao dos Criterios da Atividade

### 11.1 Organizacao do Projeto

- [x] Separacao entre `Model`, `Controller` e `View`
- [x] Separacao entre telas e widgets reutilizaveis
- [x] Nomes claros para classes, variaveis e metodos
- [x] Comentarios explicativos nos pontos principais

### 11.2 Uso do Provider

- [x] Estado global controlado com `provider`
- [x] Atualizacao automatica da interface com `notifyListeners()`
- [x] Controle da tela selecionada
- [x] Controle dos habitos concluidos
- [x] Atualizacao dos dados do dashboard

### 11.3 Interface e Navegacao

- [x] Tela inicial
- [x] Dashboard
- [x] Tela de habitos
- [x] `AppBar`
- [x] `Drawer`
- [x] `BottomNavigationBar`
- [x] `TabBarView`

### 11.4 ListView e GridView

- [x] `ListView` para habitos
- [x] `GridView` para resumo do dashboard

### 11.5 Responsividade

- [x] Ajustes de layout para larguras diferentes

### 11.6 Funcionalidade

- [x] Aplicativo compila sem erros de analise
- [x] Navegacao principal funcionando
- [x] Habitos atualizam o dashboard

## 12. Como Executar

No terminal, dentro da pasta do projeto:

```bash
flutter pub get
flutter run
```

Se for necessario limpar o projeto:

```bash
flutter clean
flutter pub get
flutter run
```

## 13. Observacao Final

Este documento foi organizado em formato proximo ao de uma especificacao de requisitos, com base na ISO/IEC/IEEE 29148, mantendo foco academico e linguagem adequada ao escopo do projeto desenvolvido.
