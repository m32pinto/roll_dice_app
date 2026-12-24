# 🎲 RollDice App — Estudo de Flutter

> 📱 Aplicativo Flutter que simula a rolagem de um dado de 6 lados, criado como projeto de estudo para compreender os fundamentos do Flutter: widgets, estado, composição e boas práticas.

**👤 Autor:** Marcos Antonio Da Silva Pinto  
**🎯 Objetivo:** Material de revisão para iniciantes em Flutter, com definições claras e exemplos diretos extraídos do código.

---

## 📚 Índice

1. [Sobre o Projeto](#-sobre-o-projeto)
2. [Estrutura de Arquivos](#-estrutura-de-arquivos)
3. [Conceitos Fundamentais](#-conceitos-fundamentais)
4. [Análise Arquivo por Arquivo](#-análise-arquivo-por-arquivo)
5. [Árvore de Widgets](#-árvore-de-widgets)
6. [Boas Práticas Aplicadas](#-boas-práticas-aplicadas)
7. [Como Executar](#-como-executar)

---

## 🎯 Sobre o Projeto

O **RollDice App** é um aplicativo simples que exibe um dado de 6 lados e um botão **"Roll Dice"**. Ao clicar, o dado é rolado aleatoriamente e a imagem é atualizada na tela.

### ✨ Funcionalidades

- 🎲 Exibe uma imagem de dado (1 a 6)
- 🔄 Botão para rolar o dado aleatoriamente
- 🎨 Fundo com gradiente verde
- 📱 Interface centralizada e responsiva

### 🧠 O que este projeto ensina

| Conceito | Onde aparece |
|---|---|
| `StatelessWidget` | `GradientContainer` |
| `StatefulWidget` | `DiceRoller` |
| `setState()` | Atualização do dado |
| Composição de widgets | `main.dart` |
| Construtores nomeados | `GradientContainer.green()` |
| Interpolação de strings | `'dice-$currentDiceRoll.png'` |
| Gerenciamento de recursos | `pubspec.yaml` |

---

## 📁 Estrutura de Arquivos

      roll_dice_app/
      ├── lib/
      │ ├── main.dart # Ponto de entrada do app
      │ ├── gradient_container.dart # Widget de fundo com gradiente
      │ └── dice_roller.dart # Widget do dado (stateful)
      | └──portfolio_link.dart (Botão + link de portfolio)
      ├── assets/
      │ └── images/
      │ ├── dice-1.png
      │ ├── dice-2.png
      │ ├── dice-3.png
      │ ├── dice-4.png
      │ ├── dice-5.png
      │ └── dice-6.png
      └── pubspec.yaml # Configuração e dependências

---

## 🧩 Conceitos Fundamentais

### 🏗️ O que é um Widget?

> **Definição:** Um **widget** é a unidade básica de construção da interface no Flutter. Tudo o que você vê na tela é um widget — textos, botões, imagens, layouts e até o próprio aplicativo.

No Flutter, a interface é montada como uma **árvore de widgets**, onde widgets são aninhados dentro de outros widgets.

    ```dart
    // Exemplo: um botão é um widget dentro de uma coluna
    Column(
      children: [
        Text('Olá'),        // widget de texto
        TextButton(         // widget de botão
          onPressed: () {},
          child: Text('Clique'),
        ),
      ],
    )

---

### 🧱 StatelessWidget vs StatefulWidget

Característica	| `StatelessWidget`	 | `StatefulWidget` |
|:--------------|:----------------:| -------------:| 
Estado mutável	| ❌ Não possui	  | ✅ Possui
Quando usar	    |Interface estática|	Interface que muda com o tempo|
Exemplo no projeto |  `GradientContainer` |	`DiceRoller`
| Center| Center|Center    

>💡 Importante: Um `StatelessWidget` não impede que widgets filhos sejam stateful. O `GradientContainer` é stateless, mas contém o DiceRoller, que é stateful.

🔹 Exemplo — StatelessWidget

    class GradientContainer extends StatelessWidget {
      const GradientContainer({super.key});

      @override
      Widget build(BuildContext context) {
        return Container(color: Colors.green);
      }
    }

🔹 Exemplo — StatefulWidget (sempre em dupla)

    // 1. A "casca" imutável
    class DiceRoller extends StatefulWidget {
      const DiceRoller({super.key});

      @override
      State<DiceRoller> createState() => _DiceRollerState();
    }

    // 2. A classe que guarda o estado mutável
    class _DiceRollerState extends State<DiceRoller> {
      int currentDiceRoll = 2; // estado mutável

      @override
      Widget build(BuildContext context) {
        return Text('Dado: $currentDiceRoll');
      }
    }

---

🔒 O prefixo _ indica que a classe é privada ao arquivo. Isso é uma convenção do Dart.

### 🔄 O método `setState`()

> Definição: setState() notifica o Flutter de que o estado interno mudou. O Flutter então agenda uma nova execução do método build(), redesenhando a interface.

    void rolldice() {
      setState(() {
        currentDiceRoll = randomizer.nextInt(6) + 1; // 1 a 6
      });
    }

🧠 Por que usar? Sem setState(), o valor da variável mudaria, mas a tela não seria atualizada.

---

### 🌈 Gradiente (`LinearGradient`)

> Definição: Gradiente é uma transição gradual entre duas ou mais cores.

    LinearGradient(
      colors: [Colors.green, Colors.greenAccent],
      begin: Alignment.topLeft,      // canto superior esquerdo
      end: Alignment.bottomRight,    // canto inferior direito
    )

⚠️ Atenção: `BoxDecoration` e `LinearGradient` são objetos de configuração visual, não widgets. Eles são passados como parâmetros para widgets como o Container.

---

### 🧭 Árvore de Widgets

> Definição: É a estrutura hierárquica de widgets que compõem a interface. O Flutter percorre essa árvore para desenhar a tela.

    runApp
    └── MaterialApp          # Configuração geral do app
        └── Scaffold         # Estrutura visual da tela
            └── GradientContainer.green()   # Fundo + centralização
                └── Center                  # Centraliza o conteúdo
                    └── DiceRoller          # Dado + botão
                        └── portfolio_link
                            └──Column
                                  ├── Image.asset
                                  ├── SizedBox
                                  └── TextButton

---

### 📂 Análise Arquivo por Arquivo

#### 1️⃣ `main.dart` — Ponto de Entrada

    void main() {
      runApp(
        const MaterialApp(
          home: Scaffold(
            body: GradientContainer.green(),
          ),
        ),
      );
    }

Elemento	Função
____________________________________________________________
`void main()`	Ponto de entrada da execução
____________________________________________________________
`runApp()`	Coloca o widget principal na tela
____________________________________________________________
`MaterialApp`	Configura o app com Material Design (tema, navegação)
____________________________________________________________
`Scaffold`	Estrutura básica da tela (`appBar`, `body`, etc.)
____________________________________________________________
`body`:	Conteúdo principal da tela

> 💡 const indica que a configuração pode ser criada como constante, otimizando a performance.

Alternativas comentadas no código:

    // Alternativa 1: passando cores direto no construtor
    body: GradientContainer(Colors.green, Colors.greenAccent),

    // Alternativa 2: passando lista de cores (requer outra implementação)
    body: GradientContainer(colors: [Colors.green, Colors.greenAccent]),

    // Alternativa 3 (ativa): construtor nomeado
    body: GradientContainer.green(),

---

#### 2️⃣ `gradient_container.dart` — Fundo com Gradiente

Responsabilidade: Criar o fundo gradiente e centralizar o DiceRoller.

    const StartAligment = Alignment.topLeft;
    const EndAligment = Alignment.bottomRight;

    class GradientContainer extends StatelessWidget {
      const GradientContainer(this.color1, this.color2, {super.key});

      // Construtor nomeado — combinação pronta de cores
      const GradientContainer.green({super.key})
          : color1 = Colors.green,
            color2 = Colors.greenAccent;

      final Color color1;
      final Color color2;

      @override
      Widget build(BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color1, color2],
              begin: StartAligment,
              end: EndAligment,
            ),
          ),
          child: Center(
            child: DiceRoller(),
          ),
        );
      }
    }

🔍 Pontos-chave:

Conceito	Explicação
____________________________________________________________
`final`	Campo recebe valor uma única vez e não pode ser alterado
____________________________________________________________
`{super.key}`	Permite passar uma Key opcional (usada pelo Flutter para identificar widgets)
____________________________________________________________
Construtor nomeado	.green() oferece uma combinação de cores pronta
____________________________________________________________
`build(context)`	Descreve a interface do widget
____________________________________________________________
`@override`	Indica que o método é herdado e está sendo sobrescrito
____________________________________________________________
`context`	Posição do widget na árvore; dá acesso a informações ao redor

> ⚠️ Nota: Os nomes StartAligment e EndAligment estão como no código original (com erro de digitação). O correto em inglês é Alignment, mas mantemos os nomes do código para consistência.

---

#### 3️⃣ `dice_roller.dart` — O Dado (Stateful)

Responsabilidade: Gerenciar a lógica e a interface de rolagem do dado.

    import 'package:flutter/material.dart';
    import 'dart:math';

    // 🧠 Random criado FORA da classe (reaproveitado)
    final randomizer = Random();

    class DiceRoller extends StatefulWidget {
      const DiceRoller({super.key});

      @override
      State<DiceRoller> createState() {
        return _DiceRollerState();
      }
    }

    class _DiceRollerState extends State<DiceRoller> {
      var currentDiceRoll = 2; // estado: número atual do dado

      void rolldice() {
        setState(() {
          currentDiceRoll = randomizer.nextInt(6) + 1;
        });
      }

      @override
      Widget build(BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/dice-$currentDiceRoll.png',
              width: 200,
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: rolldice,
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
                textStyle: const TextStyle(fontSize: 28),
              ),
              child: const Text('Roll Dice'),
            ),
          ],
        );
      }
    }

🔍 Pontos-chave:

Conceito	Explicação
____________________________________________________________
`dart:math`	Biblioteca nativa para cálculos matemáticos e números aleatórios
____________________________________________________________
`Random()` fora da classe	Evita alocar novo objeto a cada clique (economia de memória)
____________________________________________________________
`nextInt(6) + 1`	Gera inteiros de 0 a 5; `+1` resulta em 1 a 6
____________________________________________________________
`Column`	Organiza elementos verticalmente
____________________________________________________________
`mainAxisSize: MainAxisSize.min`	Ocupa apenas o espaço necessário (não estica)
____________________________________________________________
`Image.asset`	Carrega imagem local dos assets
____________________________________________________________
`SizedBox(height: 20)`	Cria espaçamento vazio de 20px
____________________________________________________________
`TextButton`	Botão clicável que dispara `rolldice`

💡 Interpolação de Strings:

    // ✅ Adotado: guarda apenas o número e interpola
    var currentDiceRoll = 2;
    Image.asset('assets/images/dice-$currentDiceRoll.png');

    // ❌ Menos eficiente: guarda o caminho completo
    var activeDiceImage = 'assets/images/dice-1.png';

> Vantagem da interpolação: menor chance de erro de digitação, facilita regras de negócio futuras (ex.: somar pontuações) e mantém a separação de responsabilidades — o estado guarda o dado numérico, e a UI decide como representá-lo visualmente.

💡 Espaçamento: SizedBox vs Padding

    // ✅ Adotado: SizedBox (caixa invisível de tamanho fixo)
    const SizedBox(height: 20),

    // ❌ Alternativa: Padding no botão (pode aumentar área de toque)
    padding: const EdgeInsets.only(top: 20),

> SizedBox é a forma mais idiomática e legível no Flutter para criar espaçamentos em Column ou Row.

---

#### 4️⃣ pubspec.yaml — Configuração

Responsabilidade: Declarar dependências e assets do projeto.

name: roll_dice_app
description: "A new Flutter project."

environment:
  sdk: ^3.12.2

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  url_launcher ^1.0.8

flutter:
  uses-material-design: true
  assets:
    - assets/images/dice-1.png
    - assets/images/dice-2.png
    - assets/images/dice-3.png
    - assets/images/dice-4.png
    - assets/images/dice-5.png
    - assets/images/dice-6.png

Seção	            Função
____________________________________________________________
`name`	          Nome do pacote
____________________________________________________________
`environment`	    Versão do SDK Dart
____________________________________________________________
`dependencies`	  Pacotes usados no projeto
____________________________________________________________
`flutter.assets`	Arquivos estáticos (imagens) disponíveis para o app

#### 3️⃣ `portfolio_link.dart` — Link para ir para o portfólio (Widget)

Responsabilidade: Encaminhar o usuário para a página do portfólio.

    import 'package:flutter/material.dart';
    import 'package:url_launcher/url_launcher.dart';

    final Uri _url = Uri.parse('https://portfoliodomarcos.com.br/');

    Widget portfolioLink() {
          return TextButton(onPressed: _launchUrl,child:
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: const
          Text('Ir para o meu portfólio')
              )
            );
          }


    Future<void> _launchUrl() async {
      if (!await launchUrl(_url)) {
        throw Exception('Could not launch $_url');
      }
    }
    // https://pub.dev/documentation/url_launcher/latest/

🔍 Pontos-chave:

Conceito	Explicação
____________________________________________________________
`package:url_launcher/url_launcher.dart`	Plugin Flutter para iniciar uma URL
____________________________________________________________
`Ponto de atenção`: As importações podem ser nativas, pacotes ou do projeto (`import` - > `dart.math`, `package:flutter/material.dart`, `package:roll_dice_app/portfolio_link.dart`)
____________________________________________________________
Widgets precisam retornar algo (Botão)
____________________________________________________________
O Widget personalizado foi chamado como outro item de `children` do `column`
____________________________________________________________
Atualização de `pubspec.yaml` com `url_launcher` em `dev_dependencies`
____________________________________________________________
Ajuste do `preenchimento` envolvendo o `botão` e o `texto`.

#### 🌳 Árvore de Widgets

    runApp
    └── MaterialApp
        └── Scaffold
            └── GradientContainer.green()
                └── Center
                    └── DiceRoller (StatefulWidget)
                        └──portfolio_link.dart
                              └── Column
                                  ├── Image.asset
                                  ├── SizedBox
                                  └── TextButton

🔍 Fluxo de atualização:

    Clique no botão
      ↓
    rolldice() é chamado
      ↓
    setState() notifica o Flutter
      ↓
    build() é reexecutado
      ↓
    Novo Image.asset é renderiza
      ↓
    Usuário por ir pqra o portfolio no botão ir para portfólio

---

✅ Boas Práticas Aplicadas

| Prática | Onde | Por quê |
| :--- | :--- | :--- |
| 🧠 Random fora da classe | `dice_roller.dart` | Evita alocação desnecessária de memória |
| 🔢 Guardar número, não string | `dice_roller.dart` | Separação de responsabilidades |
| 📦 SizedBox para espaçamento | `dice_roller.dart` | Mais legível que Padding |
| 🎨 Construtor nomeado | `gradient_container.dart` | Reutilização com combinações prontas |
| 🔒 Classe privada com _ | `_DiceRollerState` | Encapsulamento |
| ⚡ const onde possível | `main.dart`, `gradient_container.dart` | Otimização de performance |
| 🧩 Composição de widgets | Todos os arquivos | Cada widget com responsabilidade única |
|    Links ou um só link | Botão que leva para portfólio portfolio_link.dart

---

🚀 Como Executar
Pré-requisitos
✅ Flutter SDK instalado (guia oficial)

✅ Editor (VS Code, Android Studio ou similar)

✅ Emulador ou dispositivo físico

### Passos

    # 1. Clone o repositório
    git clone <url-do-repositorio>

    # 2. Entre na pasta
    cd roll_dice_app

    # 3. Instale as dependências
    flutter pub get

    # 4. Execute o app
    flutter run

Nota: no meu caso eu uso

    flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080

---

📖 Glossário Rápido

| Termo | Definição |
| :--- | :--- |
| `Widget` | Unidade básica da interface no Flutter |
| `Árvore de widgets` | Hierarquia de widgets que compõem a tela |
| `build()` | Método que descreve a interface do widget |
| `setState()` | Notifica mudança de estado e agenda rebuild |
| `StatelessWidget` | Widget sem estado mutável |
| `StatefulWidget` | Widget com estado mutável (sempre em dupla com `State`) |
| `context` | Posição do widget na árvore; dá acesso a informações ao redor |
| `const` | Indica valor constante (otimiza performance) |
| `final` | Valor atribuído uma única vez |
| `Gradiente` | Transição gradual entre cores |
| `Asset` | Arquivo estático (imagem, fonte) empacotado no app |
| `Key` | Identificador de widget na árvore |
| `URL` |
---
<div align="center">

### 📝 Licença

Projeto desenvolvido para fins de estudo e portfólio.
</div>

---

<div align="center">
🎲 Feito com Flutter 💙

"A melhor forma de aprender Flutter é construindo."

</div>

---